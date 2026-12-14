<%@ Page Title="GRN_Parties" Language="C#" MasterPageFile="~/GRN.Master" AutoEventWireup="true" CodeBehind="Parties.aspx.cs" Inherits="GRN_ManagementSystem.Parties" %>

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
                    <li class="breadcrumb-item"><a href="Parties.aspx">Parties</a>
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

                                        <!-- Crud Parties -->
                                        <div class="col-sm-6 col-md-4 col-lg-4">
                                            <h4 class="sub-title">ADD/EDIT Parties</h4>
                                            <div>
                                                <div class="form-group">
                                                    <label class="mb-0">Parties Name <span class="text-danger">*</span></label>
                                                    
                                                        <!-- Required Field Validator -->
                                                        <asp:RequiredFieldValidator
                                                            ID="RequiredFieldValidator1"
                                                            runat="server"
                                                            ControlToValidate="txtPartiesName"
                                                            ErrorMessage="Required."
                                                            ForeColor="Red"
                                                            Display="Dynamic"
                                                            SetFocusOnError="true" />

                                                        <!-- Range Validator for 1 to 100 characters -->
                                                        <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server"
                                                                ErrorMessage="only between 3 and 100 characters." ForeColor="Red" Display="Dynamic"
                                                                ControlToValidate="txtPartiesName"
                                                                ValidationExpression="^.{3,100}$"
                                                                SetFocusOnError="true">
                                                            </asp:RegularExpressionValidator>

                                                        <asp:TextBox ID="txtPartiesName" runat="server" CssClass="form-control"
                                                            placeholder="(e.g. XYZ Supplier)"></asp:TextBox>
                                                        <asp:HiddenField ID="hdnId" runat="server" Value="0" />
                                                    
                                                </div>
                                                <div class="form-group">
                                                   
                                                    <label class="mb-0">Parties Address <span class="text-danger">*</span></label>

                                                        <!-- Required Field Validator for Address -->
                                                        <asp:RequiredFieldValidator
                                                            ID="RequiredFieldValidator2"
                                                            runat="server"
                                                            ControlToValidate="txtPartiesAddress"
                                                            ErrorMessage="Required."
                                                            ForeColor="Red"
                                                            Display="Dynamic"
                                                            SetFocusOnError="true" />

                                                        <!-- Range Validator for 1 to 100 characters -->
                                                        <asp:RegularExpressionValidator ID="RegularExpressionValidator30" runat="server"
                                                                ErrorMessage="only between 3 and 200 characters." ForeColor="Red" Display="Dynamic"
                                                                ControlToValidate="txtPartiesAddress"
                                                                ValidationExpression="^.{3,200}$"
                                                                SetFocusOnError="true">
                                                            </asp:RegularExpressionValidator>

                                                        <asp:TextBox ID="txtPartiesAddress" runat="server" CssClass="form-control"
                                                            placeholder="(e.g. Industrial Area, City.)" TextMode="MultiLine" Rows="4"></asp:TextBox>
                                                  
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

                                        <div class="col-sm-6 col-md-8 col-lg-8 mobile-inputs">
                                            <h4 class="sub-title">Parties Lists</h4>
                                            <div class="card-block table-border-style">
                                                <div class="table-responsive">

                                                    <asp:Repeater ID="rParties" runat="server" OnItemCommand="rParties_ItemCommand">
                                                        <HeaderTemplate>
                                                            <table class="table data-table-export table-hover nowrap">
                                                                <thead>
                                                                    <tr>
                                                                        <th class="table-plus">PartyID.</th>
                                                                        <th>PartyName</th>
                                                                        <th>PartyAddress</th>
                                                                        <th class="datatable-nosort">Action</th>
                                                                    </tr>
                                                                </thead>
                                                                <tbody>
                                                        </HeaderTemplate>
                                                        <ItemTemplate>
                                                            <tr>
                                                                <td class="table-plus"><%# Eval("PartyID") %> </td>
                                                                <td><%# Eval("PartyName") %> </td>
                                                                <td><%# Eval("PartyAddress") %> </td>
                                                                <td>
                                                                    <asp:LinkButton ID="lnkEdit" Text="Edit" runat="server" CssClass="badge badge-primary"
                                                                        CommandArgument='<%# Eval("PartyID") %>' CommandName="edit" CausesValidation="false">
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
