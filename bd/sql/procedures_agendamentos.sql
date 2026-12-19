use agendamentos;

DELIMITER $$

	drop procedure if exists criarCliente$$
    create procedure criarCliente(pNome varchar(50), pNumeroContato varchar(20), pEmail varchar(100))
    begin
		insert into cliente(nm_cliente, cd_numero_contato, nm_email) values(pNome, pNumeroContato, pEmail);
    end$$
    
    drop procedure if exists alterarCliente$$
    create procedure alterarCliente(pCodigo int, pNome varchar(50), pNumeroContato varchar(20), pEmail varchar(100))
    begin
		update cliente set nm_cliente = pNome, cd_numero_contato = pNumeroContato, nm_email = pEmail where cd_cliente = pCodigo;
    end$$
    
    drop procedure if exists criarProfissional$$
    create procedure criarProfissional(pNome varchar(100), pCpf varchar(13))
    begin
		insert into profissional(nm_profissional, cd_cpf) values(pNome, pCpf);
    end$$
    
    drop procedure if exists alterarProfissional$$
    create procedure alterarProfissional(pCodigo int,pNome varchar(100), pCpf varchar(13))
    begin
		update profissional set nm_profissional = pNome, cd_cpf = pCpf where cd_profissional = pCodigo;
    end$$
    
    

DELIMITER ;