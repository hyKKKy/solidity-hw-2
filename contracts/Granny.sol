// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;

contract BirthdayGift {
    struct Grandchild {
        uint birthday; 
        uint withdrawn;
    }

    address public grandma;
    mapping(address => Grandchild) public grandchildren;
    address[] public allGrandchildren;
    uint public totalBalance;

    event GiftWithdrawn(address indexed grandchild, uint amount);

    constructor() {
        grandma = msg.sender;
    }

    modifier onlyGrandma() {
        require(msg.sender == grandma, "Only granny can do this");
        _;
    }

    function addGrandchild(address _grandchild, uint _birthday) external onlyGrandma {
        grandchildren[_grandchild] = Grandchild(_birthday, 0);
        allGrandchildren.push(_grandchild);
    }

    function deposit() external payable onlyGrandma {
        totalBalance += msg.value;
    }

    function withdrawGift() external {
        Grandchild storage g = grandchildren[msg.sender];
        require(g.birthday != 0, "Not a grandchild");
        require(block.timestamp >= g.birthday, "Too early to withdraw");

        uint share = totalBalance / allGrandchildren.length;
        require(g.withdrawn < share, "Already withdrawn");

        uint amount = share - g.withdrawn;
        g.withdrawn += amount;
        payable(msg.sender).transfer(amount);

        emit GiftWithdrawn(msg.sender, amount);
    }
}
