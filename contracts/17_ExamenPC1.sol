// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;

import "hardhat/console.sol";

contract Hospital263444 {

    address public dirContrato = address(this);

    // Sección 6 A
    uint256 public cantidad;

    struct Paciente {
        uint id;
        string nombre;
        string diagnostico;
        bool estado;
    }

    // Sección 6 B
    mapping(uint => Paciente) public pacientes;
    
    // Sección 6 C
    uint[] private listaIds;

    modifier logEjecucion() {
        console.log("Ejecutado por: 263444 - Leonardo Gabriel Sanchez Romero");
        _;
    }

    constructor() logEjecucion {
    }

    function agregarElemento(uint _id, string memory _nombre, string memory _diagnostico, bool _estado) public logEjecucion {
        require(bytes(_nombre).length > 0, "El nombre del paciente no puede estar vacio");

         // Sección 6 C y A
        require(pacientes[_id].id == 0, "Paciente con ese ID ya existe");

        pacientes[_id] = Paciente(_id, _nombre, _diagnostico, _estado);
        
        listaIds.push(_id);

        cantidad++;
    }

     // Sección 6 C
    function contarElementos() public view logEjecucion returns (uint) {
        return cantidad;
    }

     // Sección 6 D
    function inactivarElemento(uint _id) public logEjecucion {
        require(pacientes[_id].id == _id, "Paciente no existe");
        pacientes[_id].estado = false;
    }

    // Sección 6 C
    function pintarElementosActivos() public view logEjecucion {
        for(uint i = 0; i < listaIds.length; i++) {
            uint currentId = listaIds[i];
            if(pacientes[currentId].estado == true) {
                console.log("Paciente activo:", pacientes[currentId].id, pacientes[currentId].nombre);
            }
        }
    }

    function pintarElementosImpares() public view logEjecucion {
        for(uint i = 0; i < listaIds.length; i++) {
            uint currentId = listaIds[i];
            if(currentId % 2 != 0) {
                console.log("Paciente ID impar:", pacientes[currentId].id, pacientes[currentId].nombre);
            }
        }
    }

}