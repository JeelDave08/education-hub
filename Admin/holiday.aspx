<%@ Page Language="C#" MasterPageFile="~/Admin/admin.master" AutoEventWireup="true" CodeFile="holiday.aspx.cs" Inherits="Admin_holiday" Title="College Holidays 2025" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <title>College Holidays 2025</title>
    <style>
      /* Style for the entire page */
body {
    font-family: Arial, sans-serif;
    background-color: #f9f9f9;
    margin: 0;
    padding: 0;
}

/* Style for the table */
table {
    width: 80%;
    margin: 50px auto;
    border-collapse: collapse;
    background-color: #fff;
    border: 2px solid #ddd; /* Adding border for depth */
    -webkit-box-shadow: 0 0 10px rgba(0, 0, 0, 0.1); /* For browsers that support this */
    -moz-box-shadow: 0 0 10px rgba(0, 0, 0, 0.1); /* For Firefox */
}

/* Table header styles */
th {
    background-color: #ffcccc; /* Light Red */
    color: #333;
    padding: 12px 20px;
    text-align: center;
    border: 1px solid #ddd;
}

/* Table row styles */
td {
    text-align: center;
    padding: 12px 20px;
    border: 1px solid #ddd;
}

/* Highlight today's date */
.today {
    background-color: #ffeb3b; /* Yellow highlight */
    font-weight: bold;
}

/* Hover effect for rows */
tr:hover {
    background-color: #f9c2c2; /* Light red hover effect */
}

/* Title style */
h1 {
    text-align: center;
    color: #333;
    margin-top: 30px;
}

/* Add a responsive style for small screens */
@media screen and (max-width: 768px) {
    table {
        width: 100%;
        margin: 20px;
    }
    th, td {
        padding: 8px;
    }
}

    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <h1>College Holidays 2025</h1>

    <table>
        <thead>
            <tr>
                <th>Day</th>
                <th>Date</th>
                <th>Year</th>
                <th>Holiday</th>
            </tr>
        </thead>
        <tbody>
            <tr class="<%= DateTime.Today.ToString("dd/MM/yyyy") == "01/01/2025" ? "today" : "" %>">
                <td>Thursday</td>
                <td>01/01/2025</td>
                <td>2025</td>
                <td>New Year's Day</td>
            </tr>
            <tr class="<%= DateTime.Today.ToString("dd/MM/yyyy") == "26/01/2025" ? "today" : "" %>">
                <td>Sunday</td>
                <td>26/01/2025</td>
                <td>2025</td>
                <td>Republic Day</td>
            </tr>
            <tr class="<%= DateTime.Today.ToString("dd/MM/yyyy") == "06/04/2025" ? "today" : "" %>">
                <td>Sunday</td>
                <td>06/04/2025</td>
                <td>2025</td>
                <td>Good Friday</td>
            </tr>
            <tr class="<%= DateTime.Today.ToString("dd/MM/yyyy") == "01/05/2025" ? "today" : "" %>">
                <td>Thursday</td>
                <td>01/05/2025</td>
                <td>2025</td>
                <td>Labour Day</td>
            </tr>
            <tr class="<%= DateTime.Today.ToString("dd/MM/yyyy") == "15/08/2025" ? "today" : "" %>">
                <td>Friday</td>
                <td>15/08/2025</td>
                <td>2025</td>
                <td>Independence Day</td>
            </tr>
            <tr class="<%= DateTime.Today.ToString("dd/MM/yyyy") == "02/10/2025" ? "today" : "" %>">
                <td>Thursday</td>
                <td>02/10/2025</td>
                <td>2025</td>
                <td>Gandhi Jayanti</td>
            </tr>
            <tr class="<%= DateTime.Today.ToString("dd/MM/yyyy") == "25/12/2025" ? "today" : "" %>">
                <td>Friday</td>
                <td>25/12/2025</td>
                <td>2025</td>
                <td>Christmas Day</td>
            </tr>
            <tr class="<%= DateTime.Today.ToString("dd/MM/yyyy") == "14/11/2025" ? "today" : "" %>">
                <td>Friday</td>
                <td>14/11/2025</td>
                <td>2025</td>
                <td>Diwali</td>
            </tr>
            <tr class="<%= DateTime.Today.ToString("dd/MM/yyyy") == "01/10/2025" ? "today" : "" %>">
                <td>Wednesday</td>
                <td>01/10/2025</td>
                <td>2025</td>
                <td>Navratri</td>
            </tr>
            <tr class="<%= DateTime.Today.ToString("dd/MM/yyyy") == "08/03/2025" ? "today" : "" %>">
                <td>Saturday</td>
                <td>08/03/2025</td>
                <td>2025</td>
                <td>International Women's Day</td>
            </tr>
            <tr class="<%= DateTime.Today.ToString("dd/MM/yyyy") == "10/04/2025" ? "today" : "" %>">
                <td>Thursday</td>
                <td>10/04/2025</td>
                <td>2025</td>
                <td>Ram Navami</td>
            </tr>
            <tr class="<%= DateTime.Today.ToString("dd/MM/yyyy") == "12/06/2025" ? "today" : "" %>">
                <td>Thursday</td>
                <td>12/06/2025</td>
                <td>2025</td>
                <td>Bakrid</td>
            </tr>
            <tr class="<%= DateTime.Today.ToString("dd/MM/yyyy") == "25/07/2025" ? "today" : "" %>">
                <td>Saturday</td>
                <td>25/07/2025</td>
                <td>2025</td>
                <td>Guru Purnima</td>
            </tr>
            <tr class="<%= DateTime.Today.ToString("dd/MM/yyyy") == "22/08/2025" ? "today" : "" %>">
                <td>Friday</td>
                <td>22/08/2025</td>
                <td>2025</td>
                <td>Raksha Bandhan</td>
            </tr>
            <tr class="<%= DateTime.Today.ToString("dd/MM/yyyy") == "15/10/2025" ? "today" : "" %>">
                <td>Wednesday</td>
                <td>15/10/2025</td>
                <td>2025</td>
                <td>Durga Puja</td>
            </tr>
        </tbody>
    </table>
</asp:Content>
