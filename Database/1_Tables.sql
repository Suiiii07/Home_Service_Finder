use Home_Service_Finder
create database Home_Service_Finder

--All Tables--
create table StateDetails(
	State_ID int primary key identity(1,1),
	State_Name varchar(50) unique
)


create table CityDetails(
	City_ID int primary key identity(1,1),
	City_Name varchar(50) unique,
	State_ID int Foreign Key References StateDetails(State_ID)
)

create table UserDetails(
	User_ID int primary key identity(1,1),
	User_Name varchar(50) not null,--
	User_EmailID varchar(100) unique,--
	User_Address varchar(200) not null,--
	User_ContactNo varchar(10) not null,--
	User_Password varchar(50) not null,--
	User_Role varchar(50) not null,--
	City_ID int Foreign Key References CityDetails(City_ID),
	Created_DateTime DateTime DEFAULT Getdate(),
	Modified_DateTime DateTime DEFAULT Getdate(),
	State_ID varchar(50)-------changed to int  
)---------------created------

alter table UserDetails alter column User_ContactNo varchar(10)

alter table UserDetails alter column State_ID int

alter table UserDetails add constraint FK_UserDetails_State Foreign key (State_ID) References StateDetails(State_ID)



create table ServiceMaster(
	Service_ID int primary key identity(1,1),
	Service_Name varchar(50) unique,
)

create table EquipmentMaster(
	Equipment_ID int primary key identity(1,1),
	Equipment_Name varchar(50) unique,
	Service_ID int Foreign Key References ServiceMaster(Service_ID)
)



create table ServiceProviderDetails(
	SP_ID int primary key identity(1,1),
	User_ID int Foreign Key References UserDetails(User_ID),
	SP_Age int not null,
	SP_ShopAddress varchar(200) not null,
	SP_Service varchar(50) not null,
	SP_Experience int not null,
	SP_AverageRating int,
	SP_MinimumPrice int not null,
	Service_ID int Foreign Key References ServiceMaster(Service_ID),
	Equipment_ID int Foreign Key References EquipmentMaster(Equipment_ID)
)

alter table ServiceProviderDetails add SP_Status varchar(20)---add

ALTER TABLE ServiceProviderDetails
ALTER COLUMN Equipment_ID INT NULL;


alter table ServiceProviderDetails alter column SP_AverageRating float----alter it----------------

create table BookingDetails(
	Booking_ID int primary key identity(1,1),
	Booking_Status varchar(50) not null,
	Booking_DateTime datetime DEFAULT Getdate() not null,
	User_ID int Foreign Key References UserDetails(User_ID),
	SP_ID int Foreign Key References ServiceProviderDetails(SP_ID),
	Booking_Rating int,
	Booking_Decline_Reason varchar(100) null
)


alter table BookingDetails add Equipment_ID int
alter table BookingDetails add constraint FK_BookingDetails_Equipment Foreign key (Equipment_ID) References EquipmentMaster(Equipment_ID)----- column added

alter table BookingDetails add Time_Slot varchar(10) not null----addd column

alter table BookingDetails alter Column Visiting_DateTime date not null----alter it
alter table BookingDetails alter Column Booking_Decline_Reason varchar(300)----alter it


ALTER TABLE BookingDetails 
DROP CONSTRAINT DF__BookingDe__Booki__778AC167;---drop it then alter down query

ALTER TABLE BookingDetails 
ADD CONSTRAINT DF_Booking_Date_New 
DEFAULT CAST(GETDATE() AS DATE) FOR Booking_DateTime;---alter it

alter table BookingDetails add Visiting_DateTime datetime not null----addd column

alter table BookingDetails add Booking_Code varchar(6) not null -----add column

select * from BookingDetails

------update datatype size
ALTER TABLE BookingDetails
ALTER COLUMN Time_Slot VARCHAR(50) NOT NULL;
go


--------------SP for Select Service and view acccording to equipment for sign up----------------

create or alter proc View_ServiceMaster
as
Begin
Select * from ServiceMaster
end
GO

-- insert service equipment ----
create or alter proc Insert_Service
@Service_Name varchar(50),
@img varchar(max)
as
begin
	insert into ServiceMaster(Service_Name,img)
	values(@Service_Name,@img)
end
go

--insert equipment ----

