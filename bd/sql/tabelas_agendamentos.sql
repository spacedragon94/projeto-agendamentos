drop schema if exists agendamentos;
create schema agendamentos;
use agendamentos;

create table cliente (
	cd_cliente int auto_increment,
    nm_cliente varchar(50),
    cd_numero_contato varchar(20),
	nm_email varchar(100) unique,
    constraint pk_cliente primary key (cd_cliente)
);

create table servico(
	cd_servico int auto_increment,
    nm_servico varchar(100),
    qt_min_servico int,
    constraint pk_servico primary key (cd_servico)
);

create table profissional(
	cd_profissional int auto_increment,
    nm_profissional varchar(100),
    cd_cpf varchar(13) unique,
    constraint pk_profissional primary key (cd_profissional)
);

create table capacidade (
	cd_profissional int,
    cd_servico int,
    constraint fk_capacidade_profissional foreign key (cd_profissional) references profissional(cd_profissional),
    constraint fk_capacidade_servico foreign key (cd_servico) references servico(cd_servico),
    constraint pk_capacidade primary key (cd_profissional, cd_servico) 
);

create table disponibilidade (
	cd_disponibilidade int auto_increment,
	hr_inicio_disponibilidade datetime,
    hr_fim_disponibilidade datetime,
    cd_profissional int,
    constraint fk_disponibilidade_profissional foreign key (cd_profissional) references profissional(cd_profissional),
    constraint pk_disponibilidade primary key (cd_disponibilidade)
);

create table estado_agendamento(
	cd_estado_agendamento int auto_increment,
    nm_estado_agendamento varchar(50),
    constraint pk_estado_agendamento primary key (cd_estado_agendamento)
);

create table agendamento(
	cd_agendamento int auto_increment,
    dt_agendamento datetime,
    cd_estado_agendamento int,
    cd_cliente int,
    constraint fk_agendamento_cliente foreign key (cd_cliente) references cliente(cd_cliente),
    constraint fk_agendamento_estado_agendamento foreign key (cd_estado_agendamento) references estado_agendamento(cd_estado_agendamento),
    constraint pk_agendamento primary key (cd_agendamento)
);

create table item_agendamento (
	cd_agendamento int,
    cd_profissional int,
    cd_servico int,
    constraint fk_item_agendamento_agendamento foreign key (cd_agendamento) references agendamento(cd_agendamento),
    constraint fk_item_agendamento_profissional foreign key (cd_profissional) references profissional(cd_profissional),
    constraint fk_item_agendamento_servico foreign key (cd_servico) references servico(cd_servico),
    constraint pk_item_agendamento primary key (cd_agendamento, cd_profissional, cd_servico)
);
