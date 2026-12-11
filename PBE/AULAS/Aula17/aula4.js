const fs = require('node:fs');
const path = require("node:path");

const CAMINHO_ARQUIVO = path.join(__dirname, 'maquinas.json');

function salvarMaquinas(maquinas) {
    const jsonTexto= JSON.stringify(maquinas, null, 2); // O JSON.stringify() é uma função que serve para transformar um objeto em uma string, ou seja, eu transformei a lista de máquinas em uma string para poder escrever dentro do arquivo maquinas.json

    //Gravação das informações no disco
    fs.writeFileSync(CAMINHO_ARQUIVO, jsonTexto, 'utf-8');
    console.log("Base de dados atualizada no disco com sucesso.");
}
    
    //Dados para iniciar a gravação
const dadosIniciais = [
    {id: 1, nome: "Torno CNC", setor: "Usinagem", status: "manutencao" },
    {id: 2, nome: "fresadora ferramenteira", setor: "Usinagem", status: "manutencao" },
    {id: 3, nome: "Prensa 50T", setor: "Estamparia", status: "operacional" }
]

//Chamar a função:
salvarMaquinas(dadosIniciais);

module.exports = {
    salvarMaquinas
}