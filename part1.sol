pragma solidity ^0.8.20;
contract EVMExample{
    struct User {
        uint256 id;
        uint256 balance;
    }
    User public user;
    event BalanceUpdated(uint256 oldBalance, uint256 newBalance);
    constructor() {
        user=User(1,100);
    }
    function updateWithMemory(uint256 newBalance) public {
        User memory tempUser = user;
        tempUser.balance = newBalance;
    }
    function updateWithStorage(uint256 newBalance) public {
        User storage tempUser = user;
        uint256 old =tempUser.balance;
        tempUser.balance=newBalance;
        emit BalanceUpdated(old,newBalance);
    }
    function sum(uint256[] calldata nums) external pure returns (uint256) {
        uint256 total=0;
        for(uint256 i=0; i<nums.length;i++){
            total +=nums[i];
        }
        return total;
    }
    function add(uint256 a,uint256 b) public pure returns (uint256) {
        return a +b;
    }
}