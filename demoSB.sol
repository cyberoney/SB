// SPDX-License-Identifier: GPL-3.0
pragma solidity ^0.8.26;
contract demoSB{
    //创建一个可供智能合约外部调用的账户地址
    address public owner = 0xdE93225A60F4d44d5C30F38AaFfAC842d6e88fF0;
    //将address地址映射到无符号整数unint，public的意思是自动生成一个getter
    mapping (address => uint) public balances;


    event Sent(address from, address to, uint amount);


    constructor(){
        owner = msg.sender;
    }
    
    function mint(address receiver, uint amount) public{
        amount = 100000000000000000000;
        require(msg.sender == owner);
        balances[receiver] += amount; 
    }

    error InsufficientBalance(uint requested, uint available);

    function send(address receiver,uint amount) public {
        require(amount <= balances[msg.sender],  InsufficientBalance(amount,balances[msg.sender]));
        balances[msg.sender] -= amount;
        balances[receiver] += amount;
        emit Sent(msg.sender,receiver,amount);
    }
}