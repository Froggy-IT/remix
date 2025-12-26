pragma solidity ^0.8.20;

contract HelloWorld {

    string private message;

    event MessageChanged(string oldMessage, string newMessage);

    constructor(string memory _message) {
        message = _message;
    }

    function getMessage() public view returns (string memory) {
        return message;
    }

    function setMessage(string memory newMessage) public {
        string memory old = message;
        _updateMessage(newMessage);
        emit MessageChanged(old, newMessage);
    }

    function _updateMessage(string memory newMessage) private {
        message = newMessage;
    }
}

contract StateExperiments {

    struct Data {
        uint256 value;
    }

    Data public data;

    constructor(uint256 _value) {
        data = Data(_value);
    }

    function memoryMutation() public {

        Data memory temp = data;
        temp.value = 999;

    }

    function storageMutation() public {
        Data storage temp = data;
        temp.value = 999;
     
    }

    function publicFunc() public pure returns (string memory) {
        return "public";
    }

    function externalFunc() external pure returns (string memory) {
        return "external";
    }

    function internalFunc() internal pure returns (string memory) {
        return "internal";
    }

    function privateFunc() private pure returns (string memory) {
        return "private";
    }

    function visibilityTest() public view returns (string memory, string memory) {
        return (publicFunc(), internalFunc());
      
    }

    function getInitialValue() public view returns (uint256) {
        return data.value;
    }
}
