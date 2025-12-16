// SPDX-License-Identifier: MIT

pragma solidity  ^0.8.20  ;
contract lotteryProject{

address public manager;
address payable[] public participants; // dynamic array

constructor  () {
    manager=msg.sender; //to assure that only manager can deploy it.
    // msg.sender -->global variable 
}

receive() payable external{
    require (msg.value==0.02 ether); //require is similar to if else agar participants 2ether transfer karega to hi uska address push hoga hamare array main
   participants.push(payable(msg.sender));// jaise hi participants ne ether transfer kiye to unka address push kardo array main
}

function getbalance() public view returns (uint){
    require(msg.sender==manager);
    return address(this).balance; // contract balance 
}
//careful don't use such random function on actual contract you need to research about more things to work on it
function random()public view returns (uint){
return  uint (  keccak256(abi.encodePacked(block.prevrandao ,block.timestamp,participants.length)) );//uint type isliye taki ye hexadecimal code na dede

}
// select the winner
function selectwinner()public  {
    require(msg.sender==manager);//manager ko hi ye chiz dekhe
    require(participants.length>=3);

    uint index=random()%participants.length;// so that we can a index % karne se jo bhi participants ki length hogi ussse chota number hi remainder main ayega
    address payable winner;
    winner=participants[index];
    //pay the winner;
    uint prize = address(this).balance;// address(this)-->refer to the contract

    (bool success, ) = winner.call{value: prize}(""); //to transfer the ether
    require(success, "Transfer failed");//if the transaction is not successful then the transaction will be reverted
    // to reset the paarticipants
    participants=new address payable[](0);//dynamic array ka size 0 kar diya

}

}