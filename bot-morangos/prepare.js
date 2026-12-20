module.exports = {
    prepared(name, table) {
        if (table) {
            return cachePrepares[name].replace('[table]', table)
        }
        return cachePrepares[name]
    }

}
const cachePrepares = []
function prepare(name, query) {
    cachePrepares[name] = query
}

prepare('insert',
    `INSERT INTO [table] SET ?`
)

prepare('update',
    `UPDATE [table] SET ? WHERE ?`
)

prepare('delete',
    `DELETE FROM [table] WHERE ?`
)

prepare('getWhiteLists',
    `SELECT * FROM white_list`
)

prepare('getWhiteListChannelIdInitiate',
    `SELECT * FROM [table] WHERE channel_id = ? and initiate = 1`
)

prepare('getWhiteListUserId',
    `SELECT * FROM [table] WHERE user_id = ?`
)

prepare('getAccountDiscord',
    `SELECT * FROM [table] WHERE discord = ?`
)

prepare('getHex',
    `SELECT * FROM [table] WHERE steam = ?`
)

prepare('validToken',
    `SELECT * FROM config_anpr WHERE config_anpr.token = ?`
)

prepare('getPassagem',
    `SELECT traffic_junction.imagem, traffic_junction.veiculosid, veiculos.placa
    FROM traffic_junction
    LEFT JOIN veiculos ON veiculos.veiculosid = traffic_junction.veiculosid
    WHERE traffic_junction.imagem = ?`
)

prepare('config/integracaoPoliceAtivas',
    `SELECT * FROM config_integracao_police WHERE config_integracao_police.ativo = 1`
)

prepare('config/anprAtivas',
    `SELECT config_anpr.config_anprid, config_anpr_intelbras.config_anpr_intelbrasid, config_anpr_intelbras.identificador, config_anpr_intelbras.descricao, config_anpr_intelbras.protocolo_comunicacao, config_anpr_intelbras.host, config_anpr_intelbras.porta, config_anpr_intelbras.usuario, config_anpr_intelbras.senha, config_anpr_intelbras.latitude, config_anpr_intelbras.sentidos, config_anpr_intelbras.longitude, config_anpr_intelbras.tempo_pulso, config_anpr_intelbras.evento_code, modelos_anpr_intelbras.url_snap, modelos_anpr_intelbras.nome_modelo, modelos_anpr_intelbras.delimitador, modelos_anpr_intelbras.delimitador_tam, modelos_anpr_intelbras.texto_header, modelos_anpr_intelbras.image_header 
    FROM config_anpr_intelbras
    LEFT JOIN config_anpr ON config_anpr.config_anprid = config_anpr_intelbras.config_anprid
    LEFT JOIN modelos_anpr_intelbras ON modelos_anpr_intelbras.modelos_anpr_intelbrasid = config_anpr_intelbras.modelos_anpr_intelbrasid
    WHERE config_anpr.modo = ? AND config_anpr_intelbras.ativo = ? AND config_anpr_intelbras.ultima_conexao <= ? AND config_anpr.date_deleted IS NULL AND config_anpr_intelbras.date_deleted IS NULL`
)

prepare('getTrafficIntegracaoPolice',
    `SELECT traffic_junction.traffic_junctionid, traffic_junction.veiculosid, config_anpr_intelbras.latitude, config_anpr_intelbras.longitude, traffic_junction.velocidade, traffic_junction.imagem, traffic_junction.utc, veiculos.placa, config_anpr_intelbras.identificador
    FROM traffic_junction
    LEFT JOIN veiculos ON veiculos.veiculosid = traffic_junction.veiculosid
    LEFT JOIN config_anpr_intelbras ON config_anpr_intelbras.config_anpr_Intelbrasid = traffic_junction.config_anpr_intelbrasid

    WHERE traffic_junction.date_created >= ? AND
    NOT EXISTS 
    (
        SELECT 1 
        FROM traffic_integracao_police
        WHERE traffic_integracao_police.traffic_junctionid = traffic_junction.traffic_junctionid AND traffic_integracao_police.script = ?
    )
    ORDER BY traffic_junction.utc DESC
    LIMIT ?`
)