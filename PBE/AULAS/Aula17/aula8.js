const fs = require('node:fs');
const path = require('node:path');

const lista = path.join(__dirname, 'maquinas.json');

// Trecho base para carregamento do array json ↓ 
function carregarDados() {
    if (!fs.existsSync(lista)) return [];
    const texto = fs.readFileSync(lista, 'utf-8');
    if(!texto.trim()) return [];
    return JSON.parse(texto);
}
function salvarMaquinas(maquinas) {
    fs.writeFileSync(lista, JSON.stringify(maquinas, null, 2), 'utf-8');
}
//Script para exclisão de registros
function removerMaquina(id) {
    const maquinas = carregarDados();
    const indice = maquinas.findIndex((m) => m.id === id);

    if (indice === -1){
        console.warn(`[AVISO] Nenhuma maquina encontrada com ID ${id}. nada a ser removido`)
        return false;
    }
    //Remove 1 item a partir do índice encontrado
    const [maquinaRemovida] = maquinas.splice(indice, 1) // O splice serve para apagar e determinar a quantidade de objetos consecutivos que desejo excluir do JSON.

    salvarMaquinas(maquinas);
    console.log(`[SUCESSO] Maquina'${maquinaRemovida.nome}' (ID: ${maquinaRemovida.id}) foi excluida`);
    return true;

}
//teste
console.log("Teste - Remover Maquina")
removerMaquina(5); // Remover a maquina 5
removerMaquina(999); // tenta remover uma maquina com um ID que não existe
