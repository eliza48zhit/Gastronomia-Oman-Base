// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title Gastronomia_Oman
 * @dev Registro de inercia termica y procesos de marinado acido.
 * Optimizacion: Custom Errors para gas y validacion estricta de 48h.
 * Serie: Sabores de Asia (#7)
 */
contract Gastronomia_Oman {

    error RangoExcedido(string parametro, uint256 valor);
    error YaVotado(address voter);
    error IDInvalido(uint256 id);
    error NombreRequerido();

    struct Plato {
        string nombre;
        string ingredientes;
        string preparacion;
        uint256 nivelAcidezMarinado; // Escala de pH/intensidad (1-100)
        uint256 horasInerciaTermica; // Tiempo de coccion bajo tierra
        bool usaVinagreDatil;        // Validador de fermento local
        uint256 likes;
        uint256 dislikes;
    }

    mapping(uint256 => Plato) public registroCulinario;
    mapping(uint256 => mapping(address => bool)) public hasVoted;
    
    uint256 public totalRegistros;
    address public owner;

    constructor() {
        owner = msg.sender;
        // Inauguramos con el Shuwa (El limite de las 48h)
        registrarPlato(
            "Shuwa", 
            "Cordero o camello, especias baharat, vinagre de datil, hojas de platano.",
            "Marinado acido de 24h y coccion enterrada en horno de arena durante 48h.",
            90, 
            48, 
            true
        );
    }

    function registrarPlato(
        string memory _nombre, 
        string memory _ingredientes,
        string memory _preparacion,
        uint256 _acidez, 
        uint256 _horas,
        bool _vinagre
    ) public {
        if (bytes(_nombre).length == 0) revert NombreRequerido();
        if (_acidez > 100) revert RangoExcedido("Acidez", _acidez);
        if (_horas > 48) revert RangoExcedido("Horas", _horas);

        totalRegistros++;
        registroCulinario[totalRegistros] = Plato({
            nombre: _nombre,
            ingredientes: _ingredientes,
            preparacion: _preparacion,
            nivelAcidezMarinado: _acidez,
            horasInerciaTermica: _horas,
            usaVinagreDatil: _vinagre,
            likes: 0,
            dislikes: 0
        });
    }

    function darLike(uint256 _id) public {
        if (_id == 0 || _id > totalRegistros) revert IDInvalido(_id);
        if (hasVoted[_id][msg.sender]) revert YaVotado(msg.sender);
        
        registroCulinario[_id].likes++;
        hasVoted[_id][msg.sender] = true;
    }

    function darDislike(uint256 _id) public {
        if (_id == 0 || _id > totalRegistros) revert IDInvalido(_id);
        if (hasVoted[_id][msg.sender]) revert YaVotado(msg.sender);
        
        registroCulinario[_id].dislikes++;
        hasVoted[_id][msg.sender] = true;
    }
}
