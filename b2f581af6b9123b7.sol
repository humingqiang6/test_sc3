// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ExemploConstrutor {
    uint256 public numero;
    string public texto;
    address public dono;
    bool public ativo;

    constructor(uint256 _numero, string memory _texto, bool _ativo) {
        numero = _numero;
        texto = _texto;
        dono = msg.sender;
        ativo = _ativo;
    }
}