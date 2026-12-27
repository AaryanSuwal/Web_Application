<%@ Page Title="" Language="C#" MasterPageFile="~/Lab5/Lab5.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="UserForm.Lab5.Login" %>
<asp:Content ID="HomeTitle"
    ContentPlaceHolderID="TitleContent"
    runat="server">

    Login Page

</asp:Content>

<asp:Content ID="AboutContent"
    ContentPlaceHolderID="MainContent"
    runat="server">


    <asp:Label ID="loginHead" runat="server" Font-Bold="True" Font-Size="28pt" Text="Login"></asp:Label>
    <br />
    <br />
    <asp:Label ID="UserName" runat="server" Font-Bold="False" Font-Size="16pt" Text="UserName:"></asp:Label>
&nbsp;&nbsp;
    <asp:TextBox ID="usernameInput" runat="server"></asp:TextBox><br />
    <br />
    <asp:Label ID="Password" runat="server" Font-Bold="False" Font-Size="16pt" Text="Password"></asp:Label>
&nbsp;&nbsp;
    <asp:TextBox ID="passwordInput" runat="server"></asp:TextBox><br />
    <br />
    <asp:Button ID="LoginBtn" runat="server" Font-Bold="True" Font-Size="16pt" OnClick="LoginBtn_Click" Text="Login" />
    <br />
    <br />
    <asp:Label ID="LabelMessage" runat="server" Text="Label3"></asp:Label>
    <br />


</asp:Content>
