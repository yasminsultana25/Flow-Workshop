// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract UserRegistry {
    struct User {
        string name;
        uint256 favoriteNumber;
    }

    mapping(address => User) private users;

    // Store user's name and favorite number
    function registerUser(string memory _name, uint256 _favoriteNumber) public {
        users[msg.sender] = User(_name, _favoriteNumber);
    }

    // Retrieve user's data
    function getUser(address _userAddress) public view returns (string memory, uint256) {
        User memory user = users[_userAddress];
        return (user.name, user.favoriteNumber);
    }
}
