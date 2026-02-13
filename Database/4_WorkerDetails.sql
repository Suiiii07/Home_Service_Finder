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

--delete  from ServiceProviderDetails
--delete  from UserDetails where User_ID = 50
--delete  from ServiceProviderDetails where User_ID = 50


--Update Worker Detail--
-- I have added the missing parameters (Service_ID, Equipment_ID, User details) to make this valid --
CREATE OR ALTER PROCEDURE Update_Worker_Details
    @SP_ID int,
    @SP_Age int,
    @SP_ShopAddress varchar(200),
    @SP_Experience int,
    @SP_MinimumPrice int,
    @Service_ID int,
    @Equipment_ID int,
    @User_Name varchar(50),
    @User_EmailID varchar(100),
    @User_Address varchar(200),
    @User_ContactNo varchar(10),
    @City_ID int,
    @State_ID int
AS
BEGIN
    DECLARE @User_ID int;

    SELECT @User_ID = User_ID
    FROM ServiceProviderDetails
    WHERE SP_ID = @SP_ID;

    UPDATE ServiceProviderDetails
    SET Service_ID = @Service_ID,
        Equipment_ID = @Equipment_ID,
        SP_Age = @SP_Age,
        SP_Experience = @SP_Experience,
        SP_MinimumPrice = @SP_MinimumPrice,
        SP_ShopAddress = @SP_ShopAddress
    WHERE SP_ID = @SP_ID;

    UPDATE UserDetails
    SET User_Name = @User_Name,
        User_EmailID = @User_EmailID,
        User_ContactNo = @User_ContactNo,
        State_ID = @State_ID,
        City_ID = @City_ID,
        User_Address = @User_Address,
        Modified_DateTime = GETDATE()
    WHERE User_ID = @User_ID;
END
GO

--Update Worker Password--
create or alter proc Update_Worker_Password
@SP_ID int,
@User_Password varchar(50)
as
begin
    declare @User_ID int
    select @User_ID=USER_ID from ServiceProviderDetails
    where @SP_ID=@SP_ID

    update UserDetails
    set User_Password=@User_Password
    where User_ID=@User_ID
end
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

-------service master view top3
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
GO



----Service Provider Data -----
EXEC Insert_Worker_Details
'Deepak Singh','deepak@plumb.com','Alambagh','9001110007','12345','Worker',
191,7,    -- Lucknow, UP
1,3,
45,'Near Bus Stand',20,280,4,'Approved';

EXEC Insert_Worker_Details
'Vikas Yadav','vikas@electro.com','Gurugram','9001110008','12345','Worker',
51,11,    -- Gurugram, Haryana
2,8,
29,'Sector 44',6,420,3,'Rejected';

EXEC Insert_Worker_Details
'Anil Sharma','anil@ac.com','Jaipur','9001110009','12345','Worker',
171,3,    -- Jaipur, Rajasthan
3,10,
36,'Tonk Road',11,480,4,'Approved';

EXEC Insert_Worker_Details
'Prakash Das','prakash@electro.com','Guwahati','9001110010','12345','Worker',
23,12,    -- Guwahati, Assam
2,9,
41,'Zoo Road',16,390,5,'Approved';
