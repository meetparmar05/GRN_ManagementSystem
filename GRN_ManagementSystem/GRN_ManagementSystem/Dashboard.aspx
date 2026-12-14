<%@ Page Title="GRN_Dashboard" Language="C#" MasterPageFile="~/GRN.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="GRN_ManagementSystem.Dashboard" %>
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
                </ul>
            </div>
        </div>
    </div>
    <!-- Danger-color Breadcrumb card end -->



    <div class="pcoded-inner-contect">

        <div class="main-body">
            <div class="page-wrapper">
                <div class="page-body">
                    <div class="row">

                        <div class="col-sm-6 col-xl-3">
                            <div class="card widget-card-1">
                                <div class="card-block-small">
                                    <span class="text-c-pink f-w-600">[ Only Admin can Access ] Users</span>
                                    <h4>
                                        <asp:Literal ID="litUserCount" runat="server"></asp:Literal></h4>
                                    <div>
                                        <span class="f-left m-t-10 text-muted">
                                            <a href="Users.aspx"><i class="text-c-pink f-16 icofont icofont-eye-alt m-r-10"></i>View Details</a>
                                        </span>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col-sm-6 col-xl-3">
                            <div class="card widget-card-1">
                                <div class="card-block-small">
                                    <span class="text-c-blue f-w-600">GRN (Supplier or Vendor) Parties</span>
                                    <h4>
                                        <asp:Literal ID="litPartiesCount" runat="server"></asp:Literal></h4>
                                    <div>
                                        <span class="f-left m-t-10 text-muted">
                                            <a href="Parties.aspx"><i class="text-c-blue f-16 icofont icofont-eye-alt m-r-10"></i>View Details</a>
                                        </span>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col-sm-6 col-xl-3">
                            <div class="card widget-card-1">
                                <div class="card-block-small">
                                    <span class="text-c-pink f-w-600">GRN ( Goods Received Notes )</span>
                                    <h4>
                                        <asp:Literal ID="litGRNCount" runat="server"></asp:Literal></h4>
                                    <div>
                                        <span class="f-left m-t-10 text-muted">
                                            <a href="ViewGRN.aspx"><i class="text-c-pink f-16 icofont icofont-eye-alt m-r-10"></i>View Details</a>
                                        </span>
                                    </div>
                                </div>
                            </div>
                        </div>

                </div>
            </div>
        </div>
    </div>



</asp:Content>
