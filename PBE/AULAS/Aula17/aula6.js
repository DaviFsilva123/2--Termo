const fs = require('node:fs');
const path = require('node:path');

const lista = path.join(__dirname, 'maquinas.json');

// Trecho base para carregamento do array json ↓
function carregarDados() {
    if (!fs.existsSync(lista)) return [];

    const texto = fs.readFileSync(lista, 'utf-8');

    if(!texto.trim()) return [];
    return JSON.parse(texto)

}

function salvarMaquinas(maquinas){
    fs.writeFileSync(lista, JSON.stringify(maquinas, null, 2), 'utf-8');

}
// Trecho de atualização (update) ↓
function atualizarStatus(id, novoStatus){

    const maquinas = carregarDados();


    const maquina = maquinas.find((m) => m.id === id);

    if(!maquina) {
        console.warn(`[AVISO] Maquina com ID ${id} nao foi encontrada`);
        return false;
    }

    const statusAnterior = maquina.status;
    maquina.status = novoStatus; // faz alteração na memória

    salvarMaquinas(maquinas); //Grava no disco

    console.log(`[SUCESSO] Maquina ID ${id} alterada: '${statusAnterior}'-> '${novoStatus}'`);
    return true;
}

//Teste

console.log("=== Teste Exercicío 6: Atualizar Status ===")
atualizarStatus(5, "operacional"); // Atualiza a máquina ID 2
atualizarStatus(1, "manutencao"); // Testa um ID não existente