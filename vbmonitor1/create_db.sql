PRAGMA foreign_keys = ON;

CREATE TABLE usuario (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    senha_hash TEXT NOT NULL,
    perfil TEXT CHECK (
        perfil IN ('JORNALISTA', 'COORDENACAO', 'ESTAGIARIO')
    ) NOT NULL,
    ativo BOOLEAN DEFAULT 1
);

CREATE TABLE fonte (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT NOT NULL,
    url_base TEXT NOT NULL UNIQUE,
    tipo_coleta TEXT CHECK (
        tipo_coleta IN ('RSS', 'API', 'SCRAPING')
    ) NOT NULL,
    url_rss_api TEXT,
    data_cadastro DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE municipio (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT NOT NULL UNIQUE,
    regiao TEXT
);

CREATE TABLE pauta (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT NOT NULL UNIQUE,
    descricao TEXT
);

CREATE TABLE noticia (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    titulo TEXT NOT NULL,
    url TEXT NOT NULL UNIQUE,
    fonte_id INTEGER NOT NULL,
    data_publicacao DATETIME NOT NULL,
    texto_resumo TEXT,
    coletado_em DATETIME DEFAULT CURRENT_TIMESTAMP,
    deduplicado BOOLEAN DEFAULT 0,
    FOREIGN KEY (fonte_id) REFERENCES fonte(id)
);

CREATE TABLE classificacao_pauta (
    noticia_id INTEGER NOT NULL,
    pauta_id INTEGER NOT NULL,
    metodo_classificacao TEXT CHECK (
        metodo_classificacao IN ('AUTOMATICO', 'MANUAL')
    ) NOT NULL,
    PRIMARY KEY (noticia_id, pauta_id),
    FOREIGN KEY (noticia_id) REFERENCES noticia(id),
    FOREIGN KEY (pauta_id) REFERENCES pauta(id)
);

CREATE TABLE classificacao_municipio (
    noticia_id INTEGER NOT NULL,
    municipio_id INTEGER NOT NULL,
    revisado_por INTEGER,
    PRIMARY KEY (noticia_id, municipio_id),
    FOREIGN KEY (noticia_id) REFERENCES noticia(id),
    FOREIGN KEY (municipio_id) REFERENCES municipio(id),
    FOREIGN KEY (revisado_por) REFERENCES usuario(id)
);

CREATE TABLE acesso_noticia (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    noticia_id INTEGER NOT NULL,
    usuario_id INTEGER,
    timestamp DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (noticia_id) REFERENCES noticia(id),
    FOREIGN KEY (usuario_id) REFERENCES usuario(id)
);

CREATE TABLE favorito (
    usuario_id INTEGER NOT NULL,
    noticia_id INTEGER NOT NULL,
    salvo_em DATETIME DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (usuario_id, noticia_id),
    FOREIGN KEY (usuario_id) REFERENCES usuario(id),
    FOREIGN KEY (noticia_id) REFERENCES noticia(id)
);

CREATE INDEX idx_noticia_data ON noticia(data_publicacao);
CREATE INDEX idx_noticia_fonte ON noticia(fonte_id);
CREATE INDEX idx_acesso_noticia ON acesso_noticia(noticia_id);
CREATE INDEX idx_class_pauta ON classificacao_pauta(pauta_id);
CREATE INDEX idx_class_municipio ON classificacao_municipio(municipio_id);
