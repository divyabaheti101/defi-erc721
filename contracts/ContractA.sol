// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/token/ERC721/ERC721Holder.sol";
import "@openzeppelin/contracts/token/ERC721/IERC721.sol";

contract ContractB is ERC721Holder {
    function depositNFT(uint256 tokenId) external;
    function withdrawNFT(uint256 tokenId) external;
}

contract ContractA is ERC721Holder {
    IERC721 public nftContract;
    ContractB public contractB;

    constructor(address _nftContract, address _contractB) {
        nftContract = IERC721(_nftContract);
        contractB = ContractB(_contractB);
    }

    function depositNFT(uint256 tokenId) external {
        nftContract.safeTransferFrom(msg.sender, address(this), tokenId);
        nftContract.approve(address(contractB), tokenId);
        contractB.depositNFT(tokenId);
    }

    //anyone can withraw the NFT to themselves, like A can withdraw nfts of B, there is no tracking of ownership
    function withdrawNFT(uint256 tokenId) external {
        contractB.withdrawNFT(tokenId);
        nftContract.safeTransferFrom(address(this), msg.sender, tokenId);
    }
}