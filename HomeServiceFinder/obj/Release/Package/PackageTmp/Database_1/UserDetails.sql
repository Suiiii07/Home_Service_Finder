USE Home_Service_Finder
GO

--Display User Detail--
CREATE OR ALTER PROCEDURE Display_User_Details
AS
BEGIN
    SELECT * FROM UserDetails UD
    INNER JOIN CityDetails CD ON UD.City_ID = CD.City_ID
    inner join StateDetails SD ON UD.State_ID = SD.State_ID
    WHERE User_Role = 'User'
END
GO
exec Display_User_Details 

select * from UserDetails
GO

-- delete from UserDetails where User_ID=1
GO

--Display User Name Only--
CREATE OR ALTER PROCEDURE Display_User_Name
AS
BEGIN
    SELECT User_ID, User_Name FROM UserDetails WHERE User_Role = 'User'
END
GO

--Display Specific User Details--
CREATE OR ALTER PROCEDURE Display_User_Details_ByID
    @User_ID int
AS
BEGIN
    SELECT 
        UD.User_ID,
        UD.User_Name,
        UD.User_EmailID,
        UD.User_Address,
        UD.User_ContactNo,
        UD.User_Password,
        CD.City_ID,
        CD.City_Name,
        SD.State_ID,
        SD.State_Name,
        UD.Created_DateTime
    FROM UserDetails UD
    INNER JOIN CityDetails CD ON UD.City_ID = CD.City_ID
    inner JOIN StateDetails SD ON UD.State_ID = SD.State_ID
    WHERE User_ID = @User_ID
END
GO
exec Display_User_Details_ByID 11
--Insert User Detail--
CREATE OR ALTER PROCEDURE Insert_User_Details
    @User_Name varchar(50),
    @User_EmailID varchar(100),
    @User_Address varchar(200),
    @User_ContactNo varchar(10),
    @User_Password varchar(50),
    @User_Role varchar(50),
    @City_Name varchar(50),
    @State_Name varchar(50)
AS
BEGIN
    DECLARE @City_ID int;
    SELECT @City_ID = City_ID FROM CityDetails WHERE City_Name = @City_Name

    DECLARE @State_ID int;
    SELECT @State_ID = State_ID FROM StateDetails WHERE State_Name = @State_Name

    INSERT INTO UserDetails(
        User_Name,
        User_EmailID,
        User_Address,
        User_ContactNo,
        User_Password,
        User_Role,
        City_ID,
        State_ID
    )
    VALUES(
        @User_Name,
        @User_EmailID,
        @User_Address,
        @User_ContactNo,
        @User_Password,
        @User_Role,
        @City_ID,
        @State_ID
    )
    SELECT SCOPE_IDENTITY() as User_ID
END
GO

-- Test Execution for Insert
exec Insert_User_Details 'Parmar Dev R.','dev46408@gmail.com','Kukma , Bhuj','9316667126','DPR@2111','Admin','Bhuj','Gujarat';
GO

--Update User Detail--
CREATE OR ALTER PROCEDURE Update_User_Details
    @User_ID int,
    @User_Name varchar(50),
    @User_EmailID varchar(100),
    @User_Address varchar(200),
    @User_ContactNo varchar(10), -- Changed from bigint to varchar to match Insert
    @City_Name varchar(50),
    @State_Name varchar(50)
AS
BEGIN
    DECLARE @City_ID int;
    DECLARE @State_ID int;

    SELECT @City_ID = City_ID FROM CityDetails WHERE City_Name = @City_Name 
    SELECT @State_ID = State_ID FROM StateDetails WHERE State_Name = @State_Name 

    UPDATE UserDetails
    SET User_Name = @User_Name,
        User_EmailID = @User_EmailID,
        User_Address = @User_Address,
        User_ContactNo = @User_ContactNo,
        City_ID = @City_ID,
        State_ID = @State_ID,
        Modified_DateTime = GETDATE()
    WHERE User_ID = @User_ID
END
select * from UserDetails as UD inner join CityDetails as C on UD.City_ID = C.City_ID
GO


-----------------------Display User details for admin side 

Go
CREATE OR ALTER PROCEDURE Display_User_Details_ByID_Admin
    @User_ID int
AS
BEGIN
    SELECT 
        UD.User_ID,
        UD.User_Name,
        UD.User_EmailID,
        UD.User_Address,
        UD.User_ContactNo,
        UD.User_Password,
        CD.City_ID,
        SD.State_ID,
        UD.Created_DateTime
    FROM UserDetails UD
    INNER JOIN CityDetails CD ON UD.City_ID = CD.City_ID
    inner JOIN StateDetails SD ON UD.State_ID = SD.State_ID
    WHERE User_ID = @User_ID
END
Go

--------------update USer admin side
GO
    CREATE OR ALTER PROCEDURE Update_User_Details_Admin
    @User_ID int,
    @User_Name varchar(50),
    @User_EmailID varchar(100),
    @User_Address varchar(200),
    @User_ContactNo varchar(10), -- Changed from bigint to varchar to match Insert
 -- Changed from bigint to varchar to match Insert
    @City_ID varchar(50),
    @State_ID varchar(50)
AS
BEGIN
    UPDATE UserDetails
    SET User_Name = @User_Name,
        User_EmailID = @User_EmailID,
        User_Address = @User_Address,
        User_ContactNo = @User_ContactNo,
        City_ID = @City_ID,
        State_ID = @State_ID,
        Modified_DateTime = GETDATE()
    WHERE User_ID = @User_ID
END
GO
select * from UserDetails
update UserDetails set City_ID = 1 , State_ID =1 where User_ID = 6
------count user 
create or alter proc Count_User
as
begin 
    select count(*) from UserDetails where User_Role = 'User'
end
------delete user 
create or alter proc Delete_User_Details
@User_ID int
as 
begin 
    delete from BookingDetails where User_ID = @User_ID
    Delete from UserDetails where User_ID = @User_ID
end


select * from UserDetails


delete from UserDetails where User_ID = 35

delete from BookingDetails where User_ID = 35

-----check email exixt---
CREATE PROCEDURE dbo.CheckEmailExist
    @Email NVARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (SELECT 1 FROM UserDetails WHERE User_EmailID = @Email)
        SELECT 1 AS EmailExists;
    ELSE
        SELECT 0 AS EmailExists;
END;

-----user password update by email---
CREATE PROCEDURE User_Reset_Password_ByEmail
@Email NVARCHAR(100),
@NewPassword NVARCHAR(100)
AS
UPDATE UserDetails
SET User_Password = @NewPassword
WHERE User_EmailID = @Email


select * from ServiceProviderDetails