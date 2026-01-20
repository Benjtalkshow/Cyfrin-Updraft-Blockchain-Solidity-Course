// SPDX-License-Identifier: MIT
pragma solidity 0.8.24; // solidty versions

contract SimpleStorage {
    // Basic types: boolean, uint, int, address, bytes
    uint256 myFavoriteNumber;
    //uint256[] listOfFavoriteNumber;
    struct Person {
        uint256 favoriteNumber;
        string name;
    }

    Person[] public listOfPeople;
    mapping(string => uint256) public nameTFavoriteNumber;

    // Person public pat = Person({favoriteNumber: 7, name: "Pat"});
    function store(uint256 _favoriteNumber) public {
        myFavoriteNumber = _favoriteNumber;
    }

    function retrieve() public view returns (uint256) {
        return myFavoriteNumber;
    }
    //calldata, memory, storage
    function addPerson(string memory _name, uint256 _favoriteNumber) public {
        listOfPeople.push(Person(_favoriteNumber, _name));
        nameTFavoriteNumber[_name] = _favoriteNumber;
    }
}
