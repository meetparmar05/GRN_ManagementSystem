CREATE PROCEDURE sp_GRNOperations
    @Action NVARCHAR(50),
    @GRNID INT = NULL,
    @PartyID INT = NULL,
    @ReferenceNumber NVARCHAR(50) = NULL,
    @ReferenceDate DATE = NULL,
    @Address NVARCHAR(200) = NULL,
    @GRNDate DATE = NULL,
    @Remarks NVARCHAR(500) = NULL,
    @CreatedBy INT = NULL,
    @ItemName NVARCHAR(100) = NULL,
    @Quantity DECIMAL(10,2) = NULL,
    @Rate DECIMAL(10,2) = NULL,
    @grn_id INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    IF @Action = 'INSERT_GRN_MASTER'
    BEGIN
        -- Insert GRN Master Data
        INSERT INTO GRNMaster (PartyID, GRNDate, ReferenceNumber, ReferenceDate, Address, Remarks, CreatedBy)
        VALUES (@PartyID, @GRNDate, @ReferenceNumber, @ReferenceDate, @Address, @Remarks, @CreatedBy);

        -- Return the generated GRNID
        SET @grn_id = SCOPE_IDENTITY();
    END

    ELSE IF @Action = 'UPDATE_GRN_MASTER'
    BEGIN
        -- Update GRN Master Data
        UPDATE GRNMaster
        SET PartyID = @PartyID,
            GRNDate = @GRNDate,
            ReferenceNumber = @ReferenceNumber,
            ReferenceDate = @ReferenceDate,
            Address = @Address,
            Remarks = @Remarks
        WHERE GRNID = @GRNID;
    END

    ELSE IF @Action = 'INSERT_GRN_ITEM'
    BEGIN
        -- Insert GRN Item Data
        INSERT INTO GRNItems (GRNID, ItemName, Quantity, Rate)
        VALUES (@GRNID, @ItemName, @Quantity, @Rate);
    END
END
GO
