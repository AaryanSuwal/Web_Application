<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="validator.aspx.cs" Inherits="UserForm.UserForm.validator" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Validation Example</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:ValidationSummary ID="ValidationSummary1" runat="server"
                ValidationGroup="Registration"
                HeaderText="Please fix these items:"
                ForeColor="Red" />

            <p>
                <asp:Label ID="Label1" runat="server" Text="Password:"></asp:Label>
                <asp:TextBox ID="TextBox1" runat="server" TextMode="Password"></asp:TextBox>
                <asp:RequiredFieldValidator ID="PasswordRequired" runat="server"
                    ControlToValidate="TextBox1"
                    ValidationGroup="Registration"
                    ErrorMessage="Password is required."
                    ForeColor="Red" Display="Dynamic" />
            </p>

            <p>
                <asp:Label ID="Label2" runat="server" Text="Confirm password:"></asp:Label>
                <asp:TextBox ID="TextBox2" runat="server" TextMode="Password"></asp:TextBox>
                <asp:RequiredFieldValidator ID="ConfirmPasswordRequired" runat="server"
                    ControlToValidate="TextBox2"
                    ValidationGroup="Registration"
                    ErrorMessage="Please confirm your password."
                    ForeColor="Red" Display="Dynamic" />
                <asp:CompareValidator ID="CompareValidator1" runat="server"
                    ControlToValidate="TextBox2"
                    ControlToCompare="TextBox1"
                    Operator="Equal"
                    ValidationGroup="Registration"
                    ErrorMessage="Passwords do not match."
                    ForeColor="Red" Display="Dynamic" />
            </p>

            <p>
                <asp:Label ID="LabelEmail" runat="server" Text="Email:"></asp:Label>
                <asp:TextBox ID="TextBoxEmail" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="EmailRequired" runat="server"
                    ControlToValidate="TextBoxEmail"
                    ValidationGroup="Registration"
                    ErrorMessage="Email is required."
                    ForeColor="Red" Display="Dynamic" />
                <asp:RegularExpressionValidator ID="EmailFormat" runat="server"
                    ControlToValidate="TextBoxEmail"
                    ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                    ValidationGroup="Registration"
                    ErrorMessage="Enter a valid email address."
                    ForeColor="Red" Display="Dynamic" />
            </p>

            <p>
                <asp:Label ID="LabelAge" runat="server" Text="Age:"></asp:Label>
                <asp:TextBox ID="TextBoxAge" runat="server" TextMode="Number"></asp:TextBox>
                <asp:RequiredFieldValidator ID="AgeRequired" runat="server"
                    ControlToValidate="TextBoxAge"
                    ValidationGroup="Registration"
                    ErrorMessage="Age is required."
                    ForeColor="Red" Display="Dynamic" />
                <asp:RangeValidator ID="AgeRange" runat="server"
                    ControlToValidate="TextBoxAge"
                    Type="Integer"
                    MinimumValue="18"
                    MaximumValue="100"
                    ValidationGroup="Registration"
                    ErrorMessage="Age must be between 18 and 100."
                    ForeColor="Red" Display="Dynamic" />
            </p>

            <p>
                <asp:CheckBox ID="CheckBoxTerms" runat="server" Text="I agree to the terms." />
                <asp:CustomValidator ID="TermsValidator" runat="server"
                    OnServerValidate="TermsValidator_ServerValidate"
                    ValidationGroup="Registration"
                    ErrorMessage="You must agree to the terms."
                    ForeColor="Red" Display="Dynamic" />
            </p>

            <asp:Button ID="SubmitBtn" runat="server"
                Text="Submit"
                ValidationGroup="Registration"
                OnClick="SubmitBtn_Click" />
        </div>
    </form>
</body>
</html>
