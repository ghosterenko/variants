IF DB_ID(N'Exam0201_Demo') IS NULL CREATE DATABASE [Exam0201_Demo];
GO
USE [Exam0201_Demo];
GO
IF OBJECT_ID(N'dbo.Items', N'U') IS NOT NULL DROP TABLE dbo.Items;
IF OBJECT_ID(N'dbo.AppUsers', N'U') IS NOT NULL DROP TABLE dbo.AppUsers;
IF OBJECT_ID(N'dbo.AppRoles', N'U') IS NOT NULL DROP TABLE dbo.AppRoles;
IF OBJECT_ID(N'dbo.CategoryLookup', N'U') IS NOT NULL DROP TABLE dbo.CategoryLookup;
GO
CREATE TABLE dbo.AppRoles (RoleId INT NOT NULL PRIMARY KEY, RoleName NVARCHAR(40) NOT NULL UNIQUE);
CREATE TABLE dbo.AppUsers (UserId INT IDENTITY(1,1) PRIMARY KEY, Login NVARCHAR(50) NOT NULL UNIQUE, Password NVARCHAR(100) NOT NULL, RoleId INT NOT NULL REFERENCES dbo.AppRoles(RoleId));
CREATE TABLE dbo.CategoryLookup (Id INT NOT NULL PRIMARY KEY, Name NVARCHAR(180) NOT NULL UNIQUE);
CREATE TABLE dbo.Items (ItemId INT IDENTITY(1,1) NOT NULL PRIMARY KEY, [Sku] NVARCHAR(180) NOT NULL, [Name] NVARCHAR(180) NOT NULL, [CategoryId] INT NOT NULL REFERENCES dbo.CategoryLookup(Id), [CapacityLiters] INT NOT NULL, [Price] DECIMAL(12,2) NOT NULL, [StockBalance] INT NOT NULL, ImagePath NVARCHAR(260) NULL, CONSTRAINT UQ_Items_Sku UNIQUE ([Sku]), CONSTRAINT CK_Items_CapacityLiters CHECK ([CapacityLiters] > 0), CONSTRAINT CK_Items_Price CHECK ([Price] >= 0), CONSTRAINT CK_Items_StockBalance CHECK ([StockBalance] >= 0));
INSERT INTO dbo.AppRoles (RoleId,RoleName) VALUES (1,N'Пользователь'),(2,N'Администратор');
INSERT INTO dbo.AppUsers (Login,Password,RoleId) VALUES (N'user01',N'User01!',1);
INSERT INTO dbo.AppUsers (Login,Password,RoleId) VALUES (N'admin01',N'Admin01!',2);
INSERT INTO dbo.AppUsers (Login,Password,RoleId) VALUES (N'user02',N'User02!',1);
INSERT INTO dbo.AppUsers (Login,Password,RoleId) VALUES (N'admin02',N'Admin02!',2);
INSERT INTO dbo.AppUsers (Login,Password,RoleId) VALUES (N'user03',N'User03!',1);
INSERT INTO dbo.AppUsers (Login,Password,RoleId) VALUES (N'admin03',N'Admin03!',2);
INSERT INTO dbo.AppUsers (Login,Password,RoleId) VALUES (N'user04',N'User04!',1);
INSERT INTO dbo.AppUsers (Login,Password,RoleId) VALUES (N'admin04',N'Admin04!',2);
INSERT INTO dbo.AppUsers (Login,Password,RoleId) VALUES (N'user05',N'User05!',1);
INSERT INTO dbo.AppUsers (Login,Password,RoleId) VALUES (N'admin05',N'Admin05!',2);
INSERT INTO dbo.CategoryLookup (Id,Name) VALUES (1,N'Городские');
INSERT INTO dbo.CategoryLookup (Id,Name) VALUES (2,N'Туристические');
INSERT INTO dbo.CategoryLookup (Id,Name) VALUES (3,N'Спортивные');
INSERT INTO dbo.CategoryLookup (Id,Name) VALUES (4,N'Дорожные');
INSERT INTO dbo.CategoryLookup (Id,Name) VALUES (5,N'Специальные');
INSERT INTO dbo.Items (Sku,Name,CategoryId,CapacityLiters,Price,StockBalance,ImagePath) VALUES (N'DEMO-0001',N'Треккинговый рюкзак 35 л',2,35,4690,12,N'Images/item01.jpg');
INSERT INTO dbo.Items (Sku,Name,CategoryId,CapacityLiters,Price,StockBalance,ImagePath) VALUES (N'DEMO-0002',N'Городской рюкзак 18 л',1,18,1990,20,N'Images/item02.jpg');
INSERT INTO dbo.Items (Sku,Name,CategoryId,CapacityLiters,Price,StockBalance,ImagePath) VALUES (N'DEMO-0003',N'Рюкзак для ноутбука 22 л',1,22,3290,14,N'Images/item03.jpg');
INSERT INTO dbo.Items (Sku,Name,CategoryId,CapacityLiters,Price,StockBalance,ImagePath) VALUES (N'DEMO-0004',N'Походный рюкзак 65 л',2,65,8990,7,N'Images/item04.jpg');
INSERT INTO dbo.Items (Sku,Name,CategoryId,CapacityLiters,Price,StockBalance,ImagePath) VALUES (N'DEMO-0005',N'Велорюкзак 12 л',3,12,2490,18,N'Images/item05.jpg');
INSERT INTO dbo.Items (Sku,Name,CategoryId,CapacityLiters,Price,StockBalance,ImagePath) VALUES (N'DEMO-0006',N'Туристический рюкзак 45 л',2,45,5790,9,NULL);
INSERT INTO dbo.Items (Sku,Name,CategoryId,CapacityLiters,Price,StockBalance,ImagePath) VALUES (N'DEMO-0007',N'Школьный рюкзак 20 л',1,20,2190,13,NULL);
INSERT INTO dbo.Items (Sku,Name,CategoryId,CapacityLiters,Price,StockBalance,ImagePath) VALUES (N'DEMO-0008',N'Беговой жилет-рюкзак 8 л',3,8,3490,11,NULL);
INSERT INTO dbo.Items (Sku,Name,CategoryId,CapacityLiters,Price,StockBalance,ImagePath) VALUES (N'DEMO-0009',N'Экспедиционный рюкзак 80 л',2,80,10990,5,NULL);
INSERT INTO dbo.Items (Sku,Name,CategoryId,CapacityLiters,Price,StockBalance,ImagePath) VALUES (N'DEMO-0010',N'Рюкзак для ручной клади 30 л',4,30,4590,8,NULL);
INSERT INTO dbo.Items (Sku,Name,CategoryId,CapacityLiters,Price,StockBalance,ImagePath) VALUES (N'DEMO-0011',N'Водонепроницаемый рюкзак 25 л',3,25,5190,6,NULL);
INSERT INTO dbo.Items (Sku,Name,CategoryId,CapacityLiters,Price,StockBalance,ImagePath) VALUES (N'DEMO-0012',N'Рюкзак для путешествий 40 л',4,40,6290,10,NULL);
INSERT INTO dbo.Items (Sku,Name,CategoryId,CapacityLiters,Price,StockBalance,ImagePath) VALUES (N'DEMO-0013',N'Городской рюкзак 15 л',1,15,1890,16,NULL);
INSERT INTO dbo.Items (Sku,Name,CategoryId,CapacityLiters,Price,StockBalance,ImagePath) VALUES (N'DEMO-0014',N'Туристический рюкзак 55 л',2,55,7490,8,NULL);
INSERT INTO dbo.Items (Sku,Name,CategoryId,CapacityLiters,Price,StockBalance,ImagePath) VALUES (N'DEMO-0015',N'Рюкзак для фототехники 24 л',5,24,6790,7,NULL);
INSERT INTO dbo.Items (Sku,Name,CategoryId,CapacityLiters,Price,StockBalance,ImagePath) VALUES (N'DEMO-0016',N'Детский рюкзак 12 л',1,12,1690,15,NULL);
INSERT INTO dbo.Items (Sku,Name,CategoryId,CapacityLiters,Price,StockBalance,ImagePath) VALUES (N'DEMO-0017',N'Туристический рюкзак 28 л',2,28,4190,10,NULL);
INSERT INTO dbo.Items (Sku,Name,CategoryId,CapacityLiters,Price,StockBalance,ImagePath) VALUES (N'DEMO-0018',N'Рюкзак с отделением для обуви 32 л',3,32,2990,12,NULL);
INSERT INTO dbo.Items (Sku,Name,CategoryId,CapacityLiters,Price,StockBalance,ImagePath) VALUES (N'DEMO-0019',N'Дорожный рюкзак 36 л',4,36,5490,6,NULL);
INSERT INTO dbo.Items (Sku,Name,CategoryId,CapacityLiters,Price,StockBalance,ImagePath) VALUES (N'DEMO-0020',N'Герморюкзак для сплава 30 л',5,30,4890,9,NULL);
INSERT INTO dbo.Items (Sku,Name,CategoryId,CapacityLiters,Price,StockBalance,ImagePath) VALUES (N'DEMO-0021',N'Городской рюкзак 24 л',1,24,2590,22,NULL);
INSERT INTO dbo.Items (Sku,Name,CategoryId,CapacityLiters,Price,StockBalance,ImagePath) VALUES (N'DEMO-0022',N'Туристический рюкзак 70 л',2,70,9490,4,NULL);
INSERT INTO dbo.Items (Sku,Name,CategoryId,CapacityLiters,Price,StockBalance,ImagePath) VALUES (N'DEMO-0023',N'Рюкзак для роликов 26 л',3,26,3790,5,NULL);
INSERT INTO dbo.Items (Sku,Name,CategoryId,CapacityLiters,Price,StockBalance,ImagePath) VALUES (N'DEMO-0024',N'Рюкзак-органайзер 21 л',4,21,3590,12,NULL);
INSERT INTO dbo.Items (Sku,Name,CategoryId,CapacityLiters,Price,StockBalance,ImagePath) VALUES (N'DEMO-0025',N'Лёгкий складной рюкзак 16 л',4,16,1390,25,NULL);
GO
SELECT COUNT(*) AS ItemCount FROM dbo.Items;
GO
