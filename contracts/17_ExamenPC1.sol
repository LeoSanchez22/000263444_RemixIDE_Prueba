// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;
import "hardhat/console.sol";

contract Hospital263444 {

// Sección 3 punto c
    address public dirContrato = address(this);

    struct Paciente {
        uint id;
        string nombre;
        string diagnostico;
    }

    Paciente[] public pacientes;

    constructor() {
        console.log("Ejecutado por: 263444 - Leonardo Gabriel Sanchez Romero");
    }


// Sección 3 punto a
    function agregarElemento(uint _id, string memory _nombre, string memory _diagnostico) public {
        pacientes.push(Paciente(_id, _nombre, _diagnostico));
    }

//  Sección 3 punto b y e
    function contarElementos() public view returns (uint) {
        console.log("Ejecutado por: 263444 - Leonardo Gabriel Sanchez Romero");
        return pacientes.length;
    }

}