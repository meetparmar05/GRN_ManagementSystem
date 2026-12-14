<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="GRN_ManagementSystem.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>GRN - Login</title>

    <style>
        body
        {
            margin: 0;
            font-family: 'Poppins', sans-serif;
            background-color: #f4f7fc;
            overflow: hidden;
        }

        .login-container
        {
            position: relative;
            display: flex;
            justify-content: center;
            align-items: center;
            flex-direction: column;
            height: 100vh;
            width: 100%;
            padding: 15px;
            overflow: hidden;
        }

            .login-container::before
            {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                height: 100%;
                width: 100%;
                background-image: url('assets/images/Goods-Receipt-Note.jpg');
                background-size: cover;
                background-position: center;
                filter: blur(8px);
                z-index: -1;
            }

        .login-card
        {
            width: 100%;
            max-width: 320px;
            background: rgba(255, 255, 255, 0.97);
            padding: 30px;
            border-radius: 14px;
            box-shadow: 0 12px 24px rgba(0, 0, 0, 0.2);
            backdrop-filter: blur(5px);
        }

            .login-card h2
            {
                color: #0056b3;
                margin-top: 0px;
                margin-bottom: 20px;
                font-size: 28px;
                font-weight: 700;
                text-align: center;
            }

        .sectionElement
        {
            margin-bottom: 25px;
        }

        #LoginFormPanel input[type="text"],
        #LoginFormPanel input[type="password"]
        {
            width: 98%;
            height: 40px;
            padding: 2px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 17px;
            transition: all 0.3s ease-in-out;
            background: #f9f9f9;
        }

            #LoginFormPanel input[type="text"]:focus,
            #LoginFormPanel input[type="password"]:focus
            {
                border-color: #0056b3;
                outline: none;
                box-shadow: 0 0 8px rgba(0, 86, 179, 0.3);
                background: #fff;
            }

        .LoginSubmit
        {
            width: 100%;
            padding: 14px;
            background: linear-gradient(90deg, #007BFF, #0056b3);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 18px;
            font-weight: 700;
            cursor: pointer;
            transition: 0.3s;
        }

            .LoginSubmit:hover
            {
                background: linear-gradient(90deg, #0056b3, #003f80);
            }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-container">
            <div class="login-card">
                <h2>GRN Login</h2>

                <asp:Panel ID="LoginFormPanel" runat="server">

                    <!-- UserName -->
                    <div class="sectionElement">
                        <asp:Label ID="UsernameLabel" runat="server" Text="Username">
                            <asp:RequiredFieldValidator ID="UsernameRequired" runat="server" ControlToValidate="txtUserName" ErrorMessage=" Required." ForeColor="Red" />
                        </asp:Label><br />
                        <asp:TextBox ID="txtUserName" runat="server" Placeholder="Username"></asp:TextBox>
                    </div>

                    <!-- Password -->
                    <div class="sectionElement">
                        <asp:Label ID="PasswordLabel" runat="server" Text="Password">
                            <asp:RequiredFieldValidator ID="PasswordRequired" runat="server" ControlToValidate="txtPassword" ErrorMessage=" Required." ForeColor="Red" />
                        </asp:Label><br />
                        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" Placeholder="Password"></asp:TextBox>
                    </div>

                    <!-- User Role -->
                    <div class="sectionElement">
                        <asp:Label ID="lblRole" runat="server" Text="Select Role">
                            <asp:RequiredFieldValidator ID="RoleRequired" runat="server" ControlToValidate="ddlRoles" InitialValue="0"
                                ErrorMessage=" Required." ForeColor="Red" />
                        </asp:Label><br />
                        <asp:DropDownList ID="ddlRoles" runat="server"
                            DataSourceID="SqlDataSource1"
                            DataTextField="AuthRole"
                            DataValueField="AuthRole"
                            AppendDataBoundItems="true">
                            <asp:ListItem Value="0">--- Select Role ---</asp:ListItem>
                        </asp:DropDownList>

                        <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                            ConnectionString="<%$ ConnectionStrings:cs %>"
                            SelectCommand="SELECT DISTINCT AuthRole FROM Users"></asp:SqlDataSource>
                    </div>

                    <div>
                        <asp:Button ID="LoginButton" runat="server" Text="Login" CssClass="LoginSubmit" OnClick="LoginButton_Click" />
                    </div>
                </asp:Panel>
                <div class="align-align-self-end" style="padding-top: 10px;">
                    <asp:Label ID="lblMsg" runat="server" Visible="false" ForeColor="Red"></asp:Label>
                </div>
            </div>
        </div>
    </form>

    <script>
        /*For disappearing alert message*/
        window.onload = function () {
            var seconds = 5;
            setTimeout(function () {
                document.getElementById("<%=lblMsg.ClientID %>").style.display = "none";
            }, seconds * 1000);
        };
    </script>
</body>
</html>
