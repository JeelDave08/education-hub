<%@ Page Language="C#" MasterPageFile="~/client/client.master" AutoEventWireup="true" CodeFile="facility.aspx.cs" Inherits="client_facility" Title="Facility Management" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <h2>Available Facilities</h2>

    <!-- GridView for displaying available facilities with sorting enabled -->
    <asp:GridView ID="GridViewFacility" runat="server" AutoGenerateColumns="false" CssClass="facility-grid" AllowSorting="true" OnSorting="GridViewFacility_Sorting">
        <Columns>
            <asp:BoundField DataField="Facility" HeaderText="Facility Name" SortExpression="Facility" />
            <asp:BoundField DataField="Location" HeaderText="Location" SortExpression="Location" />
            <asp:BoundField DataField="Availability" HeaderText="Availability" SortExpression="Availability" ItemStyle-Width="100px" />
        </Columns>
    </asp:GridView>

    <style>
        /* Style the GridView */
        .facility-grid {
            width: 60%; /* Full width */
            border-collapse: collapse; /* Collapse borders between cells */
            margin-top: 20px; /* Add some margin on top */
            font-family: Arial, sans-serif; /* Set font for readability */
        }

        /* Style the GridView header */
        .facility-grid th {
            background-color: #4CAF50; /* Green header background */
            color: white; /* White text color */
            padding: 12px 15px; /* Padding around header text */
            text-align: left; /* Align header text to the left */
            font-weight: bold; /* Bold font for headers */
            border-bottom: 2px solid #ddd; /* Add a bottom border to header */
        }

        /* Style for table rows */
        .facility-grid td {
            padding: 12px 15px; /* Padding inside table cells */
            border: 1px solid #ddd; /* Light gray border for cells */
            text-align: left; /* Align cell content to the left */
        }

        /* Style alternating row colors */
        .facility-grid tr:nth-child(even) {
            background-color: #f2f2f2; /* Light gray background for even rows */
        }

        /* Darker background for rows on hover */
        .facility-grid tr:hover {
            background-color: #ddd; /* Light gray when hovering */
        }

        /* Style availability column (assuming it's the third column) */
        .facility-grid td:nth-child(3) {
            text-align: center; /* Center the availability column */
        }

        /* Style availability values: Green for 'True' (Available), Red for 'False' (Unavailable) */
        .facility-grid td:nth-child(3):contains('True') {
            color: green;
            font-weight: bold;
        }

        .facility-grid td:nth-child(3):contains('False') {
            color: red;
            font-weight: bold;
        }

        /* Optional: Style for sorting links in header */
        .facility-grid th a {
            color: white; /* Keep the text color white for links in the header */
            text-decoration: none; /* Remove underline */
        }

        /* Optional: Style for when no data is available in the table */
        .facility-grid td.empty {
            text-align: center;
            color: #ccc;
            font-style: italic;
        }
    </style>
</asp:Content>
