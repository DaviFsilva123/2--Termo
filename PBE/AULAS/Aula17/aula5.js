const { carregarDados } = require("./aula1");
const { salvarMaquinas } = require("./aula4");


function adicionarMaquinacomValidacao (novaMaquina) {
    const maquinas = carregarDados();

    //Verificar se existe o mesmo ID:
    const idJaExiste = maquinas.some((m) => m.id === novaMaquina.id);

    if (idJaExiste) {
        console.error(`[Erro] Operacao cancelada: Já existe uma maquina com o ID ${novaMaquina.id}.`);
        return false
    }

        maquinas.push(novaMaquina);
    salvarMaquinas(maquinas);
    console.log(`[SUCESSO] Maquina '${novaMaquina.nome}' adicionada com sucesso!`);
    return true;
    
    
    
}

//Teste de gravação
adicionarMaquinacomValidacao({id: 1, nome: "Torno", setor: "Usinagem", status: "operacional"}) //Deve Falhar
adicionarMaquinacomValidacao({id: 5, nome: "Guilhotina Hidraulica", setor: "Corte", status: "operacional"}) // Deve salvar 