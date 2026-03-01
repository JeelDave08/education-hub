<%@ Page Language="C#" MasterPageFile="~/client/client.master" 
    AutoEventWireup="true" CodeFile="BBA.aspx.cs" Inherits="client_BBA" 
    Title="BBA Management" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Your content here -->
    
    <!-- Error Message -->
    <asp:Label ID="lblErrorMessage" runat="server" ForeColor="Red" Visible="false"></asp:Label>
    
    <!-- Add your custom CSS for styling the table headings -->
    <style>
        /* Style for the table header */
        .GridView th {
            background-color: purple;
            color: white;
            font-weight: bold;
            padding: 10px;
            text-align: left;
        }

        /* Optional: Add style for the GridView data cells */
        .GridView td {
            padding: 8px;
            text-align: left;
        }
    </style>

    <!-- Read-Only GridView to display courses -->
    <asp:GridView ID="GridViewCourses" runat="server" AutoGenerateColumns="False" 
        DataKeyNames="CourseID" CssClass="GridView">
        <Columns>
            <asp:BoundField DataField="CourseID" HeaderText="Course ID" ReadOnly="true" />
            <asp:BoundField DataField="CourseName" HeaderText="Course Name" />
            <asp:BoundField DataField="Semester" HeaderText="Semester" />
            <asp:BoundField DataField="SubjectName" HeaderText="Subject Name" />
        </Columns>
    </asp:GridView>
</asp:Content>
