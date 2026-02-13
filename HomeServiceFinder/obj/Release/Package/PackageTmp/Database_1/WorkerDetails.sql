USE Home_Service_Finder
GO

--Display Worker Details--
CREATE OR ALTER PROCEDURE Display_Worker_Details
AS
BEGIN
    SELECT * FROM ServiceProviderDetails SPD 
    INNER JOIN UserDetails UD  
        ON SPD.User_ID = UD.User_ID 
    INNER JOIN CityDetails CD
        ON UD.City_ID = CD.City_ID
    INNER JOIN StateDetails SD
        ON UD.State_ID = SD.State_ID
    INNER JOIN ServiceMaster SM
        ON SPD.Service_ID = SM.Service_ID
END
select * from UserDetails
delete from UserDetails where User_ID = 33
GO

--Display Worker Details Pending--
CREATE OR ALTER PROCEDURE Display_Worker_Details_Pending
AS
BEGIN
    SELECT * FROM ServiceProviderDetails SPD 
    INNER JOIN UserDetails UD  
        ON SPD.User_ID = UD.User_ID 
    INNER JOIN CityDetails CD
        ON UD.City_ID = CD.City_ID
    INNER JOIN StateDetails SD
        ON UD.State_ID = SD.State_ID
    INNER JOIN ServiceMaster SM
        ON SPD.Service_ID = SM.Service_ID
    WHERE SPD.SP_Status = 'Pending'
END
GO

--Display Worker Details Approved--
CREATE OR ALTER PROCEDURE Display_Worker_Details_Approved
AS
BEGIN
    SELECT * FROM ServiceProviderDetails SPD 
    INNER JOIN UserDetails UD  
        ON SPD.User_ID = UD.User_ID 
    INNER JOIN CityDetails CD
        ON UD.City_ID = CD.City_ID
    INNER JOIN StateDetails SD
        ON UD.State_ID = SD.State_ID
    INNER JOIN ServiceMaster SM
        ON SPD.Service_ID = SM.Service_ID
    WHERE SPD.SP_Status = 'Approved'
END
GO

--Display Worker Details Decline--
CREATE OR ALTER PROCEDURE Display_Worker_Details_Decline
AS
BEGIN
    SELECT * FROM ServiceProviderDetails SPD 
    INNER JOIN UserDetails UD  
        ON SPD.User_ID = UD.User_ID 
    INNER JOIN CityDetails CD
        ON UD.City_ID = CD.City_ID
    INNER JOIN StateDetails SD
        ON UD.State_ID = SD.State_ID
    INNER JOIN ServiceMaster SM
        ON SPD.Service_ID = SM.Service_ID
    WHERE SPD.SP_Status = 'Rejected'
END
GO

--Display Worker Detail by Service--
CREATE OR ALTER PROCEDURE Display_Worker_Details_ByService
@Service_ID int
AS
BEGIN
    SELECT * FROM ServiceProviderDetails SPD 
    INNER JOIN UserDetails UD 
        ON SPD.User_ID = UD.User_ID  
    INNER JOIN CityDetails CD
        ON UD.City_ID = CD.City_ID
    INNER JOIN StateDetails SD
        ON UD.State_ID = SD.State_ID
    INNER JOIN ServiceMaster SM
        ON SM.Service_ID = SPD.Service_ID
    WHERE SPD.Service_ID = @Service_ID and SPD.SP_Status='Approved'
END
GO

--Display Worker Detail by Equipment--
CREATE OR ALTER PROCEDURE Display_Worker_Details_ByEquipment
@Equipment_ID int
AS
BEGIN
    SELECT * FROM ServiceProviderDetails SPD 
    INNER JOIN UserDetails UD 
        ON SPD.User_ID = UD.User_ID  
    INNER JOIN CityDetails CD
        ON UD.City_ID = CD.City_ID
    INNER JOIN StateDetails SD
        ON UD.State_ID = SD.State_ID
    INNER JOIN ServiceMaster SM
        ON SM.Service_ID = SPD.Service_ID
    INNER JOIN EquipmentMaster EM
        ON EM.Equipment_ID = SPD.Equipment_ID
    WHERE SPD.Equipment_ID=@Equipment_ID
END
GO

---exec Display_Worker_Details_ByEquipment 16
-- exec Display_Worker_Details_ByService 9
-- exec Display_Worker_Details_ByID 12
GO

