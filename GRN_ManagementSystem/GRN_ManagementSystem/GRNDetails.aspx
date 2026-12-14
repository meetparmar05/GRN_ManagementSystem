<%@ Page Title="GRN_Detailes" Language="C#" MasterPageFile="~/GRN.Master" AutoEventWireup="true" CodeBehind="GRNDetails.aspx.cs" Inherits="GRN_ManagementSystem.GRNDetails" %>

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
                    <li class="breadcrumb-item"><a href="ViewGRN.aspx">View GRN</a>
                    </li>
                    <li class="breadcrumb-item"><a href="GRNDetails.aspx">GRN Detailes</a>
                    </li>
                </ul>
            </div>
        </div>
    </div>
    <!-- Danger-color Breadcrumb card end -->

    <div class="pcoded-inner-contect pt-0">
        <div class="main-body">
            <div class="page-wrapper">
                <div class="page-body">
                    <div class="row">
                        <div class="col-sm-12">
                            <div class="card">
                                <div class="card-header">
                                </div>
                                <div class="card-block">

                                    <!-- GRN Header Details Section -->
                                    <div class="border mb-4">
                                        <div class="card-header text-dark fw-bold text-primary"  style="background-color:#f4f4f4;">
                                            <i class="bi bi-receipt-cutoff me-2"></i>Goods Receipt Note (GRN) Details
                                        </div>
                                        <div class="card-body p-0">
                                            <div class="table-responsive">
                                                <table class="table table-bordered table-striped table-hover mb-0">
                                                    <tbody class="align-middle">
                                                        <tr class="table-light">

                                                            <th><i class="bi bi-calendar-week me-1 text-primary"></i>GRN Created Date</th>
                                                            <td>
                                                                <asp:Label ID="lblGRNCreatedDate" runat="server" CssClass="form-control-plaintext"></asp:Label></td>

                                                            <th><i class="bi bi-hash me-1 text-primary"></i>GRN ID</th>
                                                            <td>
                                                                <asp:Label ID="lblGRNID" runat="server" CssClass="form-control-plaintext"></asp:Label></td>

                                                            <th><i class="bi bi-calendar-day me-1 text-primary"></i>Goods Received Date</th>
                                                            <td>
                                                                <asp:Label ID="lblGRNDate" runat="server" CssClass="form-control-plaintext"></asp:Label></td>
                                                        </tr>
                                                        <tr>
                                                            <th><i class="bi bi-person-fill me-1 text-success"></i>Party Name</th>
                                                            <td>
                                                                <asp:Label ID="lblPartyName" runat="server" CssClass="form-control-plaintext"></asp:Label></td>

                                                            <th><i class="bi bi-receipt me-1 text-success"></i>Reference Number</th>
                                                            <td>
                                                                <asp:Label ID="lblReferenceNumber" runat="server" CssClass="form-control-plaintext"></asp:Label></td>

                                                            <th><i class="bi bi-calendar-check me-1 text-success"></i>Reference Date</th>
                                                            <td>
                                                                <asp:Label ID="lblReferenceDate" runat="server" CssClass="form-control-plaintext"></asp:Label></td>
                                                        </tr>
                                                        <tr class="table-light">
                                                            <th><i class="bi bi-geo-alt-fill me-1 text-warning"></i>Delivery Address</th>
                                                            <td colspan="3">
                                                                <asp:Label ID="lblAddress" runat="server" CssClass="form-control-plaintext"></asp:Label></td>

                                                            <th><i class="bi bi-chat-left-text me-1 text-warning"></i>Remarks</th>
                                                            <td>
                                                                <asp:Label ID="lblRemarks" runat="server" CssClass="form-control-plaintext"></asp:Label></td>
                                                        </tr>
                                                        <tr>
                                                            <th><i class="bi bi-person-check-fill me-1 text-info"></i>GRN Created By</th>
                                                            <td colspan="5">
                                                                <asp:Label ID="lblCreatedby" runat="server" CssClass="form-control-plaintext"></asp:Label></td>
                                                        </tr>
                                                        <tr class="table-light">
                                                            <th><i class="bi bi-person-badge-fill me-1 text-info"></i>GRN Created by User Role</th>
                                                            <td colspan="5">
                                                                <asp:Label ID="lblGRNCreatedUserRole" runat="server" CssClass="form-control-plaintext"></asp:Label>
                                                            </td>
                                                        </tr>
                                                    </tbody>
                                                </table>
                                            </div>
                                        </div>
                                    </div>


                                    <!-- GRN Items Details Section -->
                                    <div class="col-12 mobile-inputs">
                                        <h4 class="sub-title">GRN Items Lists</h4>
                                        <div class="card-block table-border-style">
                                            <div class="table-responsive">

                                                <asp:Repeater ID="rGRNItemsList" runat="server">
                                                    <HeaderTemplate>
                                                        <table class="table data-table-export table-hover nowrap">
                                                            <thead>
                                                                <tr>
                                                                    <th class="table-plus">GRNItemID</th>
                                                                    <th>ItemName</th>
                                                                    <th class="datatable-nosort">Quantity</th>
                                                                    <th>Per Item Rate</th>
                                                                    <th>Amount</th>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
                                                    </HeaderTemplate>
                                                    <ItemTemplate>
                                                        <tr>
                                                            <td class="table-plus"><%# Eval("GRNItemID") %> </td>
                                                            <td><%# Eval("ItemName") %> </td>
                                                            <td><%# Eval("Quantity") %> </td>
                                                            <td><%# Eval("Rate") %> </td>
                                                            <td><%# Eval("Amount") %> </td>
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
