// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;

import "hardhat/console.sol";

contract Hospital263444 {

    address public dirContrato = address(this);

    struct Paciente {
        uint id;
        string nombre;
        string diagnostico;
        bool estado;
    }

    Paciente[] public pacientes;

    modifier logEjecucion() {
        console.log("Ejecutado por: 263444 - Leonardo Gabriel Sanchez Romero");
        _;
    }

    constructor() logEjecucion {
    }

    function agregarElemento(uint _id, string memory _nombre, string memory _diagnostico, bool _estado) public logEjecucion {
        require(bytes(_nombre).length > 0, "El nombre del paciente no puede estar vacio");

        for(uint i = 0; i < pacientes.length; i++) {
            require(pacientes[i].id != _id, "Paciente con ese ID ya existe");
        }

        pacientes.push(Paciente(_id, _nombre, _diagnostico, _estado));
    }

    function contarElementos() public view logEjecucion returns (uint) {
        return pacientes.length;
    }

    // 5. a) Función para inactivar un elemento basado en su posición (inicia en 0)
    function inactivarElemento(uint _posicion) public logEjecucion {
        require(_posicion < pacientes.length, "Posicion fuera de rango");
        pacientes[_posicion].estado = false;
    }

    // 5. b) Función si el contrato termina en [0-8]
    function pintarElementosActivos() public view logEjecucion {
        for(uint i = 0; i < pacientes.length; i++) {
            if(pacientes[i].estado == true) {
                console.log("Paciente activo:", pacientes[i].id, pacientes[i].nombre);
            }
        }
    }

    // 5. b) Función si el contrato termina en [9-F]
    function pintarElementosImpares() public view logEjecucion {
        for(uint i = 0; i < pacientes.length; i++) {
            if(pacientes[i].id % 2 != 0) { // Verifica si el residuo de dividir entre 2 es distinto de 0 (impar)
                console.log("Paciente ID impar:", pacientes[i].id, pacientes[i].nombre);
            }
        }
    }

}