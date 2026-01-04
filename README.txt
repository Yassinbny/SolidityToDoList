# ToDoList Smart Contract

> Example project to learn Solidity and Web3: a fully decentralized To-Do List.

## What is this?
This project contains a Solidity smart contract called `ToDoList.sol` that allows you to:
- Add tasks with a description.
- Mark tasks as completed.
- View tasks and their status.
- Emit events so a frontend can react in real time.

## How to deploy?
1. Compile the `ToDoList.sol` contract in Remix or Hardhat.
2. Deploy the contract to a testnet (e.g., Goerli or Sepolia) using Remix, Hardhat, or your favorite tool.
3. Save the deployed contract address.

## How to interact?
You can interact with the contract from:
- Remix (Deploy & Run Transactions tab)
- A frontend using Web3.js or Ethers.js
- Custom scripts

### Example available functions
- `addTask(string description)`: Adds a new task.
- `completeTask(uint256 taskId)`: Marks a task as completed.
- `getTask(uint256 taskId)`: Gets the details of a task.
- `getTotalTasks()`: Returns the total number of tasks.

### Events
- `TaskAdded(uint256 taskId, string description)`: Emitted when a task is added.
- `TaskCompleted(uint256 taskId)`: Emitted when a task is completed.

## How to connect a frontend?
1. Use the contract ABI and deployed address.
2. Listen to events to update the UI in real time.
3. Allow users to add and complete tasks from the web.

---

