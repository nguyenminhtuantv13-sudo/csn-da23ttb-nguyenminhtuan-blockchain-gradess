// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract QuanLyDiem {
    address public giaoVien; 

    mapping(address => uint) private bangDiem;

    modifier chiGiaoVien() {
        require(msg.sender == giaoVien, "Ban khong phai giao vien, khong co quyen sua!");
        _;
    }

    constructor() {
        giaoVien = msg.sender;
    }

    function nhapDiem(address _sinhVien, uint _diemSo) public chiGiaoVien {
        require(_diemSo <= 10, "Diem so khong hop le!"); 
        bangDiem[_sinhVien] = _diemSo;
    }

    function xemDiem(address _sinhVien) public view returns (uint) {
        return bangDiem[_sinhVien];
    }
}
