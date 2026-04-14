// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Inicializador {
    uint256 private valor;
    string private nome;
    address private proprietario;
    bool private ativo;

    // Construtor para inicializar as variáveis
    constructor(uint256 _valor, string memory _nome, address _proprietario, bool _ativo) {
        valor = _valor;
        nome = _nome;
        proprietario = _proprietario;
        ativo = _ativo;
    }

    // Funções getter para acessar as variáveis
    function getValor() public view returns (uint256) {
        return valor;
    }

    function getNome() public view returns (string memory) {
        return nome;
    }

    function getProprietario() public view returns (address) {
        return proprietario;
    }

    function getAtivo() public view returns (bool) {
        return ativo;
    }

    // Função para atualizar o status
    function setAtivo(bool _novoStatus) public {
        require(msg.sender == proprietario, "Apenas o proprietario pode alterar");
        ativo = _novoStatus;
    }
}
