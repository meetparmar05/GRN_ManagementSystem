<%@ Page Title="Add_GRN_Detailes" Language="C#" MasterPageFile="~/GRN.Master" AutoEventWireup="true" CodeBehind="CrudGRN.aspx.cs" Inherits="GRN_ManagementSystem.CrudGRN" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style>
        .text-success
        {
            font-size: 22px; /* Add font size */
            font-weight: bold;
            padding: 10px;
            border-radius: 0px 20px 20px 0px;
        }
    </style>
    <script>
        /*For disappearing alert message after*/
        window.onload = function () {
            var seconds = 5;
            setTimeout(function () {
                document.getElementById("<%=lblMsg.ClientID %>").style.display = "none";
            }, seconds * 1000);
        };
    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Danger-color Breadcrumb card start -->
    <div class="card borderless-card">
        <div class="card-block danger-breadcrumb">
            <div class="page-header-breadcrumb">
                <ul class="breadcrumb-title">
                    <li class="breadcrumb-item">
                        <a href="#!">
                            <i class="icofont icofont-home"></i>
                        </a>
                    </li>
                    <li class="breadcrumb-item"><a href="Dashboard.aspx">Dashboard</a>
                    </li>
                    <li class="breadcrumb-item"><a href="CrudGRN.aspx">Add GRN</a>
                    </li>
                </ul>
            </div>
        </div>
    </div>
    <!-- Danger-color Breadcrumb card end -->

    <div class="pcoded-inner-contect pt-0">

        <div class="align-align-self-end">
            <asp:Label ID="lblMsg" class="text-success" runat="server" Visible="false"></asp:Label>
        </div>

        <div class="main-body">
            <div class="page-wrapper">
                <div class="page-body">
                    <div class="row">
                        <div class="col-sm-12">
                            <div class="card">
                                <div class="card-header">
                                </div>
                                <div class="card-block">
                                    <div class="row">

                                        <div class="col-12">
                                            <h4 class="sub-title">[Add] GRN</h4>
                                            <div>


                                                <div class="row">
                                                    <!-- Left Column: GRN Data -->
                                                    <div class="col-md-6">


                                                        <!-- GRN Created Date (Read-Only) -->
                                                        <div class="form-group mb-0">
                                                            <label>GRN Created on Date:</label>
                                                            <span class="form-control-plaintext font-weight-bold text-primary">
                                                                <%= DateTime.Now.ToString("dd-MM-yyyy") %>
                                                            </span>
                                                        </div>

                                                         <!-- Created By (Read-Only) -->
                                                        <div class="form-group">
                                                            <label>Created By:</label>
                                                            <span class="form-control-plaintext font-weight-bold text-primary">
                                                                <%= Session["UserName"] != null ? Session["UserName"].ToString() : "Unknown" %>
                                                            </span>
                                                        </div>

                                                        <!-- Party Name Dropdown -->
                                                        <div class="form-group">
                                                            <label>Parties (Supplier or Vendor) Name <span class="text-danger">*</span></label>

                                                            <!-- Required Field Validator -->
                                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server"
                                                                ErrorMessage="Required" ForeColor="Red" Display="Dynamic"
                                                                SetFocusOnError="true" ControlToValidate="ddlPartyName" InitialValue="0">
                                                            </asp:RequiredFieldValidator>

                                                            <asp:DropDownList ID="ddlPartyName" runat="server" CssClass="form-control"
                                                                DataSourceID="SqlDataSource1" DataTextField="PartyName" DataValueField="PartyID"
                                                                AppendDataBoundItems="true">
                                                                <asp:ListItem Value="0">--- Select Party Name ---</asp:ListItem>
                                                            </asp:DropDownList>

                                                            <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                                                                ConnectionString="<%$ ConnectionStrings:cs %>"
                                                                SelectCommand="SELECT [PartyID], [PartyName] FROM [Parties]"></asp:SqlDataSource>

                                                        </div>

                                                        <!-- Reference Number -->
                                                        <div class="form-group mb-4">
                                                            <label class="mb-0">Reference Number <span class="text-danger">*</span></label>

                                                            <!-- Required Field Validator -->
                                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server"
                                                                ErrorMessage="Required" ForeColor="Red" Display="Dynamic"
                                                                SetFocusOnError="true" ControlToValidate="txtReferenceNumber">
                                                            </asp:RequiredFieldValidator>

                                                            <!-- Range Validator for 1 to 20 characters -->
                                                            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server"
                                                                ErrorMessage="Min-1 TO Max-20 [letters/numbers] only. No spaces or symbols." ForeColor="Red" Display="Dynamic"
                                                                SetFocusOnError="true" ControlToValidate="txtReferenceNumber"
                                                                ValidationExpression="^[a-zA-Z0-9]{1,20}$">
                                                            </asp:RegularExpressionValidator>

                                                            <asp:TextBox ID="txtReferenceNumber" runat="server" CssClass="form-control"
                                                                placeholder="(e.g.  INV15672, REG5427)"></asp:TextBox>

                                                        </div>

                                                        <!-- Reference Date -->
                                                        <div class="form-group">
                                                            <label class="mb-0">Reference Date <span class="text-danger">*</span></label>

                                                            <!-- Required Field Validator -->
                                                            <asp:RequiredFieldValidator
                                                                ID="rfvReferenceDate"
                                                                runat="server"
                                                                ControlToValidate="txtReferenceDate"
                                                                ErrorMessage="Required"
                                                                ForeColor="Red"
                                                                Display="Dynamic"
                                                                SetFocusOnError="true" /><br />

                                                            <asp:TextBox ID="txtReferenceDate" runat="server" TextMode="Date" />
                                                        </div>



                                                        <!-- Delivery Recevied Address -->
                                                        <div class="form-group mb-4">
                                                            <label class="mb-0">Delivery Recevied Address <span class="text-danger">*</span></label>

                                                            <!-- Required Field Validator -->
                                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
                                                                ErrorMessage="Required" ForeColor="Red" Display="Dynamic"
                                                                SetFocusOnError="true" ControlToValidate="txtAddress">
                                                            </asp:RequiredFieldValidator>

                                                            <!-- Range Validator for 3 to 200 characters -->
                                                            <asp:RegularExpressionValidator ID="RegularExpressionValidator30" runat="server"
                                                                ErrorMessage="only between 3 and 200 characters." ForeColor="Red" Display="Dynamic"
                                                                ControlToValidate="txtAddress"
                                                                ValidationExpression="^.{3,200}$"
                                                                SetFocusOnError="true">
                                                            </asp:RegularExpressionValidator>

                                                            <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control"
                                                                placeholder="(e.g. Warehouse 5, New Industrial Area)" TextMode="MultiLine" Rows="4"></asp:TextBox>
                                                        </div>


                                                        


                                                    </div>



                                                    <!-- Right Column: Image Uploads -->
                                                    <div class="col-md-6">

                                                        <!-- Delivery Recevied Date -->
                                                        <div class="form-group">
                                                            <label class="mb-0">Good Recived Date: <span class="text-danger">*</span></label>

                                                            <!-- Required Field Validator -->
                                                            <asp:RequiredFieldValidator
                                                                ID="RequiredFieldValidator4"
                                                                runat="server"
                                                                ControlToValidate="txtGRNDate"
                                                                ErrorMessage="Required."
                                                                ForeColor="Red"
                                                                Display="Dynamic"
                                                                SetFocusOnError="true" /><br />

                                                            <asp:TextBox ID="txtGRNDate" runat="server" TextMode="Date" />
                                                        </div>

                                                        <!-- Delivery Remarks -->
                                                        <div class="form-group mb-4">
                                                            <label class="mb-0">Delivery Remarks <span class="text-danger">*</span></label>

                                                            <!-- Required Field Validator -->
                                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
                                                                ErrorMessage="Required" ForeColor="Red" Display="Dynamic"
                                                                SetFocusOnError="true" ControlToValidate="txtRemarks">
                                                            </asp:RequiredFieldValidator>

                                                            <!-- Range Validator for 2 to 500 characters -->
                                                            <asp:RegularExpressionValidator ID="RegularExpressionValidator10" runat="server"
                                                                ErrorMessage="only between 2 and 500 characters." ForeColor="Red" Display="Dynamic"
                                                                ControlToValidate="txtRemarks"
                                                                ValidationExpression="^.{2,500}$"
                                                                SetFocusOnError="true">
                                                            </asp:RegularExpressionValidator>

                                                            <asp:TextBox ID="txtRemarks" runat="server" CssClass="form-control"
                                                                placeholder="(e.g. Received partial delivery or any Damages)" TextMode="MultiLine" Rows="4"></asp:TextBox>
                                                        </div>

                                                       

                                                    </div>
                                                </div>
                                            </div>
                                        </div>

                                        <!-- GRN Item List -->
                                        <div class="col-12 mt-3">
                                            <h4 class="sub-title">GRN Item List</h4>


                                            <div class="table-responsive">

                                                <asp:Repeater ID="rGRNItems" runat="server" OnItemCommand="rGRNItems_ItemCommand">
                                                    <HeaderTemplate>
                                                        <table class="table data-table-export table-hover nowrap table-bordered">
                                                            <thead>
                                                                <tr>
                                                                    <th class="datatable-nosort" style="width: 30%;">Item Name</th>
                                                                    <th class="datatable-nosort" style="width: 10%;">Quantity (Main-1 To Max-11 digits)</th>
                                                                    <th class="datatable-nosort" style="width: 10%;">Per Item Rate (Main-1 To Max-11)</th>
                                                                    <th class="datatable-nosort" style="width: 20%;">Amount</th>
                                                                    <th class="datatable-nosort" style="width: 10%;">Action</th>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
                                                    </HeaderTemplate>
                                                    <ItemTemplate>
                                                        <tr>
                                                            <td>
                                                                <!-- Required Field Validator -->
                                                                <asp:RequiredFieldValidator
                                                                    ID="rfvItemName"
                                                                    runat="server"
                                                                    ControlToValidate="txtItemName"
                                                                    ErrorMessage="Rquired."
                                                                    ForeColor="Red"
                                                                    Display="Dynamic"
                                                                    SetFocusOnError="true" /><br />

                                                                <asp:TextBox ID="txtItemName" runat="server" Text='<%# Eval("ItemName") %>' /><br />

                                                                <!-- Minimum and Maximum Length Validator -->
                                                                <asp:RegularExpressionValidator
                                                                    ID="revItemName"
                                                                    runat="server"
                                                                    ControlToValidate="txtItemName"
                                                                    ErrorMessage="Main-3 and Max-50 Charcters"
                                                                    ForeColor="Red"
                                                                    Display="Dynamic"
                                                                    ValidationExpression="^.{3,50}$" />
                                                            </td>
                                                            <td>
                                                                <!-- Required Field Validator -->
                                                                <asp:RequiredFieldValidator
                                                                    ID="rfvQuantity"
                                                                    runat="server"
                                                                    ControlToValidate="txtQuantity"
                                                                    ErrorMessage="Required."
                                                                    ForeColor="Red"
                                                                    Display="Dynamic"
                                                                    SetFocusOnError="true" /><br />

                                                                <asp:TextBox ID="txtquantity" runat="server" Text='<%# Eval("Quantity") %>' TextMode="Number"  AutoPostBack="true" OnTextChanged="CalculateAmount"/><br />

                                                                <!-- Regular Expression Validator for numbers with optional decimal -->
                                                                <asp:RegularExpressionValidator
                                                                    ID="revQuantity"
                                                                    runat="server"
                                                                    ControlToValidate="txtQuantity"
                                                                    ErrorMessage="only digits & 2 decimals"
                                                                    ForeColor="Red"
                                                                    Display="Dynamic"
                                                                    ValidationExpression="^\d{1,9}(\.\d{1,2})?$" />

                                                            </td>
                                                            <td>
                                                                <!-- Required Field Validator -->
                                                                <asp:RequiredFieldValidator
                                                                    ID="RequiredFieldValidator5"
                                                                    runat="server"
                                                                    ControlToValidate="txtRate"
                                                                    ErrorMessage="Required."
                                                                    ForeColor="Red"
                                                                    Display="Dynamic"
                                                                    SetFocusOnError="true" /><br />

                                                                <asp:TextBox ID="txtRate" runat="server" Text='<%# Eval("Rate") %>' TextMode="Number" AutoPostBack="true" OnTextChanged="CalculateAmount" /><br />

                                                                <!-- Regular Expression Validator for numbers with optional decimal -->
                                                                <asp:RegularExpressionValidator
                                                                    ID="RegularExpressionValidator2"
                                                                    runat="server"
                                                                    ControlToValidate="txtRate"
                                                                    ErrorMessage="only digits & 2 decimals"
                                                                    ForeColor="Red"
                                                                    Display="Dynamic"
                                                                    ValidationExpression="^\d{1,9}(\.\d{1,2})?$" />
                                                            </td>
                                                            <td>
                                                                <!-- Auto Amout Calculate -->
                                                                <asp:Label ID="lblAmount" runat="server" Text='<%# Eval("Amount") %>' />
                                                            </td>
                                                            <td>
                                                                <!-- Remove button for each Record -->
                                                                <asp:Button ID="btnRemove" runat="server" Text="Remove" CommandName="Remove" CommandArgument='<%# Container.ItemIndex %>' CausesValidation="false" />
                                                            </td>
                                                        </tr>
                                                    </ItemTemplate>
                                                    <FooterTemplate>
                                                        </tbody>
                                                               </table>


                                                    </FooterTemplate>
                                                </asp:Repeater>
                                                        <div class="row">
                                                            <div class="col-12">
                                                                <label class="font-weight-bold">Total Amount:</label>
                                                                <!-- Grand Total Amout Auto Calculate-->
                                                                <asp:Label ID="lblGrandtotalAmount" runat="server" Text="0" CssClass="form-control-plaintext" />
                                                            </div>
                                                        </div>

                                                <!-- Add New Item Record -->
                                                <asp:Button ID="btnAddRow" runat="server" Text="Add Item" CssClass="btn btn-primary m-1" OnClick="btnAddRow_Click" CausesValidation="false" />

                                                <!-- Save Full GRN -->
                                                <asp:Button ID="btnSave" runat="server" Text="Save GRN" CssClass="btn btn-primary m-1" OnClick="btnSave_Click" />

                                            </div>
                                        </div>
                                    </div>

                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    </div>

</asp:Content>
