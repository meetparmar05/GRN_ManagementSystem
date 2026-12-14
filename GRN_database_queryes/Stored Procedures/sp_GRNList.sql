CREATE PROCEDURE sp_GRNList
	@Action NVARCHAR(20) = NULL
AS
BEGIN
	IF @Action = 'SELECT'
		BEGIN
			SELECT 
				GM.GRNID,
    			GM.GRNDate,
    			GM.PartyID,
    			P.PartyName,
    			GM.ReferenceNumber,
    			GM.ReferenceDate,
    			GM.Address,
    			GM.Remarks,
    			U.UserName,
    			GM.CreatedDate
			FROM 
    			GRNMaster GM
				INNER JOIN 
    			Parties P ON GM.PartyID = P.PartyID
				INNER JOIN
				Users U ON GM.CreatedBy = U.UserID;
		END
END