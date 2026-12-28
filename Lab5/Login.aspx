<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="UserForm.Lab5.Login" %>


<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login</title>
    <style>
        * {
            box-sizing: border-box;
        }

        body {
            min-height: 100vh;
            margin: 0;
            padding: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            background-color: #fff;
            color: #000;
            font-family: Arial, sans-serif;
        }

        .login-container {
            width: 100%;
            max-width: 400px;
            padding: 32px;
            border: 1px solid #000;
        }

        .login-title {
            display: block;
            margin-bottom: 24px;
            font-size: 24px;
            font-weight: bold;
            text-align: center;
        }

        .login-field {
            margin-bottom: 24px;
        }

        .login-field label {
            display: block;
            margin-bottom: 8px;
        }

        .login-field input {
            width: 100%;
            padding: 16px;
            border: 1px solid #000;
            background-color: #fff;
            color: #000;
            font-size: 16px;
        }

        .login-message {
            display: block;
            margin-top: 16px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-container">
            <asp:Label ID="loginHead" runat="server"
                CssClass="login-title"
                Text="Login"></asp:Label>

            <div class="login-field">
                <asp:Label ID="UserName" runat="server"
                    AssociatedControlID="usernameInput"
                    Text="Username: " Font-Bold="True" Width="84px" Font-Size="21pt"></asp:Label>
                </div>
            <asp:TextBox ID="usernameInput" runat="server"></asp:TextBox>
    
            <br />
            <br />
            <br />
    
    <asp:Label ID="Password" runat="server" Font-Bold="True" Font-Size="21pt" Text="Password"></asp:Label>
&nbsp;&nbsp;<br />
            <br />
&nbsp;<asp:TextBox ID="passwordInput" runat="server"></asp:TextBox><br />
    <br />
    <asp:Button ID="LoginBtn" runat="server" Font-Bold="True" Font-Size="16pt" OnClick="LoginBtn_Click" Text="Login" />
    <br />
    <br />
    <asp:Label ID="LabelMessage" runat="server" Text="Label3"></asp:Label>
    <br />
        </div>
    </form>
</body>
</html>
