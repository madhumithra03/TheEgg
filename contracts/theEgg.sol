
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract THE_EGG is ERC20, Ownable {

    uint256 public constant MAX_EGGS = 6 ether;

    // Member verification
    mapping(address => bool) public isMember;

    // Track whether a member has already minted
    mapping(address => bool) public hasMinted;

    uint256 public memberCount;

    // Only authorized members can access
    modifier onlyMember() {
        require(isMember[msg.sender], "Not an authorized member");
        _;
    }

    constructor(address[5] memory otherMembers)
        ERC20("THE EGG", "EGG")
        Ownable(msg.sender)
    {
        // Owner is the first member
        isMember[msg.sender] = true;
        memberCount = 1;

        // Add five other members
        for (uint256 i = 0; i < 5; i++) {
            require(otherMembers[i] != address(0), "Invalid address");
            require(!isMember[otherMembers[i]], "Duplicate member");

            isMember[otherMembers[i]] = true;
            memberCount++;
        }
    }

    // Each member can mint only one EGG
    function mintEgg() public onlyMember {

        require(!hasMinted[msg.sender], "Already minted");

        require(
            totalSupply() + 1 ether <= MAX_EGGS,
            "Maximum 6 eggs reached"
        );

        hasMinted[msg.sender] = true;

        _mint(msg.sender, 1 ether);
    }

    // Only members can transfer to other members
    function transfer(address to, uint256 amount)
        public
        override
        onlyMember
        returns (bool)
    {
        require(isMember[to], "Recipient is not a member");

        return super.transfer(to, amount);
    }

    // Only members can approve other members
    function approve(address spender, uint256 amount)
        public
        override
        onlyMember
        returns (bool)
    {
        require(isMember[spender], "Spender is not a member");

        return super.approve(spender, amount);
    }

    // Only members can use transferFrom
    function transferFrom(
        address from,
        address to,
        uint256 amount
    )
        public
        override
        onlyMember
        returns (bool)
    {
        require(isMember[from], "Sender is not a member");
        require(isMember[to], "Recipient is not a member");

        return super.transferFrom(from, to, amount);
    }
}
