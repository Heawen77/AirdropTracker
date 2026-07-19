// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract AirdropTracker {
    struct Airdrop {
        string projectName;
        uint256 expectedDate;
        bool isClaimed;
    }

    mapping(address => Airdrop[]) private userAirdrops;

    // Yeni bir proje ekleme fonksiyonu
    function addAirdrop(string memory _projectName, uint256 _expectedDate) public {
        userAirdrops[msg.sender].push(Airdrop(_projectName, _expectedDate, false));
    }

    // Projeyi "Ödül Alındı" olarak işaretleme
    function markAsClaimed(uint256 _index) public {
        require(_index < userAirdrops[msg.sender].length, "Gecersiz indeks");
        userAirdrops[msg.sender][_index].isClaimed = true;
    }

    // Kaydettiğin tüm projeleri listeleme
    function getMyAirdrops() public view returns (Airdrop[] memory) {
        return userAirdrops[msg.sender];
    }
}
