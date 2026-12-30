<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Registratione.aspx.cs" Inherits="UserForm.Lab5.Registratione" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Registration</title>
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

.registration-container {
    width: 100%;
    max-width: 800px;
    padding: 24px;
    border: 1px solid #000;
    background-color: #fff;
}

.registration-title {
    margin: 0 0 24px;
    text-align: center;
    font-size: 24px;
}

.form-group {
    margin-bottom: 24px;
}

.field-label {
    display: block;
    margin-bottom: 8px;
    font-weight: bold;
}

input[type="text"],
input[type="password"] {
    width: 450px;
    padding: 16px;
    border: 1px solid #000;
    background-color: #fff;
    color: #000;
    font-size: 16px;
}

input[type="text"]:focus,
input[type="password"]:focus {
    outline: 2px solid #000;
    outline-offset: 2px;
}

.radio-options {
    display: flex;
    gap: 24px;
    margin-top: 8px;
}

.radio-options label {
    display: inline-flex;
    align-items: center;
    gap: 8px;
}

input[type="radio"] {
    accent-color: #000;
}

.submit-btn {
    width: 100%;
    padding: 16px;
    border: 1px solid #000;
    background-color: #000;
    color: #fff;
    font-size: 16px;
    cursor: pointer;
}

.submit-btn:hover {
    background-color: #fff;
    color: #000;
}

.validation-message {
    display: block;
    margin-top: 8px;
    color: red;
}

.message-label {
    display: block;
    margin-top: 24px;
    padding: 16px;
    border: 1px solid #000;
    text-align: center;
    color: green;
}

@media (max-width: 480px) {
    .registration-container {
        padding: 24px;
    }
}
    
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="registration-container">
            <h1 class="registration-title">Registration</h1>

            <div class="form-group">
                <label class="field-label" for="txtUsername">
                    Username <span class="required-mark">*</span>
                </label>
                <asp:TextBox ID="txtUsername" runat="server"
                    placeholder="Enter your username"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvUsername" runat="server"
                    ControlToValidate="txtUsername"
                    ErrorMessage="Username is required"
                    CssClass="validation-message"
                    Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label class="field-label" for="txtPassword">
                    Password <span class="required-mark">*</span>
                </label>
                <asp:TextBox ID="txtPassword" runat="server"
                    TextMode="Password"
                    placeholder="Enter your password"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvPassword" runat="server"
                    ControlToValidate="txtPassword"
                    ErrorMessage="Password is required"
                    CssClass="validation-message"
                    Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label class="field-label" for="txtConfirmPassword">
                    Confirm Password <span class="required-mark">*</span>
                </label>
                <asp:TextBox ID="txtConfirmPassword" runat="server"
                    TextMode="Password"
                    placeholder="Confirm your password"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server"
                    ControlToValidate="txtConfirmPassword"
                    ErrorMessage="Confirm Password is required"
                    CssClass="validation-message"
                    Display="Dynamic"></asp:RequiredFieldValidator>
                <asp:CompareValidator ID="cvPassword" runat="server"
                    ControlToValidate="txtConfirmPassword"
                    ControlToCompare="txtPassword"
                    Operator="Equal"
                    ErrorMessage="Passwords do not match"
                    CssClass="validation-message"
                    Display="Dynamic"></asp:CompareValidator>
            </div>

            <div class="form-group">
                <label class="field-label" for="txtEmail">
                  Email <span class="required-mark">*</span>
                </label>
                <asp:TextBox ID="txtEmail" runat="server"
                    placeholder="Enter your email"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
                    ControlToValidate="txtEmail"
                    ErrorMessage="Email is required"
                    CssClass="validation-message"
                    Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

            <div class="form-group">
                <span class="field-label">
                    Role <span class="required-mark">*</span>
                </span>
                <div class="radio-options">
                    <asp:RadioButton ID="rbUser" runat="server"
                        GroupName="Role" Text="User" />
                    <asp:RadioButton ID="rbAdmin" runat="server"
                        GroupName="Role" Text="Admin" />
                </div>
                <asp:CustomValidator ID="cvRole" runat="server"
                    OnServerValidate="ValidateRole"
                    ErrorMessage="Please select a role"
                    CssClass="validation-message"
                    Display="Dynamic"></asp:CustomValidator>
            </div>

            <asp:Button ID="btnSubmit" runat="server"
                Text="Submit"
                CssClass="submit-btn"
                OnClick="btnSubmit_Click" />

            <asp:Label ID="lblMessage" runat="server"
                CssClass="message-label"></asp:Label>
        </div>
        <p style="margin-left: 440px">
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="ID" DataSourceID="FromUserTable">
                <Columns>
                    <asp:BoundField DataField="username" HeaderText="username" SortExpression="username" />
                    <asp:BoundField DataField="ID" HeaderText="ID" InsertVisible="False" ReadOnly="True" SortExpression="ID" />
                    <asp:BoundField DataField="type" HeaderText="type" SortExpression="type" />
                    <asp:BoundField DataField="email" HeaderText="email" SortExpression="email" />
                </Columns>
            </asp:GridView>
            <asp:SqlDataSource ID="FromUserTable" runat="server" ConnectionString="<%$ ConnectionStrings:dbconnection %>" SelectCommand="SELECT [username], [ID], [type], [email] FROM [users]"></asp:SqlDataSource>
        </p>
        <p style="margin-left: 440px">
            &nbsp;</p>
        <p style="margin-left: 440px">
            <asp:Button ID="RefreshBtn" runat="server" Text="Refresh" OnClick="RefreshBtn_Click" CausesValidation="false"/>
        </p>
    </form>
</body>
</html>
