const fs = require('node:fs');
const path = require('node:path');


function adicionarMaquinacomValidacao (novaMaquina) {
    const maquinas = carregarDados(); // Cria uma variavel para armazenar uma função

    //Verificar se existe o mesmo ID:
    const idJaExiste = maquinas.some((m) => m.id === novaMaquina.id);

    if (idJaExiste) {
        console.error(`[Erro] Operacao cancelada: Já existe uma maquina com o ID ${novaMaquina.id}.`);
        return false
    }

        maquinas.push(novaMaquina); // O push serve para empurrar a informação novaMaquina para dentro de maquinas.
    salvarMaquinas(maquinas);
    console.log(`[SUCESSO] Maquina '${novaMaquina.nome}' adicionada com sucesso!`);
    return true;
    
    
    
}

//Teste de gravação
adicionarMaquinacomValidacao({id: 1, nome: "Torno", setor: "Usinagem", status: "operacional"}) //Deve Falhar
adicionarMaquinacomValidacao({id: 5, nome: "Guilhotina Hidraulica", setor: "Corte", status: "operacional"}) // Deve salvar 