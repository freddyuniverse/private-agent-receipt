const { ethers } = window.ethers;

const els = {
  taskInput: document.getElementById('taskInput'),
  resultInput: document.getElementById('resultInput'),
  proofInput: document.getElementById('proofInput'),
  hashButton: document.getElementById('hashButton'),
  taskHash: document.getElementById('taskHash'),
  resultHash: document.getElementById('resultHash'),
  proofHash: document.getElementById('proofHash'),
  agentAddress: document.getElementById('agentAddress'),
  payerAddress: document.getElementById('payerAddress'),
  amountInput: document.getElementById('amountInput'),
  tokenAddress: document.getElementById('tokenAddress'),
  metadataUri: document.getElementById('metadataUri'),
  successToggle: document.getElementById('successToggle'),
  buildPayloadButton: document.getElementById('buildPayloadButton'),
  payloadPreview: document.getElementById('payloadPreview'),
  verifyHash: document.getElementById('verifyHash'),
  verifyContent: document.getElementById('verifyContent'),
  verifyButton: document.getElementById('verifyButton'),
  verifyResult: document.getElementById('verifyResult'),
};

function hashText(value) {
  return ethers.keccak256(ethers.toUtf8Bytes(value || ''));
}

function updateHashes() {
  const taskHash = hashText(els.taskInput.value);
  const resultHash = hashText(els.resultInput.value);
  const proofHash = hashText(els.proofInput.value);

  els.taskHash.textContent = taskHash;
  els.resultHash.textContent = resultHash;
  els.proofHash.textContent = proofHash;

  return { taskHash, resultHash, proofHash };
}

function buildPayload() {
  const { taskHash, resultHash, proofHash } = updateHashes();

  const payload = {
    agent: els.agentAddress.value || '0x0000000000000000000000000000000000000000',
    payer: els.payerAddress.value || '0x0000000000000000000000000000000000000000',
    taskHash,
    resultHash,
    proofHash,
    amount: els.amountInput.value || '0',
    token: els.tokenAddress.value || '0x0000000000000000000000000000000000000000',
    success: els.successToggle.checked,
    metadataURI: els.metadataUri.value || ''
  };

  els.payloadPreview.textContent = JSON.stringify(payload, null, 2);
}

function verifyReveal() {
  const committedHash = (els.verifyHash.value || '').trim().toLowerCase();
  const candidateHash = hashText(els.verifyContent.value).toLowerCase();
  const matches = committedHash && committedHash === candidateHash;

  els.verifyResult.className = `verify-result ${matches ? 'success' : 'error'}`;
  els.verifyResult.textContent = matches
    ? `Match confirmed. Revealed content hashes to ${candidateHash}`
    : `No match. Revealed content hashes to ${candidateHash}`;
}

els.hashButton.addEventListener('click', updateHashes);
els.buildPayloadButton.addEventListener('click', buildPayload);
els.verifyButton.addEventListener('click', verifyReveal);

updateHashes();
