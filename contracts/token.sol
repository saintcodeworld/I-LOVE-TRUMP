// SPDX-License-Identifier: MIT

pragma solidity ^0.8.0;

/// @title I LOVE TRUMP Token Contract
/// @dev This contract is a reference for the Solana SPL token program.
contract TrumpLoverToken {
    // Token metadata
    string public name = "I LOVE TRUMP";
    string public symbol = "$TRUMPLOVER";
    uint8 public decimals = 9;
    uint256 public totalSupply = 1000000000 * (10 ** uint256(decimals));

    // Mapping from account addresses to current balance.
    mapping(address => uint256) balances;

    // Event to log token transfers.
    event Transfer(address indexed from, address indexed to, uint256 value);

    constructor() {
        // Initially assign all tokens to the contract's creator.
        balances[msg.sender] = totalSupply;
    }

    /// @notice Transfers tokens from the sender to a specified address.
    /// @param to The address to transfer to.
    /// @param value The amount to be transferred.
    function transfer(address to, uint256 value) public returns (bool success) {
        require(balances[msg.sender] >= value, "Insufficient balance");
        balances[msg.sender] -= value;
        balances[to] += value;
        emit Transfer(msg.sender, to, value);
        return true;
    }
}