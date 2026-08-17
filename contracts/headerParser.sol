// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract HeaderParser {
    
    address public owner;
    bytes4 public allowedSelector;

   
    modifier onlyOwner() {
        require(msg.sender == owner, "Not an owner");
        _;
    }

    
    constructor(bytes4 _initialSelector) {
        owner = msg.sender;
        allowedSelector = _initialSelector;
    }

    
    function setSelector(bytes4 _newSelector) external onlyOwner {
        allowedSelector = _newSelector;
    }

    
    function parseAndValidate(bytes calldata _payload) external view returns (bool isValid, bytes4 extractedSelector) {
        require(_payload.length >= 4, "Payload too short");

        
        extractedSelector = bytes4(_payload[0:4]);

        
        bool isSelectorMatch = (extractedSelector == allowedSelector);
        bool isLengthEven = (_payload.length % 2 == 0);

        isValid = isSelectorMatch && isLengthEven;

        return (isValid, extractedSelector);
    }
}