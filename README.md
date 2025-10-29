# 🏛️ DigitalWill - Blockchain-Based Inheritance System

![Solidity](https://img.shields.io/badge/Solidity-0.8.0+-363636?style=for-the-badge&logo=solidity&logoColor=white)
![Ethereum](https://img.shields.io/badge/Ethereum-3C3C3D?style=for-the-badge&logo=ethereum&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Live-brightgreen?style=for-the-badge)

<img width="1226" height="2274" alt="celo-sepolia blockscout com_tx_0x6ca846871958a9890692480d2721d0c51eff5ee82fd98174b2ed823f466e9d60" src="https://github.com/user-attachments/assets/5d644ce9-5047-45e4-9f87-22285065c24a" />

> **Secure your digital legacy with blockchain technology** 🔐

A decentralized smart contract system that allows users to create tamper-proof digital wills and manage inheritance distribution on the Ethereum blockchain. No intermediaries, no legal complexities - just pure blockchain-powered inheritance management.

## 🌟 What is DigitalWill?

DigitalWill is a revolutionary smart contract that transforms traditional inheritance into a transparent, automated, and secure process. By leveraging blockchain technology, it ensures that your digital assets are distributed exactly according to your wishes, without the need for lawyers, banks, or other third parties.

## 🚀 What Does It Do?

- **🔒 Secure Asset Storage**: Store your Ethereum/cryptocurrency inheritance in an immutable smart contract
- **⏰ Automated Execution**: Automatically distribute assets to beneficiaries after a predefined inactivity period
- **👥 Multiple Beneficiaries**: Add multiple beneficiaries with custom percentage allocations
- **💬 Final Messages**: Leave personalized messages for your loved ones
- **🔄 Activity Tracking**: Simple "proof of life" mechanism to prevent premature execution
- **📊 Transparent Process**: All transactions and distributions are publicly verifiable on the blockchain

## ✨ Key Features

### 🎯 Core Functionality
- **Create Digital Wills** - Deposit cryptocurrency and set inheritance terms
- **Beneficiary Management** - Add beneficiaries with specific percentage shares
- **Activity Confirmation** - Regular check-ins to prove you're still active
- **Automatic Distribution** - Funds automatically distributed when conditions are met
- **Fund Management** - Add more funds to your will at any time

### 🛡️ Security Features
- **Tamper-Proof** - Immutable smart contract prevents unauthorized changes
- **Owner-Only Controls** - Only the will creator can modify their will
- **Percentage Validation** - Ensures beneficiary shares always total 100%
- **Execution Safeguards** - Multiple checks before will execution
- **Event Logging** - Complete audit trail of all activities

### 💡 Smart Features
- **Inactivity Timer** - Customizable period before will can be executed
- **Real-time Status** - Check if a will can be executed and time remaining
- **Gas Efficient** - Optimized for minimal transaction costs
- **Beginner Friendly** - Simple interface for non-technical users

## 🌐 Deployed Contract

**Live Contract Address**: `0xB731332EF8Ab5bd7623D76177b7e8455A03F6727`

🔗 **[View on Sourcify](https://repo.sourcify.dev/11142220/0xB731332EF8Ab5bd7623D76177b7e8455A03F6727)**

*Network*: Ethereum Mainnet (Chain ID: 11142220)

## 📋 How It Works

### 1. 🎯 Create Your Will
```solidity
// Create a will with 30 days inactivity period
createWill(2592000, "Take care of each other. Love, Dad");
```

### 2. 👨‍👩‍👧‍👦 Add Beneficiaries
```solidity
// Add your spouse (50% share)
addBeneficiary(0x123..., 50, "My beloved spouse");

// Add your children (25% each)
addBeneficiary(0x456..., 25, "My daughter");
addBeneficiary(0x789..., 25, "My son");
```

### 3. 💰 Stay Active
```solidity
// Confirm you're alive (resets the timer)
confirmActivity();
```

### 4. ⚡ Automatic Execution
After the inactivity period passes, anyone can trigger the will execution, automatically distributing funds to all beneficiaries.

## 🔧 Technical Specifications

- **Solidity Version**: ^0.8.0
- **License**: MIT
- **Gas Optimized**: Efficient loops and storage patterns
- **Events**: Comprehensive event logging for transparency
- **Modifiers**: Security-focused access control

### 📊 Main Functions

| Function | Description | Access |
|----------|-------------|--------|
| `createWill()` | Create a new digital will | Public (Payable) |
| `addBeneficiary()` | Add beneficiaries with percentages | Will Owner Only |
| `confirmActivity()` | Reset inactivity timer | Will Owner Only |
| `addFunds()` | Add more cryptocurrency to will | Will Owner Only |
| `executeWill()` | Distribute funds to beneficiaries | Anyone (after inactivity period) |
| `canExecuteWill()` | Check if will can be executed | Public View |
| `timeUntilExecution()` | Get remaining time until execution | Public View |

## 🚀 Getting Started

### Prerequisites
- MetaMask or compatible Web3 wallet
- Some ETH for gas fees
- Basic understanding of blockchain transactions

### Usage Steps

1. **Connect Your Wallet**
   - Install MetaMask
   - Connect to the appropriate network

2. **Create Your Will**
   - Call `createWill()` with your desired inactivity period and message
   - Send ETH along with the transaction

3. **Add Beneficiaries**
   - Use `addBeneficiary()` for each person you want to inherit
   - Ensure percentages total 100%

4. **Stay Active**
   - Periodically call `confirmActivity()` to reset the timer
   - Add more funds with `addFunds()` as needed

5. **Peace of Mind**
   - Your will is now secured on the blockchain
   - Beneficiaries will automatically receive funds if you become inactive

## 🔍 Example Usage

```javascript
// Web3.js example
const digitalWill = new web3.eth.Contract(ABI, contractAddress);

// Create a will with 1 year inactivity (31536000 seconds)
await digitalWill.methods.createWill(31536000, "My final message")
  .send({ from: userAddress, value: web3.utils.toWei('1', 'ether') });

// Add a beneficiary
await digitalWill.methods.addBeneficiary(
  beneficiaryAddress, 
  100, 
  "My heir"
).send({ from: userAddress });
```

## ⚠️ Important Considerations

- **Test First**: Always test on a testnet before using mainnet
- **Backup Access**: Keep your private keys secure and backed up
- **Inactivity Period**: Choose a reasonable timeframe (recommended: 6-12 months)
- **Gas Costs**: Consider transaction fees when adding funds
- **Legal Compliance**: Consult local laws regarding digital inheritance

## 🛣️ Roadmap

- [ ] **Multi-token Support** - Support for ERC-20 tokens and NFTs
- [ ] **Guardian System** - Trusted parties who can delay execution
- [ ] **Dispute Resolution** - Mechanism to handle inheritance disputes
- [ ] **Mobile App** - User-friendly mobile interface
- [ ] **Legal Integration** - Connection with traditional legal systems
- [ ] **Emergency Recovery** - Multi-signature emergency access

## 🤝 Contributing

We welcome contributions! Please feel free to submit issues, feature requests, or pull requests.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Built with ❤️ for the Ethereum community
- Inspired by the need for decentralized inheritance solutions
- Thanks to all contributors and testers

## 📞 Support

- **Issues**: [GitHub Issues](../../issues)
- **Discussions**: [GitHub Discussions](../../discussions)
- **Documentation**: [Wiki](../../wiki)

---

<div align="center">

**Built by [@sandipansingh](https://github.com/sandipansingh) | October 2025**

*Securing digital legacies, one block at a time* 🔗

</div>
