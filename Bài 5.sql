use session_02;
drop table customer;
create table customer (
	customer_id int auto_increment primary key,
    fullname varchar(100) not null,
    email varchar(100) not null unique
);
create table wallet(
	wallet_id int auto_increment primary key,
    customer_id int not null unique,
    balance decimal(18,2) not null check(balance>=0) default 0.00,
    foreign key (customer_id) references customer(customer_id)
);
drop table wallet;
create table wallet_transaction(
	transaction_id int auto_increment primary key,
    wallet_id int not null,
    transaction_type varchar(50) not null check(transaction_type in ('deposit' , 'withdraw','payment')),
    transaction_date datetime not null default current_timestamp,
    transaction_status varchar(50) not null check(transaction_status in ('pending', 'success', 'failed')), 
    amount decimal(18,2) not null check (amount>0),
	foreign key (wallet_id) references wallet(wallet_id)
);