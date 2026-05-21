with
    fonte as (
    select 
    * 
    from
    {{ source("erp", "clientes") }}
    )

    , renomeado as (
        select 
        cast(cod_cliente as int) as pk_cliente
        , cast(cod_localidade as int) as fk_localidade
        , primeiro_nome || ' ' || ultimo_nome as nome_cliente
        , email as email_cliente
        , tipo_cliente
        , data_inclusao
        , cpfcnpj
        , data_nascimento
        , endereco
        , cep
        from fonte
    )

select * from renomeado