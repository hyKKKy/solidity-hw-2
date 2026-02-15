// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;

library ArrayLibrary {
    function find(uint[] storage arr, uint value) internal view returns (bool, uint) {
        for (uint i = 0; i < arr.length; i++) {
            if (arr[i] == value) return (true, i);
        }
        return (false, 0);
    }

    function remove(uint[] storage arr, uint index) internal {
        require(index < arr.length, "Index out of bounds");
        arr[index] = arr[arr.length - 1];
        arr.pop();
    }

    function sort(uint[] storage arr) internal {
        for (uint i = 0; i < arr.length; i++) {
            for (uint j = i + 1; j < arr.length; j++) {
                if (arr[i] > arr[j]) {
                    (arr[i], arr[j]) = (arr[j], arr[i]);
                }
            }
        }
    }
}

contract ArrayUtils {
    using ArrayLibrary for uint[];

    uint[] public numbers;

    function addNumber(uint _num) public {
        numbers.push(_num);
    }

    function removeNumber(uint index) public {
        numbers.remove(index);
    }

    function sortNumbers() public {
        numbers.sort();
    }

    function findNumber(uint _num) public view returns (bool, uint) {
        return numbers.find(_num);
    }

}
