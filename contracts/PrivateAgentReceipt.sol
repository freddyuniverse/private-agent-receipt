// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title PrivateAgentReceipt
/// @notice Minimal receipt registry for agent task commitments.
contract PrivateAgentReceipt {
    struct Receipt {
        uint256 id;
        address agent;
        address payer;
        bytes32 taskHash;
        bytes32 resultHash;
        bytes32 proofHash;
        uint256 amount;
        address token;
        uint256 timestamp;
        bool success;
        string metadataURI;
    }

    uint256 public nextReceiptId;

    mapping(uint256 => Receipt) private receipts;
    mapping(address => uint256[]) private receiptsByAgent;
    mapping(address => uint256[]) private receiptsByPayer;

    event ReceiptIssued(
        uint256 indexed id,
        address indexed agent,
        address indexed payer,
        bytes32 taskHash,
        bytes32 resultHash,
        bytes32 proofHash,
        uint256 amount,
        address token,
        bool success,
        uint256 timestamp,
        string metadataURI
    );

    error ZeroAddress();
    error InvalidTimestamp();

    function issueReceipt(
        address agent,
        address payer,
        bytes32 taskHash,
        bytes32 resultHash,
        bytes32 proofHash,
        uint256 amount,
        address token,
        bool success,
        string calldata metadataURI
    ) external returns (uint256 id) {
        if (agent == address(0) || payer == address(0)) revert ZeroAddress();
        if (block.timestamp == 0) revert InvalidTimestamp();

        id = nextReceiptId++;

        Receipt memory receipt = Receipt({
            id: id,
            agent: agent,
            payer: payer,
            taskHash: taskHash,
            resultHash: resultHash,
            proofHash: proofHash,
            amount: amount,
            token: token,
            timestamp: block.timestamp,
            success: success,
            metadataURI: metadataURI
        });

        receipts[id] = receipt;
        receiptsByAgent[agent].push(id);
        receiptsByPayer[payer].push(id);

        emit ReceiptIssued(
            id,
            agent,
            payer,
            taskHash,
            resultHash,
            proofHash,
            amount,
            token,
            success,
            block.timestamp,
            metadataURI
        );
    }

    function getReceipt(uint256 id) external view returns (Receipt memory) {
        return receipts[id];
    }

    function getReceiptsByAgent(address agent) external view returns (uint256[] memory) {
        return receiptsByAgent[agent];
    }

    function getReceiptsByPayer(address payer) external view returns (uint256[] memory) {
        return receiptsByPayer[payer];
    }

    function verifyRevealedTask(uint256 id, string calldata revealedTask) external view returns (bool) {
        return receipts[id].taskHash == keccak256(bytes(revealedTask));
    }

    function verifyRevealedResult(uint256 id, string calldata revealedResult) external view returns (bool) {
        return receipts[id].resultHash == keccak256(bytes(revealedResult));
    }

    function verifyRevealedProof(uint256 id, string calldata revealedProof) external view returns (bool) {
        return receipts[id].proofHash == keccak256(bytes(revealedProof));
    }
}
