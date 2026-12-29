// SPDX-License-Identifier: MIT
 pragma solidity ^0.8.20;

 import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
 import "@openzeppelin/contracts/access/Ownable.sol";

 contract THE_EGG is ERC20, Ownable {

     uint256 public constant MAX_EGGS = 6 ether;

     constructor() ERC20("THE EGG", "EGG") Ownable(msg.sender) {}

     function mintEgg() public onlyOwner {
         require(totalSupply() < MAX_EGGS, "Only 6 eggs allowed");
         _mint(msg.sender, 1 ether);
     }
 }