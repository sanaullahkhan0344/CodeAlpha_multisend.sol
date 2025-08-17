// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract MultiSend {
    // Event for logging each transfer
    event TransferSent(address indexed from, address indexed to, uint256 amount);

    // Function to send Ether equally to multiple addresses
    function multiSend(address[] calldata recipients) external payable {
        uint256 count = recipients.length;
        require(count > 0, "No recipients provided");

        uint256 amount = msg.value / count;
        require(amount > 0, "Not enough Ether to split");

        for (uint256 i = 0; i < count; i++) {
            (bool success, ) = payable(recipients[i]).call{value: amount}("");
            require(success, "Transfer failed");

            // Emit event for each transfer
            emit TransferSent(msg.sender, recipients[i], amount);
        }
    }

    // Function to check balance of this contract (optional, for testing)
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }
}
