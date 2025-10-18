# 📘 UserRegistry Smart Contract

This Solidity smart contract allows users to register their name and favorite number on the Ethereum blockchain. Each user is identified by their wallet address.

## 🛠 Features

- Register a name and favorite number
- Retrieve user data by address

## 📄 Contract Overview

```solidity
struct User {
    string name;
    uint256 favoriteNumber;
}

mapping(address => User) private users;
