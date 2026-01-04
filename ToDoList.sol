//  SPDX-License-Identifier: LGPL-3.0-only
pragma solidity 0.8.33;

contract ToDoList {
    struct Task {
        string description;
        bool isCompleted;
    }

    Task[] public tasks;

    event TaskAdded(uint256 indexed taskId, string description);
    event TaskCompleted(uint256 indexed taskId);

    function addTask(string memory description_) public {
        tasks.push(Task({description: description_, isCompleted: false}));
        emit TaskAdded(tasks.length - 1, description_);
    }

    function completeTask(uint256 taskId_) public {
        require(taskId_ < tasks.length, "Task does not exist");
        tasks[taskId_].isCompleted = true;
        emit TaskCompleted(taskId_);
    }

    function getTask(uint256 taskId_) public view returns (uint256 taskId, string memory description, bool isCompleted) {
        require(taskId_ < tasks.length, "Task does not exist");
        Task storage task = tasks[taskId_];
        return (taskId_, task.description, task.isCompleted);
    }

    function getTotalTasks() public view returns (uint256) {
        return tasks.length;
    }
}