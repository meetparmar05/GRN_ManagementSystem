<%@ Page Title="GRN_Users" Language="C#" MasterPageFile="~/GRN.Master" AutoEventWireup="true" CodeBehind="Users.aspx.cs" Inherits="GRN_ManagementSystem.Users" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <script>
        /*For disappearing alert message*/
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
                    <li class="breadcrumb-item"><a href="Users.aspx">Users</a>
                    </li>
                </ul>
            </div>
        </div>
    </div>
    <!-- Danger-color Breadcrumb card end -->

    <div class="pcoded-inner-contect pt-0">

        <div class="align-align-self-end">
            <asp:Label ID="lblMsg" runat="server" Visible="false"></asp:Label>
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

                                        <!-- Crud Users -->
                                        <div class="col-sm-6 col-md-4 col-lg-4">
                                            <h4 class="sub-title">ADD/EDIT Users</h4>
                                            <div>
                                                <div class="form-group">
                                                    <label class="mb-0">UserName <span class="text-danger">*</span></label>

                                                    <!-- Required Field Validator -->
                                                    <asp:RequiredFieldValidator
                                                        ID="RequiredFieldValidator1"
                                                        runat="server"
                                                        ControlToValidate="txtName"
                                                        ErrorMessage="Required."
                                                        ForeColor="Red"
                                                        Display="Dynamic"
                                                        SetFocusOnError="true" />

                                                    <!-- Range Validator for 1 to 100 characters -->
                                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server"
                                                        ErrorMessage="only between 1 and 50 characters." ForeColor="Red" Display="Dynamic"
                                                        ControlToValidate="txtName"
                                                        ValidationExpression="^.{1,100}$"
                                                        SetFocusOnError="true">
                                                    </asp:RegularExpressionValidator>

                                                    <asp:TextBox ID="txtName" runat="server" CssClass="form-control"
                                                        placeholder="UserName"></asp:TextBox>
                                                    <asp:HiddenField ID="hdnId" runat="server" Value="0" />

                                                </div>
                                                <div class="form-group">
                                                    <label class="mb-0">User Password <span class="text-danger">*</span></label>

                                                    <!-- Required Field Validator -->
                                                    <asp:RequiredFieldValidator
                                                        ID="RequiredFieldValidator2"
                                                        runat="server"
                                                        ControlToValidate="txtPassword"
                                                        ErrorMessage="Required."
                                                        ForeColor="Red"
                                                        Display="Dynamic"
                                                        SetFocusOnError="true" />

                                                    <!-- Range Validator for 1 to 100 characters -->
                                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server"
                                                        ErrorMessage="only between 1 and 100 characters." ForeColor="Red" Display="Dynamic"
                                                        ControlToValidate="txtPassword"
                                                        ValidationExpression="^.{1,100}$"
                                                        SetFocusOnError="true">
                                                    </asp:RegularExpressionValidator>

                                                    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control"
                                                        placeholder="Password" TextMode="Password"></asp:TextBox>

                                                </div>

                                                <!-- Users Role Dropdown -->
                                                <div class="form-group">
                                                    <label class="mb-0">User Role <span class="text-danger">*</span></label>

                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server"
                                                        ErrorMessage="Required" ForeColor="Red" Display="Dynamic"
                                                        SetFocusOnError="true" ControlToValidate="ddlUserRole" InitialValue="0"> </asp:RequiredFieldValidator>

                                                    <%--<asp:DropDownList ID="ddlUserRole" runat="server" CssClass="form-control"
                                                        DataSourceID="SqlDataSource1"
                                                        DataTextField="AuthRole"
                                                        DataValueField="AuthRole"
                                                        AppendDataBoundItems="true">
                                                        <asp:ListItem Value="0">--- Select Role ---</asp:ListItem>
                                                    </asp:DropDownList>

                                                    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                                                        ConnectionString="<%$ ConnectionStrings:cs %>"
                                                        SelectCommand="SELECT DISTINCT AuthRole FROM Users"></asp:SqlDataSource>--%>

                                                    <!-- Static Dropdown -->
                                                    <asp:DropDownList
                                                        ID="ddlUserRole"
                                                        runat="server"
                                                        CssClass="form-control"
                                                        AppendDataBoundItems="true">
                                                        <asp:ListItem Value="0">--- Select Role ---</asp:ListItem>
                                                        <asp:ListItem Value="Admin">Admin</asp:ListItem>
                                                        <asp:ListItem Value="Employee">Employee</asp:ListItem>
                                                    </asp:DropDownList>

                                                </div>


                                                <div class="pb-5">
                                                    <asp:Button ID="btnAddOrUpdate" runat="server" Text="Add" CssClass="btn btn-primary"
                                                        OnClick="btnAddOrUpdate_Click" />
                                                    &nbsp;
                                                    <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-primary"
                                                        CausesValidation="false" OnClick="btnClear_Click" />
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Users List-->
                                        <div class="col-sm-6 col-md-8 col-lg-8 mobile-inputs">
                                            <h4 class="sub-title">Users Lists</h4>
                                            <div class="card-block table-border-style">
                                                <div class="table-responsive">

                                                    <asp:Repeater ID="rUsers" runat="server" OnItemCommand="rUsers_ItemCommand">
                                                        <HeaderTemplate>
                                                            <table class="table data-table-export table-hover nowrap">
                                                                <thead>
                                                                    <tr>
                                                                        <th class="table-plus">UserID</th>
                                                                        <th>Name</th>
                                                                        <th>Role</th>
                                                                        <th>CreatedDate</th>
                                                                        <th class="datatable-nosort">Action</th>
                                                                    </tr>
                                                                </thead>
                                                                <tbody>
                                                        </HeaderTemplate>
                                                        <ItemTemplate>
                                                            <tr>
                                                                <td class="table-plus"><%# Eval("UserID") %> </td>
                                                                <td><%# Eval("UserName") %> </td>
                                                                <td><%# Eval("AuthRole") %> </td>
                                                                <td><%# Eval("CreatedDate") %> </td>
                                                                <td>
                                                                    <asp:LinkButton ID="lnkEdit" Text="Edit" runat="server" CssClass="badge badge-primary"
                                                                        CommandArgument='<%# Eval("UserID") %>' CommandName="edit" CausesValidation="false">
                                                                        <i class="ti-pencil"></i>
                                                                    </asp:LinkButton>
                                                                </td>
                                                            </tr>
                                                        </ItemTemplate>
                                                        <FooterTemplate>
                                                            </tbody>
                                                               </table>
                                                        </FooterTemplate>
                                                    </asp:Repeater>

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
