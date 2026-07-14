//SPDX-License-Identifir:MIT

pragma solidity ^0.8.20;



contract ManualToken{

    mapping(address=> uint256) public sbalanceOf;

function name() public view returns (string memory){
    return "ManualToken";
}

function symbol() public view returns (string memory){
    return "MTK";
}


function totalSupply() public pure returns (uint256){
    return 100 ether;   
}


function decimel() public pure returns (uint256){
    return 18;
}

function balanceOf(address _owner) public view returns (uint256){
    return sbalanceOf[_owner];
}

function transfer(address to, uint256 amount)public{
    require(sbalanceOf[msg.sender]>=amount,"Insufficient Balance");
    sbalanceOf[msg.sender]-=amount;
    sbalanceOf[to]+=amount;
}
    
}