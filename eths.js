
let provider;
let signer;
let lottery;

const contractAddress = "YOUR_CONTRACT_ADDRESS";

const abi = [
  "function enter() payable",
  "function pickWinner()",
  "function getBalance() view returns(uint)",
  "function getPlayers() view returns(address[])"
];

async function connectWallet() {
  if (!window.ethereum) {
    alert("Install MetaMask");
    return;
  }

  provider = new ethers.BrowserProvider(window.ethereum);
  signer = await provider.getSigner();
  lottery = new ethers.Contract(contractAddress, abi, signer);

  document.getElementById("account").innerText =
    "Connected: " + await signer.getAddress();
}

async function enterLottery() {
  try {
    const tx = await lottery.enter({
      value: ethers.parseEther("0.01")
    });

    document.getElementById("message").innerText = "Processing...";
    await tx.wait();
    document.getElementById("message").innerText = "Entered lottery";
  } catch (err) {
    document.getElementById("message").innerText = err.message;
  }
}

async function pickWinner() {
  try {
    const tx = await lottery.pickWinner();
    document.getElementById("message").innerText = "Processing...";
    await tx.wait();
    document.getElementById("message").innerText = "Winner selected";
  } catch (err) {
    document.getElementById("message").innerText = err.message;
  }
}
