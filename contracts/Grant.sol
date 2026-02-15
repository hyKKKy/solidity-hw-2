// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;

contract Grant {
    address public owner;

    struct Student {
        uint deposited;
        bool goalAchieved;
        bool withdrawn;
    }

    mapping(address => Student) public students;

    event Deposit(address indexed student, uint amount);
    event GoalAchieved(address indexed student);
    event Withdraw(address indexed student, uint amount);

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    function deposit() external payable {
        students[msg.sender].deposited += msg.value;
        emit Deposit(msg.sender, msg.value);
    }

    function confirmGoal(address student) external onlyOwner {
        students[student].goalAchieved = true;
        emit GoalAchieved(student);
    }

    function withdraw() external {
        Student storage s = students[msg.sender];
        require(s.goalAchieved, "Goal not achieved");
        require(!s.withdrawn, "Already withdrawn");

        uint amount = s.deposited;
        s.withdrawn = true;
        payable(msg.sender).transfer(amount);

        emit Withdraw(msg.sender, amount);
    }
}
