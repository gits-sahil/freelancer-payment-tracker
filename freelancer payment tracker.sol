// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract FreelancePayment {
    string private clientName;
    uint256 private amountDue;
    bool private isPaid;

    function setClients(string memory _name, uint256 _amount) external{
        clientName = _name;
        amountDue = _amount;
        isPaid = false;
    }

    function pay() external {
        if(!isPaid){
            isPaid = true;
        }
    }

    function getClientInfo() external view returns(string memory, uint256, bool){
        return (clientName, amountDue, isPaid);
    }
}