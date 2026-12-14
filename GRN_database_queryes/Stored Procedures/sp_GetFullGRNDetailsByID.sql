CREATE PROCEDURE sp_GetFullGRNDetailsByID
    @GRNID INT
AS
BEGIN
    SET NOCOUNT ON;

    -- 1. Return GRN Header with Party & User Info
    SELECT 
        gm.GRNID,
        gm.GRNDate,
        p.PartyName,
        p.PartyAddress,
        gm.ReferenceNumber,
        gm.ReferenceDate,
        gm.Address,
        gm.Remarks,
        u.UserName,
        gm.CreatedDate,
        u.AuthRole
    FROM GRNMaster gm
    INNER JOIN Parties p ON gm.PartyID = p.PartyID
    INNER JOIN Users u ON gm.CreatedBy = u.UserID
    WHERE gm.GRNID = @GRNID;

    -- 2. Return GRN Items List
    SELECT 
        gi.GRNItemID,
        gi.ItemName,
        gi.Quantity,
        gi.Rate,
        gi.Amount
    FROM GRNItems gi
    WHERE gi.GRNID = @GRNID;
END;
