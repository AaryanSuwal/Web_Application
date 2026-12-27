<%@ Page Title="" Language="C#" MasterPageFile="~/Lab5/Lab5.Master" AutoEventWireup="true" CodeBehind="Admin.aspx.cs" Inherits="UserForm.Lab5.Admin" %>
<asp:Content ID="HomeTitle"
    ContentPlaceHolderID="TitleContent"
    runat="server">

    Admin Page

</asp:Content>

<asp:Content ID="AboutContent"
    ContentPlaceHolderID="MainContent"
    runat="server">



    <asp:Label ID="Label1" runat="server" Text="This is the Admin Page"></asp:Label>



</asp:Content>
