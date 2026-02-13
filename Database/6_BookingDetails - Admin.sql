use Home_Service_Finder
go
--dev 28-12-25--Admin
-----------------Total booking 
create or alter proc TotalAll_Booking
as 
begin
	Select Count(*) as Total from BookingDetails ;
end
go

-----------------Today booking 
create or alter proc Today_Booking
as 
begin
	Select Count(*) as Total from BookingDetails
	WHERE Booking_DateTime >= CAST(GETDATE() AS DATE)
  AND Booking_DateTime < DATEADD(DAY, 1, CAST(GETDATE() AS DATE));
end
go
-----------------Pending booking 
create or alter proc Pending_Booking
as 
begin
	Select Count(*) as Total from BookingDetails where Booking_Status='Pending';
end
go

--Display All Booking--
create or alter proc Display_All_Booking
as
begin
	select BD.Booking_Status,
			BD.Booking_DateTime,
			BD.Booking_Rating,
			BD.Booking_Decline_Reason,
			BD.Booking_ID,
			UD.User_Name as User_Name, 
			SUD.User_Name as Worker_Name,
			SM.Service_Name
	from BookingDetails BD
	join UserDetails UD 
	on BD.User_ID=UD.User_ID
	join ServiceProviderDetails SPD
	on BD.SP_ID=SPD.SP_ID
	join ServiceMaster SM
	on SPD.Service_ID=SM.Service_ID
	join UserDetails SUD
	on SPD.User_ID=SUD.User_ID
end
go


select * from BookingDetails
go

--Display All Booking Details ByID
create or alter proc Display_All_Booking_ByID
@Booking_ID int
as
begin
	select BD.Booking_Status as Booking_Status,
			BD.Booking_DateTime as Booking_DateTime,
			BD.Visiting_DateTime as Visiting_Date,
			BD.Booking_Rating as Booking_Rating,
			BD.Booking_Decline_Reason as Booking_decline_Reason,
			BD.Booking_ID as Booking_ID,
			BD.Booking_Code as Booking_Code,

			UD.User_Name as User_Name,
			UD.User_EmailID as User_EmailID,
			UD.User_Address as User_Address,
			UD.User_ContactNo as User_ContactNo,
			SD.State_Name as User_State_Name,
			CD.City_Name as User_City_Name,

			SUD.User_Name as Worker_Name,
			SUD.User_EmailID as Worker_EmailID,
			SUD.User_Address as Worker_Address,
			SUD.User_ContactNo as Worker_ContactNo,
			SWD.State_Name as Worker_State_Name,
			CWD.City_Name as Worker_City_Name,

			SPD.SP_Age,
			SPD.SP_ShopAddress,
			SPD.SP_Experience,
			SPD.SP_AverageRating,
			SPD.SP_MinimumPrice,
			SPD.SP_Status,
			SM.Service_Name
	from BookingDetails BD
	
	join UserDetails UD 
	on BD.User_ID=UD.User_ID
	join StateDetails SD
	on SD.State_ID=UD.State_ID
	join CityDetails CD
	on CD.City_ID=UD.City_ID
	
	join ServiceProviderDetails SPD
	on BD.SP_ID=SPD.SP_ID
	join UserDetails SUD
	on SPD.User_ID=SUD.User_ID
	join StateDetails SWD
	on SUD.State_ID=SWD.State_ID
	join CityDetails CWD
	on SUD.City_ID=CWD.City_ID
	join ServiceMaster SM
	on SPD.Service_ID=SM.Service_ID

	where Booking_ID=@Booking_ID
end
go


--Display Pending Booking--
create or alter proc Display_Pending_Booking
as
begin
	select BD.Booking_Status,
			BD.Booking_DateTime,
			BD.Booking_Rating,
			BD.Booking_Decline_Reason,
			BD.Booking_ID,
			UD.User_Name as User_Name, 
			SUD.User_Name as Worker_Name,
			SM.Service_Name
	from BookingDetails BD
	join UserDetails UD 
	on BD.User_ID=UD.User_ID
	join ServiceProviderDetails SPD
	on BD.SP_ID=SPD.SP_ID
	join ServiceMaster SM
	on SPD.Service_ID=SM.Service_ID
	join UserDetails SUD
	on SPD.User_ID=SUD.User_ID
	where Booking_Status='Pending';
end
go 

create or alter proc Display_Accepted_Booking
as
begin
	select BD.Booking_Status,
			BD.Booking_DateTime,
			BD.Booking_Rating,
			BD.Booking_Decline_Reason,
			BD.Booking_ID,
			UD.User_Name as User_Name, 
			SUD.User_Name as Worker_Name,
			SM.Service_Name
	from BookingDetails BD
	join UserDetails UD 
	on BD.User_ID=UD.User_ID
	join ServiceProviderDetails SPD
	on BD.SP_ID=SPD.SP_ID
	join ServiceMaster SM
	on SPD.Service_ID=SM.Service_ID
	join UserDetails SUD
	on SPD.User_ID=SUD.User_ID
	where Booking_Status='Accepted';
end

go

--Display Completed Booking--
create or alter proc Display_Completed_Booking
as
begin
	select BD.Booking_Status,
			BD.Booking_DateTime,
			BD.Booking_Rating,
			BD.Booking_Decline_Reason,
			BD.Booking_ID,
			UD.User_Name as User_Name, 
			SUD.User_Name as Worker_Name,
			SM.Service_Name
	from BookingDetails BD
	join UserDetails UD 
	on BD.User_ID=UD.User_ID
	join ServiceProviderDetails SPD
	on BD.SP_ID=SPD.SP_ID
	join ServiceMaster SM
	on SPD.Service_ID=SM.Service_ID
	join UserDetails SUD
	on SPD.User_ID=SUD.User_ID
	where Booking_Status='Completed';