--Display Specific Worker Details--
CREATE OR ALTER PROCEDURE Display_Worker_Details_ByID
@SP_ID int = 0,
@User_ID int = 0
AS
BEGIN
    if(@SP_ID = 0)
    begin
        Select @SP_ID=SP_ID from ServiceProviderDetails where User_ID = @User_ID 
    end

    SELECT * FROM ServiceProviderDetails SPD 
            INNER JOIN UserDetails UD 
                ON SPD.User_ID = UD.User_ID 
            INNER JOIN CityDetails CD
                ON UD.City_ID = CD.City_ID
            INNER JOIN StateDetails SD
                ON UD.State_ID = SD.State_ID
            INNER JOIN ServiceMaster SM
                ON SM.Service_ID = SPD.Service_ID
            INNER JOIN EquipmentMaster EM
                ON EM.Equipment_ID = SPD.Equipment_ID
            WHERE SPD.SP_ID= @SP_ID
END
exec Display_Worker_Details_ByID 11
select * from ServiceProviderDetails
GO

--Insert Worker Detail--
CREATE OR ALTER PROCEDURE Insert_Worker_Details
    @User_Name varchar(50),
    @User_EmailID varchar(100),
    @User_Address varchar(200),
    @User_ContactNo varchar(10),
    @User_Password varchar(50),
    @User_Role varchar(50),
    @City_ID int,
    @State_ID int,
    @Service_ID int,
    @Equipment_ID int =0 ,
    @SP_Age int,
    @SP_ShopAddress varchar(200),
    @SP_Experience int,
    @SP_MinimumPrice int,
    @SP_AverageRating int,
    @SP_Status varchar(20)
AS
BEGIN
    begin try 
    BEGIN TRANSACTION;
        DECLARE @User_ID INT;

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

    SET @User_ID = SCOPE_IDENTITY();
    if(@Equipment_ID = 0)
    begin
        set @Equipment_ID = 33
    end
    INSERT INTO ServiceProviderDetails(
        User_ID,
        SP_Age,
        SP_ShopAddress,
        SP_Experience,
        SP_MinimumPrice,
        SP_AverageRating,
        Service_ID,
        Equipment_ID,
        SP_Status
    )
    VALUES(
        @User_ID,
        @SP_Age,
        @SP_ShopAddress,
        @SP_Experience,
        @SP_MinimumPrice,
        @SP_AverageRating,
        @Service_ID,
        @Equipment_ID,
        @SP_Status
    )
    COMMIT TRANSACTION;
    end try
        BEGIN CATCH
        -- If an error occurred, roll back the transaction to undo any partial inserts.
            IF @@TRANCOUNT > 0
        BEGIN
            ROLLBACK TRANSACTION;
        END

        ---- Raise the error to the calling application
        --DECLARE @ErrorMessage NVARCHAR(4000) = ERROR_MESSAGE();
        --DECLARE @ErrorSeverity INT = ERROR_SEVERITY();
        --DECLARE @ErrorState INT = ERROR_STATE();

        --RAISERROR (@ErrorMessage, @ErrorSeverity, @ErrorState);
        ;THROW;
    END CATCH

END
GO

select * from ServiceProviderDetails
select * from UserDetails
--delete  from ServiceProviderDetails
--delete  from UserDetails where User_ID = 50
--delete  from ServiceProviderDetails where User_ID = 50

alter table ServiceProviderDetails drop column SP_Service 
--Update Worker Detail--
-- I have added the missing parameters (Service_ID, Equipment_ID, User details) to make this valid --
CREATE OR ALTER PROCEDURE Update_Worker_Details
    @User_ID int,
    @SP_Age int,
    @SP_ShopAddress varchar(200),
    @SP_Experience int,
    @SP_MinimumPrice int,
    @Service_ID int,          -- Added
    @Equipment_ID int,        -- Added
    @User_Name varchar(50),   -- Added
    @User_EmailID varchar(100), -- Added
    @User_Address varchar(200), -- Added
    @User_ContactNo varchar(10), -- Added -- Added
    @City_ID int,             -- Added
    @State_ID int             -- Added
