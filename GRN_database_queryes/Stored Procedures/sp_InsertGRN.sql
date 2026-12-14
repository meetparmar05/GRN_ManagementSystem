CREATE PROCEDURE sp_InsertGRN
	-- GRN Master
	@Action NVARCHAR(20) = NULL,
	@party_id INT = NULL,
	@ref_no INT = NULL,
	@ref_date Date = NULL,
	@delivery_address NVARCHAR(200) = NULL,
	@grn_date Date = NULL,
	@remarks NVARCHAR(500) = NULL,
	@Createdby INT = NULL,

	-- GRN Items
	@grn_id INT = NULL,
	@item_name NVARCHAR(100) = NULL,
	@quantity DECIMAL = NULL,
	@rate DECIMAL = NULL
AS
BEGIN
	SET NOCOUNT ON;
	
	-- Inserted GRN Master Detailes
	IF @Action = 'INSERT_GRN_HEADER'
		BEGIN
			INSERT INTO GRNMaster (PartyID, GRNDate, ReferenceNumber, ReferenceDate, Address, Remarks, CreatedBy)
			VALUES (@party_id, @grn_date, @ref_no, @ref_date, @delivery_address, @remarks, @Createdby)

			-- Return the newly inserted GRN ID
			SELECT SCOPE_IDENTITY();
		END
	
	-- Inserted GRN Items
	IF @Action = 'INSERT_GRN_ITEMS'
		BEGIN
			INSERT INTO GRNItems (GRNID, ItemName, Quantity, Rate)
			VALUES (@grn_id, @item_name, @quantity, @rate)
		END
END