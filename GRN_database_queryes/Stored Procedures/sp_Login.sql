CREATE PROCEDURE sp_Login
	@Action NVARCHAR(20),
	@UserName NVARCHAR(50) = NULL,
	@AuthPassword NVARCHAR(50) = NULL,
	@AuthRole NVARCHAR(50) = NULL

AS
BEGIN
	SET NOCOUNT ON;

	--SELECT
	IF @Action = 'SELECT'
		BEGIN
			SELECT * FROM Users 
			WHERE UserName = @UserName 
			AND AuthPassword = @AuthPassword 
			AND AuthRole = @AuthRole ;
		END
END