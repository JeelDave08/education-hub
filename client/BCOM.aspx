<%@ Page Language="C#" MasterPageFile="~/client/client.master" 
    AutoEventWireup="true" CodeFile="BCOM.aspx.cs" Inherits="client_BCOM" 
    Title="BCOM Management" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Error Message -->
    <asp:Label ID="lblErrorMessage" runat="server" ForeColor="Red" Visible="false"></asp:Label>
    
    <!-- Add your custom CSS for styling the table headings -->
    <style>
        /* Style for the table header */
        .GridViewCourses th {
            background-color: purple;
            color: white;
            font-weight: bold;
            padding: 10px;
            text-align: left;
        }

        /* Optional: Add style for the GridView data cells */
        .GridViewCourses td {
            padding: 8px;
            text-align: left;
        }
    </style>

    <!-- GridView to display course data -->
    <asp:GridView ID="GridViewCourses" runat="server" AutoGenerateColumns="False" 
        DataKeyNames="CourseID" CssClass="GridViewCourses">
        <Columns>
            <asp:BoundField DataField="CourseID" HeaderText="Course ID" ReadOnly="true" />
            <asp:BoundField DataField="CourseName" HeaderText="Course Name" />
            <asp:BoundField DataField="Semester" HeaderText="Semester" />
            <asp:BoundField DataField="SubjectName" HeaderText="Subject Name" />
        </Columns>
    </asp:GridView>
</asp:Content>
