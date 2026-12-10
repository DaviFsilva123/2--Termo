
const fs = require('node:fs');
const path = require("node:path");


const CAMINHO_ARQUIVO = path.join(__dirname, 
    'maquinas.json');

function carregarDados() {

    try{
            if(!fs.existsSync(CAMINHO_ARQUIVO)){
            console.warn("aviso: 'maquinas.json' não encontrado. Iniciando lista vasia");
            return[];
        }
        const texto = fs.readFileSync (CAMINHO_ARQUIVO, 'utf-8')

        if(!texto.trim()){
            return [];
        }
        return JSON.parse(texto);
    } catch (erro){
        console.error("erro critico ao carregar dados:", error.message);  
        return[];
    }
   
} 

const dados = carregarDados();
console.log("maquinas carregadas com sucesso:", dados.length);

module.exports = {
    carregarDados
}