create or alter proc Insert_Equipment
@Service_ID int,
@Equipment_Name varchar(50)
as
begin
	insert into EquipmentMaster(Service_ID,Equipment_Name)
	values(@Service_ID,@Equipment_Name)
end
go

create or alter proc View_Equipment_ByID
@Service_ID int
as 
Begin
Select * from EquipmentMaster where Service_ID = @Service_ID
end



---User---

INSERT INTO UserDetails
(
    User_Name,
    User_EmailID,
    User_Address,
    User_ContactNo,
    User_Password,
    User_Role,
    City_ID,
    State_ID
)
VALUES
-- Gujarat (State_ID = 1)
('Dev Parmar', 'dev@gmail.com', 'CG Road', '9000000001', '12345', 'User', 2, 1),   -- Ahmedabad
('Rahul Shah', 'rahul@gmail.com', 'Varachha', '9000000002', '12345', 'User', 3, 1), -- Surat
('Amit Patel', 'amit@gmail.com', 'Kalavad Rd', '9000000003', '12345', 'User', 4, 1), -- Rajkot

-- Maharashtra (State_ID = 2)
('Neha Joshi', 'neha@gmail.com', 'Andheri', '9000000004', '12345', 'User', 101, 2), -- Mumbai
('Kunal Mehta', 'kunal@gmail.com', 'Baner', '9000000005', '12345', 'User', 102, 2), -- Pune

-- Rajasthan (State_ID = 3)
('Pooja Jain', 'pooja@gmail.com', 'MI Road', '9000000006', '12345', 'User', 171, 3), -- Jaipur
('Yash Sharma', 'yash@gmail.com', 'Clock Tower', '9000000007', '12345', 'User', 172, 3), -- Jodhpur

-- Madhya Pradesh (State_ID = 4)
('Harsh Verma', 'harsh@gmail.com', 'MP Nagar', '9000000008', '12345', 'User', 91, 4), -- Bhopal

-- Kerala (State_ID = 5)
('Anjali Nair', 'anjali@gmail.com', 'Marine Drive', '9000000009', '12345', 'User', 81, 5), -- Kochi

-- Andhra Pradesh (State_ID = 6)
('Ravi Kumar', 'ravi@gmail.com', 'Beach Road', '9000000010', '12345', 'User', 13, 6), -- Visakhapatnam

-- Uttar Pradesh (State_ID = 7)
('Suresh Singh', 'suresh@gmail.com', 'Alambagh', '9000000011', '12345', 'User', 191, 7), -- Lucknow
('Nitin Gupta', 'nitin@gmail.com', 'Sector 62', '9000000012', '12345', 'User', 198, 7), -- Noida

-- Tamil Nadu (State_ID = 9)
('Karthik R', 'karthik@gmail.com', 'T Nagar', '9000000013', '12345', 'User', 181, 9), -- Chennai

-- Punjab (State_ID = 10)
('Gurpreet Singh', 'gurpreet@gmail.com', 'Model Town', '9000000014', '12345', 'User', 161, 10), -- Ludhiana

-- Haryana (State_ID = 11)
('Manoj Yadav', 'manoj@gmail.com', 'DLF Phase 3', '9000000015', '12345', 'User', 51, 11); -- Gurugram




-----Service and Equipment--

-- =============================================
-- 1. INSERT SERVICE: PLUMBING
-- =============================================
INSERT INTO ServiceMaster (Service_Name) VALUES ('Plumbing');

-- Capture the newly created Service_ID
DECLARE @PlumbingID INT = SCOPE_IDENTITY(); 

INSERT INTO EquipmentMaster (Equipment_Name, Service_ID) VALUES 
('Pipe Wrench', @PlumbingID),
('Plunger', @PlumbingID),
('Teflon Tape', @PlumbingID),
('Drain Snake', @PlumbingID),
('PVC Pipe Cutter', @PlumbingID);

-- =============================================
-- 2. INSERT SERVICE: ELECTRICAL
-- =============================================
INSERT INTO ServiceMaster (Service_Name) VALUES ('Electrical');

DECLARE @ElectricalID INT = SCOPE_IDENTITY();

INSERT INTO EquipmentMaster (Equipment_Name, Service_ID) VALUES 
('Digital Multimeter', @ElectricalID),
('Wire Strippers', @ElectricalID),
('Voltage Tester', @ElectricalID),
('Insulated Screwdriver', @ElectricalID),
('Cable Ties', @ElectricalID);

