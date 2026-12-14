CREATE PROCEDURE sp_Users
	@Action NVARCHAR(20),
	@UserId INT = NULL,
	@UserName NVARCHAR(50) = NULL,
	@AuthPassword NVARCHAR(200) = NULL,
	@AuthRole NVARCHAR(50) = NULL

AS
BEGIN
	SET NOCOUNT ON;

	--SELECT
	IF @Action = 'SELECT'
		BEGIN
			SELECT * FROM Users;
		END

	--GETBYID
	IF @Action = 'GETBYID'
		BEGIN
			SELECT UserID, UserName, AuthPassword, AuthRole
			FROM USERS
			WHERE @UserId = UserID;
		END

	--INSERT
	IF @Action = 'INSERT'
		BEGIN
			INSERT INTO Users (UserName, AuthPassword, AuthRole)
			VALUES (@UserName, @AuthPassword, @AuthRole)
		END

	--UPDATE
	IF @Action = 'UPDATE'
		BEGIN
			UPDATE Users
			SET UserName = @UserName, AuthPassword  = @AuthPassword, AuthRole = @AuthRole 
			WHERE UserID = @UserId
		END
END