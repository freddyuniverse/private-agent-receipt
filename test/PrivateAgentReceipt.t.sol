// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "forge-std/Test.sol";
import "../contracts/PrivateAgentReceipt.sol";

contract PrivateAgentReceiptTest is Test {
    PrivateAgentReceipt internal receipt;
    address internal agent = address(0xA11CE);
    address internal payer = address(0xB0B);

    function setUp() external {
        receipt = new PrivateAgentReceipt();
    }

    function testIssueReceiptStoresData() external {
        bytes32 taskHash = keccak256(bytes("private task"));
        bytes32 resultHash = keccak256(bytes("private result"));
        bytes32 proofHash = keccak256(bytes("artifact"));

        uint256 id = receipt.issueReceipt(
            agent,
            payer,
            taskHash,
            resultHash,
            proofHash,
            1_000_000,
            address(0),
            true,
            "ipfs://demo"
        );

        PrivateAgentReceipt.Receipt memory stored = receipt.getReceipt(id);

        assertEq(stored.agent, agent);
        assertEq(stored.payer, payer);
        assertEq(stored.taskHash, taskHash);
        assertEq(stored.resultHash, resultHash);
        assertEq(stored.proofHash, proofHash);
        assertEq(stored.amount, 1_000_000);
        assertEq(stored.success, true);
        assertEq(stored.metadataURI, "ipfs://demo");
    }

    function testVerifyReveals() external {
        uint256 id = receipt.issueReceipt(
            agent,
            payer,
            keccak256(bytes("task text")),
            keccak256(bytes("result text")),
            keccak256(bytes("proof text")),
            0,
            address(0),
            true,
            ""
        );

        assertTrue(receipt.verifyRevealedTask(id, "task text"));
        assertTrue(receipt.verifyRevealedResult(id, "result text"));
        assertTrue(receipt.verifyRevealedProof(id, "proof text"));
        assertFalse(receipt.verifyRevealedResult(id, "wrong result"));
    }
}
