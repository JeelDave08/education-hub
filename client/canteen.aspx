<%@ Page Language="C#" MasterPageFile="~/client/client.master" AutoEventWireup="true" CodeFile="canteen.aspx.cs" Inherits="client_canteen" Title="Canteen Management" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <h2>Canteen Management</h2>

    <!-- Display messages (Success/Error) -->
    <asp:Label ID="lblMessage" runat="server" CssClass="message" Visible="false"></asp:Label>

    <!-- GridView for displaying the canteen items -->
    <div class="grid-container">
        <h3>Canteen Items</h3>
        <asp:GridView ID="GridViewCanteen" runat="server" AutoGenerateColumns="False" CssClass="table table-bordered">
            <Columns>
                <asp:BoundField DataField="ID" HeaderText="ID" SortExpression="ID" InsertVisible="False" ReadOnly="True" />
                <asp:TemplateField HeaderText="Day">
                    <ItemTemplate>
                        <asp:Label ID="lblDay" runat="server" Text='<%# Eval("Day") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Food Name">
                    <ItemTemplate>
                        <asp:Label ID="lblFoodName" runat="server" Text='<%# Eval("FoodName") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Price">
                    <ItemTemplate>
                        <!-- Display price as integer -->
                        <asp:Label ID="lblPrice" runat="server" Text='<%# Eval("Price", "{0:N0}") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>

    <!-- Add Custom CSS for Canteen Page -->
    <style>
        /* Gridview Styling */
        .grid-container {
            margin-top: 20px;
            font-family: Arial, sans-serif;
        }

        .table {
            width: 100%;
            border-collapse: collapse;
            background-color: #ffffff;
            box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.1);
        }

        .table th {
            background-color: purple;
            color: white;
            text-align: left;
            padding: 12px;
            font-size: 16px;
            border: 1px solid #ddd;
            text-transform: uppercase;
            transition: background-color 0.3s ease;
        }

        .table th:hover {
            background-color: #0056b3;
        }

        .table td {
            padding: 12px;
            border: 1px solid #ddd;
            font-size: 14px;
        }

        /* Success and Error Message Styling */
        .message {
            padding: 10px;
            margin-top: 10px;
            display: block;
            font-size: 14px;
            border-radius: 5px;
        }

        .message.success {
            background-color: #d4edda;
            color: #155724;
        }

        .message.error {
            background-color: #f8d7da;
            color: #721c24;
        }
    </style>
</asp:Content>