AS
BEGIN
----- @SP_ID = User_ID and @User_ID = SP_ID
    DECLARE @SP_ID int;
    SELECT @SP_ID = SP_ID FROM ServiceProviderDetails
    WHERE User_ID = @User_ID

    -- Update Service Provider specific details
    UPDATE ServiceProviderDetails
    SET Service_ID = @Service_ID,
        Equipment_ID = @Equipment_ID,
        SP_Age = @SP_Age,
        SP_Experience = @SP_Experience,
        SP_MinimumPrice = @SP_MinimumPrice,
        SP_ShopAddress = @SP_ShopAddress
    WHERE SP_ID = @SP_ID

    -- Get the User_ID associated with this SP_ID
    

    -- Update the User table details
    UPDATE UserDetails
    SET User_Name = @User_Name,
        User_EmailID = @User_EmailID,
        User_ContactNo = @User_ContactNo,
        State_ID = @State_ID,
        City_ID = @City_ID,
        User_Address = @User_Address,
        Modified_DateTime = GETDATE()
    WHERE User_ID = @User_ID
END

exec Update_Worker_Details 19,20,'Shreeji krupa',10,147,3,7,'Anuj Mehta','anujmehta1107@gmail.com','nivedita nagar raiya road','7990366793',4,1

select * from ServiceProviderDetails
GO
--Delete Worker Detail--
CREATE OR ALTER PROCEDURE Delete_Worker_Details
    @SP_ID int
AS
BEGIN
    -- Optional: Delete from UserDetails as well if you want strict cleanup
    -- For now, deleting from ServiceProviderDetails as requested
    DELETE FROM ServiceProviderDetails
    WHERE SP_ID = @SP_ID;
END
GO

--Count total service providers--
CREATE OR ALTER PROCEDURE Count_ALL_ServiceProvider
AS
BEGIN
    SELECT count(*) FROM ServiceProviderDetails
END
Exec Count_ALL_ServiceProvider 
select * from ServiceProviderDetails
Select * from UserDetails
delete from UserDetails where User_ID = 9
GO

--Update Worker Status--
CREATE OR ALTER PROCEDURE Update_Worker_Status
    @SP_ID int,
    @SP_Status varchar(50)
AS
BEGIN
    DECLARE @User_ID int;

    SELECT @User_ID = User_ID FROM ServiceProviderDetails 
    WHERE SP_ID = @SP_ID

    UPDATE ServiceProviderDetails
    SET SP_Status = @SP_Status
    WHERE SP_ID = @SP_ID

    UPDATE UserDetails
    SET Modified_DateTime = GETDATE()
    WHERE User_ID = @User_ID
END
GO

-------------------------service master view top3
GO
create or alter proc View_ServiceMasterTop3
as
Begin
Select TOP 3 * from ServiceMaster
end
Go

-----------get provider email
create or alter proc Get_Provider_Email 
@SP_ID int
as 
begin
    Select UD.User_EmailID as EmailID from ServiceProviderDetails as SPD inner join UserDetails as UD on SPD.User_ID = UD.User_ID where SPD.SP_ID = @SP_ID
end







----------------------------------------------------------------------------------
---------user change password--
CREATE OR ALTER PROCEDURE User_Change_Password
    @User_ID INT,
    @Old_Password VARCHAR(50),
    @New_Password VARCHAR(50)
AS
BEGIN
    IF EXISTS (
        SELECT 1 FROM UserDetails
        WHERE User_ID = @User_ID
          AND User_Password = @Old_Password
    )
    BEGIN
        UPDATE UserDetails
        SET User_Password = @New_Password,
            Modified_DateTime = GETDATE()
        WHERE User_ID = @User_ID;

        SELECT 'SUCCESS';
    END
    ELSE
    BEGIN
        SELECT 'INVALID';
    END
END
GO

-----------user reset password--
CREATE OR ALTER PROCEDURE User_Reset_Password
    @User_ID INT,
    @New_Password VARCHAR(50)
AS
BEGIN
    -- Update the password without checking the old password
    -- (Security is handled by the OTP check in your application)
    UPDATE UserDetails
    SET User_Password = @New_Password,
        Modified_DateTime = GETDATE()
    WHERE User_ID = @User_ID;
END
GO
    CREATE OR ALTER PROCEDURE Display_Worker_Name
@SP_ID int
AS
BEGIN
    SELECT User_Name FROM UserDetails WHERE User_ID = (SELECT User_ID FROM ServiceProviderDetails WHERE SP_ID=@SP_ID)
END
GO
GO