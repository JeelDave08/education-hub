<%@ Page Language="C#" MasterPageFile="~/client/client.master" AutoEventWireup="true" CodeFile="search.aspx.cs" Inherits="client_search" Title="Student Search" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <!-- Heading for the search page -->
    <h2 style="text-align: center; color: #333;">Search for Student</h2>

    <!-- Search input and button -->
    <div style="text-align: center; margin-top: 20px;">
        <asp:TextBox ID="txtSearchStudentID" runat="server" CssClass="search-input" Placeholder="Enter Student ID" Width="250px" />
        <asp:Button ID="btnSearch" runat="server" Text="Search" OnClick="btnSearch_Click" CssClass="search-btn" />
    </div>

    <!-- Displaying messages for search result or errors -->
    <div style="text-align: center; margin-top: 20px;">
        <asp:Label ID="lblSearchMessage" runat="server" CssClass="message" Visible="false"></asp:Label>
        <asp:Label ID="lblError" runat="server" CssClass="error" Visible="false"></asp:Label>
    </div>

    <!-- GridView to display the student details if found -->
    <div style="margin-top: 30px; text-align: center;">
        <asp:GridView ID="GridViewStudent" runat="server" AutoGenerateColumns="True" Visible="false" Width="80%" EmptyDataText="No records found">
        </asp:GridView>
    </div>
</asp:Content>