end
go

--Display User Cancel Booking--
create or alter proc Display_User_Cancel_Booking
as
begin
	select BD.Booking_Status,
			BD.Booking_DateTime,
			BD.Booking_Rating,
			BD.Booking_Decline_Reason,
			BD.Booking_ID,
			UD.User_Name as User_Name, 
			SUD.User_Name as Worker_Name,
			SM.Service_Name
	from BookingDetails BD
	join UserDetails UD 
	on BD.User_ID=UD.User_ID
	join ServiceProviderDetails SPD
	on BD.SP_ID=SPD.SP_ID
	join ServiceMaster SM
	on SPD.Service_ID=SM.Service_ID
	join UserDetails SUD
	on SPD.User_ID=SUD.User_ID
	where Booking_Status='Cancelled';
end
go

--Display Worker Decline Booking--
create or alter proc Display_Worker_Decline_Booking
as
begin
	select BD.Booking_Status,
			BD.Booking_DateTime,
			BD.Booking_Rating,
			BD.Booking_Decline_Reason,
			BD.Booking_ID,
			UD.User_Name as User_Name, 
			SUD.User_Name as Worker_Name,
			SM.Service_Name
	from BookingDetails BD
	join UserDetails UD 
	on BD.User_ID=UD.User_ID
	join ServiceProviderDetails SPD
	on BD.SP_ID=SPD.SP_ID
	join ServiceMaster SM
	on SPD.Service_ID=SM.Service_ID
	join UserDetails SUD
	on SPD.User_ID=SUD.User_ID
	where Booking_Status='Declined';
end
go

--Display All Service--
create or alter proc Count_Service
as
begin
	select count(*) from ServiceMaster
end
go

--Display All Service Provider--
create or alter proc Bind_Name_ServiceProvider
@Service_ID int
as
begin
	select * from ServiceProviderDetails SPD
	join UserDetails UD
	on SPD.User_ID=UD.User_ID
	where @Service_ID=SPD.Equipment_ID and SP_Status='Approved'
end
go

select * from BookingDetails
go

--Update Booking Status--
CREATE OR ALTER PROCEDURE Update_Booking_Status
    @Booking_ID int,
	@Booking_Decline_Reason varchar(100)=null,
    @Booking_Status varchar(50)
AS
BEGIN
	if(@Booking_Status = 'Declined' or @Booking_Status = 'Cancelled')
	begin
		UPDATE BookingDetails
		SET 
			Booking_Status = @Booking_Status,
			Booking_Decline_Reason=@Booking_Decline_Reason
		WHERE Booking_ID = @Booking_ID
	end
	else
	begin
		UPDATE BookingDetails
		SET Booking_Status = @Booking_Status
		WHERE Booking_ID = @Booking_ID
	end
END
GO

CREATE OR ALTER PROC Chart_Booking_By_Service
AS
BEGIN
    SELECT 
        SM.Service_Name,
        COUNT(BD.Booking_ID) AS TotalBookings
    FROM BookingDetails BD
    JOIN ServiceProviderDetails SPD
        ON BD.SP_ID = SPD.SP_ID
    JOIN ServiceMaster SM
        ON SPD.Service_ID = SM.Service_ID
    GROUP BY SM.Service_Name
    ORDER BY SM.Service_Name
END
GO

CREATE OR ALTER PROC Chart_Monthly_Booking
AS
BEGIN
    SELECT 
        DATENAME(MONTH, Booking_DateTime) AS MonthName,
        MONTH(Booking_DateTime) AS MonthNo,
        COUNT(Booking_ID) AS TotalBookings
    FROM BookingDetails
    GROUP BY 
        DATENAME(MONTH, Booking_DateTime),
        MONTH(Booking_DateTime)
    ORDER BY MonthNo
END
GO

----- Booking Data ---

EXEC Insert_Booking_Details
'Pending', 1, 1, 0, 1, '9:00 AM - 11:00 AM', '2026-02-05 09:00', 'BK001';

EXEC Insert_Booking_Details
'Pending', 2, 2, 0, 6, '12:00 PM - 2:00 PM', '2026-02-06 12:00', 'BK002';

EXEC Insert_Booking_Details
'Accepted', 3, 3, 0, 11, '10:00 AM - 12:00 PM', '2026-02-07 10:00', 'BK003';

EXEC Insert_Booking_Details
'Accepted', 4, 4, 0, 7, '3:00 PM - 5:00 PM', '2026-02-07 15:00', 'BK004';

EXEC Insert_Booking_Details
'Accepted', 5, 5, 0, 12, '11:00 AM - 1:00 PM', '2026-02-08 11:00', 'BK005';

EXEC Insert_Booking_Details
'Completed', 6, 6, 5, 10, '9:00 AM - 11:00 AM', '2026-01-25 09:00', 'BK006';

EXEC Insert_Booking_Details
'Completed', 7, 7, 4, 3, '2:00 PM - 4:00 PM', '2026-01-26 14:00', 'BK007';

EXEC Insert_Booking_Details
'Declined', 8, 8, 0, 8, '1:00 PM - 3:00 PM', '2026-02-04 13:00', 'BK008';

EXEC Insert_Booking_Details
'Declined', 9, 9, 0, 9, '4:00 PM - 6:00 PM', '2026-02-03 16:00', 'BK009';

EXEC Insert_Booking_Details
'Cancelled', 10, 10, 0, 5, '10:00 AM - 12:00 PM', '2026-02-02 10:00', 'BK010';
