// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;

import "hardhat/console.sol";

contract Hospital263444 {

    address public dirContrato = address(this);

    // Sección 4 punto A
    struct Paciente {
        uint id;
        string nombre;
        string diagnostico;
        bool estado;
    }

    Paciente[] public pacientes;

    // Sección 4 punto D
    modifier logEjecucion() {
        console.log("Ejecutado por: 263444 - Leonardo Gabriel Sanchez Romero");
        _;
    }

    constructor() logEjecucion {
    }

    function agregarElemento(uint _id, string memory _nombre, string memory _diagnostico, bool _estado) public logEjecucion {
        
        // Sección 4 punto C Y B
        require(bytes(_nombre).length > 0, "El nombre del paciente no puede estar vacio");

        for(uint i = 0; i < pacientes.length; i++) {
            require(pacientes[i].id != _id, "Paciente con ese ID ya existe");
        }

        pacientes.push(Paciente(_id, _nombre, _diagnostico, _estado));
    }

    function contarElementos() public view logEjecucion returns (uint) {
        return pacientes.length;
    }

}