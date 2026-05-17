// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;
import "hardhat/console.sol";

contract Hospital263444 {

    struct Paciente {
        uint id;
        string nombre;
        string diagnostico;
    }

    Paciente[] public pacientes;

    constructor() {
        console.log("Ejecutado por: 263444 - Leonardo Gabriel Sanchez Romero");
    }

}