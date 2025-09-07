// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract MyERC721Token1 is ERC721 {
    constructor() ERC721("ERC721OZ", "ERC721") {}
}

contract MyERC721Token2 is ERC721 {
    constructor(string memory name, string memory symbol) ERC721(name, symbol) {
        _safeMint(msg.sender, 1);
    }
}

contract MyERC721Token2 is ERC721 {
    address public owner;
    constructor(string memory name, string memory symbol) ERC721(name, symbol) {
        owner = msg.sender;
    }

    function mint(address to, uint tokenId) external {
        require(msg.sender == owner, "Only owner can mint");
        _safeMint(to, tokenId);
    }
}