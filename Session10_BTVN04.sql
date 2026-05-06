use btvn;

create table Pharmacy_Inventory (
	Inventory_ID int auto_increment primary key,
	Drug_Name varchar(255),
	Batch_Number varchar(50),
	Expiry_Date date,
	Quantity int
);

create index idx_drug_name on Pharmacy_Inventory(Drug_Name);
create index idx_expiry_date on Pharmacy_Inventory(Expiry_Date);

create index idx_drug_expiry on Pharmacy_Inventory(Drug_Name, Expiry_Date);
-- 2 INDEX đơn: tìm chậm hơn vì phải chọn 1 trong 2
-- Composite index: tìm nhanh hơn vì lọc lần lượt

explain select * from Pharmacy_Inventory
where Drug_Name = 'Paracetamol'
	and Expiry_Date < '2026-12-31';

-- Khi sử dụng LIKE '%keyword%': phải quét toàn bộ bảng --> mất INDEX
-- Giải pháp: dùng LIKE 'keyword%' hoặc FULLTEXT

