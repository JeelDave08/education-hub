<%@ Page Language="C#" MasterPageFile="~/Admin/admin.master" AutoEventWireup="true" CodeFile="canteen.aspx.cs" Inherits="Admin_canteen" Title="Canteen Management" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        /* Table Styles */
        .table {
            width: 100%;
            margin-bottom: 20px;
            background-color: #f8f9fa;
            border: 1px solid #ddd;
            border-radius: 5px;
        }

        .table th, .table td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
            font-size: 16px;
        }

        .table-striped tr:nth-child(odd) {
            background-color: #f2f2f2;
        }

        .table-striped tr:nth-child(even) {
            background-color: #ffffff;
        }

        .table th {
            background-color: #6f42c1;  /* Purple header background */
            color: white;  /* White text color in header */
        }

        .table td {
            color: #4e4e4e;  /* Dark grey text for better contrast */
        }

        /* GridView Edit and Delete Buttons */
        .gridview-button {
            background-color: #007bff;
            color: white;
            border: none;
            padding: 6px 12px;
            text-align: center;
            font-size: 14px;
            border-radius: 4px;
            cursor: pointer;
        }

        .gridview-button:hover {
            background-color: #0056b3;
        }

        /* Add New Item Section */
        .add-new-item-section {
            margin-top: 30px;
            padding: 20px;
            background-color: #f8f9fa;
            border: 1px solid #ddd;
            border-radius: 5px;
            max-width: 400px;
            margin-left: auto;
            margin-right: auto;
        }

        .add-new-item-section h3 {
            color: #6f42c1;  /* Purple header text */
            font-size: 24px;
            margin-bottom: 20px;
        }

        .add-new-item-section input[type="text"] {
            width: 100%;
            padding: 10px;
            margin: 8px 0;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size: 14px;
        }

        .add-new-item-section input[type="text"]:focus {
            outline: none;
            border-color: #6f42c1;  /* Purple border on focus */
        }

        .add-new-item-section button {
            width: 100%;
            background-color: #28a745;
            color: white;
            padding: 10px;
            font-size: 16px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }

        .add-new-item-section button:hover {
            background-color: #218838;
        }

        .message {
            margin-top: 15px;
            font-size: 16px;
            font-weight: bold;
        }

        .message.success {
            color: green;
        }

        .message.error {
            color: red;
        }

        /* Responsive Styles */
        @media (max-width: 768px) {
            .table {
                width: 100%;
                font-size: 14px;
            }

            .add-new-item-section {
                width: 100%;
                max-width: none;
                padding: 15px;
            }

            .add-new-item-section h3 {
                font-size: 20px;
            }

            .add-new-item-section input[type="text"] {
                padding: 8px;
            }

            .add-new-item-section button {
                font-size: 14px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <h2>Canteen Menu</h2>

    <!-- GridView to display Canteen items -->
    <asp:GridView ID="GridViewCanteen" runat="server" AutoGenerateColumns="False"
                  DataKeyNames="ID" CssClass="table table-striped"
                  OnRowEditing="GridViewCanteen_RowEditing"
                  OnRowUpdating="GridViewCanteen_RowUpdating"
                  OnRowCancelingEdit="GridViewCanteen_RowCancelingEdit"
                  OnRowDeleting="GridViewCanteen_RowDeleting">
        <Columns>
            <asp:TemplateField HeaderText="🌞 Day" SortExpression="Day">
                <ItemTemplate>
                    <asp:Label ID="lblDay" runat="server" Text='<%# Bind("Day") %>' />
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtDay" runat="server" Text='<%# Bind("Day") %>' />
                </EditItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="🍽️ Food Name" SortExpression="FoodName">
                <ItemTemplate>
                    <asp:Label ID="lblFoodName" runat="server" Text='<%# Bind("FoodName") %>' />
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtFoodName" runat="server" Text='<%# Bind("FoodName") %>' />
                </EditItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="💰 Price" SortExpression="Price">
                <ItemTemplate>
                    <asp:Label ID="lblPrice" runat="server" Text='<%# Bind("Price") %>' />
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtPrice" runat="server" Text='<%# Bind("Price") %>' />
                </EditItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField>
                <ItemTemplate>
                    <asp:LinkButton ID="lnkEdit" runat="server" CommandName="Edit" 
                                    Text="✏️" ToolTip="Edit" 
                                    OnClientClick="return confirm('Are you sure you want to edit?');" 
                                    Style="font-size:18px; color:#007bff; text-decoration:none;" />
                    <asp:LinkButton ID="lnkDelete" runat="server" CommandName="Delete" 
                                    Text="🗑️" ToolTip="Delete" 
                                    OnClientClick="return confirm('Are you sure you want to delete?');" 
                                    Style="font-size:18px; color:#dc3545; text-decoration:none;" />
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:LinkButton ID="lnkUpdate" runat="server" CommandName="Update" 
                                    Text="✅ Update" ToolTip="Update" 
                                    Style="font-size:18px; color:#28a745; text-decoration:none;" />
                    <asp:LinkButton ID="lnkCancel" runat="server" CommandName="Cancel" 
                                    Text="❌ Cancel" ToolTip="Cancel" 
                                    Style="font-size:18px; color:#dc3545; text-decoration:none;" />
                </EditItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>

    <br />

    <!-- Section to Add New Item -->
    <div class="add-new-item-section">
        <h3>Add New Item</h3>
        <asp:Label ID="lblMessage" runat="server" CssClass="message" Visible="false"></asp:Label><br />

        <asp:TextBox ID="txtDay" runat="server" CssClass="form-control"></asp:TextBox>
        <asp:TextBox ID="txtFoodName" runat="server" CssClass="form-control"></asp:TextBox>
        <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control"></asp:TextBox><br />

        <script type="text/javascript">
            document.getElementById('<%=txtDay.ClientID%>').setAttribute('placeholder', 'Day (e.g., Monday)');
            document.getElementById('<%=txtFoodName.ClientID%>').setAttribute('placeholder', 'Food Name');
            document.getElementById('<%=txtPrice.ClientID%>').setAttribute('placeholder', 'Price');
        </script>

        <asp:Button ID="btnAddNew" runat="server" Text="Add New" OnClick="btnAddNew_Click" 
                    CssClass="btn btn-success" /><br />
    </div>

</asp:Content>
