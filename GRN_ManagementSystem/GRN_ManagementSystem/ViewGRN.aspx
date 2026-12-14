<%@ Page Title="View_GRN" Language="C#" MasterPageFile="~/GRN.Master" AutoEventWireup="true" CodeBehind="ViewGRN.aspx.cs" Inherits="GRN_ManagementSystem.ViewGRN" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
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
                    <li class="breadcrumb-item"><a href="ViewGRN.aspx">View GRN</a>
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

                                        <!-- View GRN -->
                                        <div class="col-12 mobile-inputs">
                                            <h4 class="sub-title">GRN Lists</h4>
                                            <div class="card-block table-border-style">
                                                <div class="table-responsive">

                                                    <asp:Repeater ID="rGRNList" runat="server" OnItemCommand="rGRNList_ItemCommand">
                                                        <HeaderTemplate>
                                                            <table class="table data-table-export table-hover nowrap">
                                                                <thead>
                                                                    <tr>
                                                                        <th class="table-plus">GRNID</th>
                                                                        <th>Goods Received
                                                                            <br />
                                                                            Date</th>
                                                                        <th class="datatable-nosort">PartyName</th>
                                                                        <th>Reference
                                                                            <br />
                                                                            Number</th>
                                                                        <th>Reference
                                                                            <br />
                                                                            Date</th>
                                                                        <th class="datatable-nosort">Goods Received Address</th>
                                                                        <th class="datatable-nosort">Remarks</th>
                                                                        <th class="datatable-nosort">Action</th>
                                                                        <th>CreatedBy</th>
                                                                        <th>GRN Created Date</th>
                                                                    </tr>
                                                                </thead>
                                                                <tbody>
                                                        </HeaderTemplate>
                                                        <ItemTemplate>
                                                            <tr>
                                                                <td class="table-plus"><%# Eval("GRNID") %> </td>
                                                                <td><%# Eval("GRNDate", "{0:dd-MM-yyyy}") %> </td>
                                                                <td><%# Eval("PartyName") %> </td>
                                                                <td><%# Eval("ReferenceNumber") %> </td>
                                                                <td><%# Eval("ReferenceDate", "{0:dd-MM-yyyy}") %> </td>
                                                                <td><%# Eval("Address") %> </td>
                                                                <td><%# Eval("Remarks") %> </td>

                                                                <td class="text-center">
                                                                    <div class="mb-1">
                                                                        <asp:LinkButton ID="lnkView" runat="server" CommandName="view" CommandArgument='<%# Eval("GRNID") %>' CssClass="btn btn-info btn-sm w-100">
                                                                            <i class="ti-eye"></i> View Items
                                                                        </asp:LinkButton>
                                                                    </div>
                                                                    <%--<div>
                                                                        <asp:LinkButton ID="lnkEdit" runat="server" CommandName="Edit" CommandArgument='<%# Eval("GRNID") %>' CssClass="btn btn-secondary btn-sm w-100">
                                                                            <i class="ti-pencil"></i> Edit
                                                                        </asp:LinkButton>
                                                                    </div>--%>
                                                                </td>

                                                                <td><%# Eval("UserName") %> </td>
                                                                <td><%# Eval("CreatedDate", "{0:dd-MM-yyyy}") %> </td>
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
