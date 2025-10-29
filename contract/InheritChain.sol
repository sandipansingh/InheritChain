// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title DigitalWill
 * @dev A simple smart contract for managing digital wills and inheritance
 * @author Your Name
 */
contract DigitalWill {
    
    // Struct to represent a beneficiary
    struct Beneficiary {
        address wallet;
        uint256 percentage; // Percentage of inheritance (out of 100)
        string name;
        bool isActive;
    }
    
    // Struct to represent a will
    struct Will {
        address owner;
        uint256 totalValue;
        uint256 createdAt;
        uint256 lastActiveAt;
        bool isExecuted;
        bool isActive;
        uint256 inactivityPeriod; // Time in seconds before will can be executed
        string message; // Final message from the owner
    }
    
    // State variables
    mapping(address => Will) public wills;
    mapping(address => Beneficiary[]) public beneficiaries;
    mapping(address => mapping(address => uint256)) public beneficiaryIndex;
    
    // Events
    event WillCreated(address indexed owner, uint256 value, uint256 inactivityPeriod);
    event BeneficiaryAdded(address indexed owner, address indexed beneficiary, uint256 percentage);
    event WillUpdated(address indexed owner);
    event WillExecuted(address indexed owner, uint256 totalValue);
    event FundsDistributed(address indexed beneficiary, uint256 amount);
    event OwnerActivity(address indexed owner, uint256 timestamp);
    
    // Modifiers
    modifier onlyWillOwner() {
        require(wills[msg.sender].owner == msg.sender, "Only will owner can perform this action");
        require(wills[msg.sender].isActive, "Will is not active");
        require(!wills[msg.sender].isExecuted, "Will has already been executed");
        _;
    }
    
    modifier willExists(address owner) {
        require(wills[owner].owner == owner, "Will does not exist");
        _;
    }
    
    /**
     * @dev Create a new digital will
     * @param _inactivityPeriod Time in seconds of inactivity before will can be executed
     * @param _message Final message to beneficiaries
     */
    function createWill(uint256 _inactivityPeriod, string memory _message) external payable {
        require(msg.value > 0, "Must send some Ether to create a will");
        require(_inactivityPeriod > 0, "Inactivity period must be greater than 0");
        require(wills[msg.sender].owner == address(0), "Will already exists");
        
        wills[msg.sender] = Will({
            owner: msg.sender,
            totalValue: msg.value,
            createdAt: block.timestamp,
            lastActiveAt: block.timestamp,
            isExecuted: false,
            isActive: true,
            inactivityPeriod: _inactivityPeriod,
            message: _message
        });
        
        emit WillCreated(msg.sender, msg.value, _inactivityPeriod);
    }
    
    /**
     * @dev Add a beneficiary to the will
     * @param _beneficiary Address of the beneficiary
     * @param _percentage Percentage of inheritance (must total 100% across all beneficiaries)
     * @param _name Name of the beneficiary
     */
    function addBeneficiary(address _beneficiary, uint256 _percentage, string memory _name) external onlyWillOwner {
        require(_beneficiary != address(0), "Invalid beneficiary address");
        require(_beneficiary != msg.sender, "Cannot add yourself as beneficiary");
        require(_percentage > 0 && _percentage <= 100, "Percentage must be between 1 and 100");
        require(bytes(_name).length > 0, "Name cannot be empty");
        
        // Check if beneficiary already exists
        require(beneficiaryIndex[msg.sender][_beneficiary] == 0, "Beneficiary already exists");
        
        // Check total percentage doesn't exceed 100%
        uint256 totalPercentage = getTotalPercentage(msg.sender) + _percentage;
        require(totalPercentage <= 100, "Total percentage cannot exceed 100%");
        
        beneficiaries[msg.sender].push(Beneficiary({
            wallet: _beneficiary,
            percentage: _percentage,
            name: _name,
            isActive: true
        }));
        
        beneficiaryIndex[msg.sender][_beneficiary] = beneficiaries[msg.sender].length;
        
        emit BeneficiaryAdded(msg.sender, _beneficiary, _percentage);
    }
    
    /**
     * @dev Add more funds to the will
     */
    function addFunds() external payable onlyWillOwner {
        require(msg.value > 0, "Must send some Ether");
        
        wills[msg.sender].totalValue += msg.value;
        wills[msg.sender].lastActiveAt = block.timestamp;
        
        emit WillUpdated(msg.sender);
        emit OwnerActivity(msg.sender, block.timestamp);
    }
    
    /**
     * @dev Signal that the owner is still alive (resets the inactivity timer)
     */
    function confirmActivity() external onlyWillOwner {
        wills[msg.sender].lastActiveAt = block.timestamp;
        emit OwnerActivity(msg.sender, block.timestamp);
    }
    
    /**
     * @dev Execute the will and distribute funds to beneficiaries
     * @param _willOwner Address of the will owner
     */
    function executeWill(address _willOwner) external willExists(_willOwner) {
        Will storage will = wills[_willOwner];
        
        require(will.isActive, "Will is not active");
        require(!will.isExecuted, "Will has already been executed");
        require(
            block.timestamp >= will.lastActiveAt + will.inactivityPeriod,
            "Inactivity period has not passed yet"
        );
        require(getTotalPercentage(_willOwner) == 100, "Beneficiary percentages must total 100%");
        
        will.isExecuted = true;
        will.isActive = false;
        
        uint256 totalValue = will.totalValue;
        
        // Distribute funds to beneficiaries
        for (uint256 i = 0; i < beneficiaries[_willOwner].length; i++) {
            Beneficiary memory beneficiary = beneficiaries[_willOwner][i];
            if (beneficiary.isActive) {
                uint256 amount = (totalValue * beneficiary.percentage) / 100;
                payable(beneficiary.wallet).transfer(amount);
                emit FundsDistributed(beneficiary.wallet, amount);
            }
        }
        
        emit WillExecuted(_willOwner, totalValue);
    }
    
    /**
     * @dev Get total percentage allocated to beneficiaries
     * @param _owner Address of the will owner
     * @return Total percentage
     */
    function getTotalPercentage(address _owner) public view returns (uint256) {
        uint256 total = 0;
        for (uint256 i = 0; i < beneficiaries[_owner].length; i++) {
            if (beneficiaries[_owner][i].isActive) {
                total += beneficiaries[_owner][i].percentage;
            }
        }
        return total;
    }
    
    /**
     * @dev Get beneficiaries for a will owner
     * @param _owner Address of the will owner
     * @return Array of beneficiaries
     */
    function getBeneficiaries(address _owner) external view returns (Beneficiary[] memory) {
        return beneficiaries[_owner];
    }
    
    /**
     * @dev Check if a will can be executed
     * @param _owner Address of the will owner
     * @return Boolean indicating if will can be executed
     */
    function canExecuteWill(address _owner) external view returns (bool) {
        Will memory will = wills[_owner];
        return (
            will.isActive &&
            !will.isExecuted &&
            block.timestamp >= will.lastActiveAt + will.inactivityPeriod &&
            getTotalPercentage(_owner) == 100
        );
    }
    
    /**
     * @dev Get time remaining until will can be executed
     * @param _owner Address of the will owner
     * @return Time remaining in seconds (0 if can be executed)
     */
    function timeUntilExecution(address _owner) external view returns (uint256) {
        Will memory will = wills[_owner];
        if (!will.isActive || will.isExecuted) {
            return 0;
        }
        
        uint256 executionTime = will.lastActiveAt + will.inactivityPeriod;
        if (block.timestamp >= executionTime) {
            return 0;
        }
        
        return executionTime - block.timestamp;
    }
}