-- =============================================
-- 3. INSERT SERVICE: AC REPAIR
-- =============================================
INSERT INTO ServiceMaster (Service_Name) VALUES ('AC Repair');

DECLARE @AcID INT = SCOPE_IDENTITY();

INSERT INTO EquipmentMaster (Equipment_Name, Service_ID) VALUES 
('Vacuum Pump', @AcID),
('Manifold Gauge', @AcID),
('Fin Comb', @AcID),
('Gas Leak Detector', @AcID),
('AC Cleaning Jet', @AcID);

-- =============================================
-- 4. INSERT SERVICE: CARPENTRY
-- =============================================
INSERT INTO ServiceMaster (Service_Name) VALUES ('Carpentry');

DECLARE @CarpentryID INT = SCOPE_IDENTITY();

INSERT INTO EquipmentMaster (Equipment_Name, Service_ID) VALUES 
('Claw Hammer', @CarpentryID),
('Power Drill', @CarpentryID),
('Wood Chisel', @CarpentryID),
('Hand Saw', @CarpentryID),
('Measuring Tape', @CarpentryID);

-- =============================================
-- 5. INSERT SERVICE: HOUSE CLEANING
-- =============================================
INSERT INTO ServiceMaster (Service_Name) VALUES ('House Cleaning');

DECLARE @CleaningID INT = SCOPE_IDENTITY();

INSERT INTO EquipmentMaster (Equipment_Name, Service_ID) VALUES 
('Industrial Vacuum', @CleaningID),
('Microfiber Mop', @CleaningID),
('Glass Squeegee', @CleaningID),
('Floor Scrubber', @CleaningID),
('Cleaning Bucket', @CleaningID);

-- =============================================
-- 6. INSERT SERVICE: PAINTING
-- =============================================
INSERT INTO ServiceMaster (Service_Name) VALUES ('Painting');

DECLARE @PaintingID INT = SCOPE_IDENTITY();

INSERT INTO EquipmentMaster (Equipment_Name, Service_ID) VALUES 
('Paint Roller', @PaintingID),
('Extension Pole', @PaintingID),
('Paint Tray', @PaintingID),
('Drop Cloth', @PaintingID),
('Masking Tape', @PaintingID);



---------------------- end -----
select * from ServiceProviderDetails
select * from UserDetails
select * from BookingDetails
select * from ServiceMaster
select * from EquipmentMaster
select * from StateDetails
select * from CityDetails


----------worker side sp to fetch worker details and user for booking table

select * from ServiceProviderDetails;

select * from UserDetails
delete from UserDetails where User_ID=4

select * from BookingDetails INNER JOIN ServiceProviderDetails on BookingDetails.SP_ID = ServiceProviderDetails.SP_ID 
INNER JOIN UserDetails on ServiceProviderDetails.User_ID = UserDetails.User_ID 


select * from BookingDetails


select * from ServiceProviderDetails INNER JOIN UserDetails on ServiceProviderDetails.User_ID = UserDetails.User_ID INNER JOIN CityDetails on UserDetails.City_ID = CityDetails.City_ID where ServiceProviderDetails.User_ID = 1
GO


--------------------login sp
CREATE OR ALTER PROC LoginSP
(
    @username NVARCHAR(100),
    @password NVARCHAR(30)
)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @user_role VARCHAR(50);
    DECLARE @user_ID INT;
    SELECT 
        @user_ID = User_ID, 
        @user_role = User_Role
    FROM UserDetails
    WHERE 
        (User_EmailID = @username OR User_ContactNo = @username)
        AND User_Password = @password;
    IF (@user_ID IS NOT NULL)
    BEGIN
        IF (@user_role = 'Worker')
        BEGIN
            SELECT 
                spd.User_ID, 
                ud.User_Role, 
                spd.SP_Status 
            FROM ServiceProviderDetails spd
            INNER JOIN UserDetails ud ON spd.User_ID = ud.User_ID 
            WHERE spd.User_ID = @user_ID;
        END
        ELSE
        BEGIN
            SELECT User_ID, User_Role
            FROM UserDetails 
            WHERE User_ID = @user_ID;
        END
    END
    ELSE
    BEGIN
        SELECT NULL AS User_ID, NULL AS User_Role WHERE 1=0;
    END
END
