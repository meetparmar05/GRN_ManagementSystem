CREATE PROCEDURE sp_Parties
	@Action NVARCHAR(20),
	@PartyId INT = NULL,
	@PartyName NVARCHAR(50) = NULL,
	@PartyAddress NVARCHAR(200) = NULL

AS
BEGIN
	SET NOCOUNT ON;

	--SELECT
	IF @Action = 'SELECT'
		BEGIN
			SELECT * FROM Parties;
		END

	--GETBYID
	IF @Action = 'GETBYID'
		BEGIN
			SELECT PartyID, PartyName, PartyAddress
			FROM Parties
			WHERE PartyID = @PartyId;
		END

	--INSERT
	IF @Action = 'INSERT'
		BEGIN
			INSERT INTO Parties(PartyName, PartyAddress)
			VALUES (@PartyName, @PartyAddress)
		END

	--UPDATE
	IF @Action = 'UPDATE'
		BEGIN
			UPDATE Parties
			SET PartyName = @PartyName, PartyAddress = @PartyAddress
			WHERE PartyID = @PartyId
		END
END