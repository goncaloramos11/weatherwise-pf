CREATE TABLE Localidade (
    localidade_id INTEGER PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

CREATE TABLE Condicao_Climatica(
    condicao_climatica_id INTEGER PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

CREATE TABLE Observacao_Climatica(
    observacao_climatica_id INTEGER PRIMARY KEY,
    localidade_id INT REFERENCES Localidade(localidade_id),
    condicao_climatica_id INT REFERENCES Condicao_Climatica(condicao_climatica_id),
    temperatura DECIMAL NOT NULL,
    data TIMESTAMP NOT NULL
);

CREATE TABLE Historico_Consulta(
    historico_consulta_id INTEGER PRIMARY KEY,
    autor VARCHAR(100) NOT NULL,
    data TIMESTAMP NOT NULL,
    localidade_id INT REFERENCES Localidade(localidade_id)
);