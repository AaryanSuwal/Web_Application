<%@ Page Title="" Language="C#" MasterPageFile="~/Lab5/Lab5.Master" AutoEventWireup="true" CodeBehind="User.aspx.cs" Inherits="UserForm.Lab5.User" %>
<asp:Content ID="HomeTitle"
    ContentPlaceHolderID="TitleContent"
    runat="server">

    User Page

</asp:Content>

<asp:Content ID="AboutContent"
    ContentPlaceHolderID="MainContent"
    runat="server">



    <asp:Label ID="Label1" runat="server" Text="This is the User Page"></asp:Label>



</asp:Content>
