// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;

contract EmergencyFund {
    struct Member {
        uint contributed;
    }

    mapping(address => Member) public members;
    address[] public allMembers;
    uint public totalBalance;

    event Contribution(address indexed member, uint amount);
    event EmergencyPayout(address indexed recipient, uint amount);

    function contribute() external payable {
        if (members[msg.sender].contributed == 0) {
            allMembers.push(msg.sender);
        }
        members[msg.sender].contributed += msg.value;
        totalBalance += msg.value;
        emit Contribution(msg.sender, msg.value);
    }

    function emergencyPayout(address recipient, uint amount) external {
        require(amount <= totalBalance, "Insufficient funds");
        totalBalance -= amount;
        payable(recipient).transfer(amount);
        emit EmergencyPayout(recipient, amount);
    }
}
