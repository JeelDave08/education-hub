<%@ Page Language="C#" MasterPageFile="~/Admin/admin.master" AutoEventWireup="true" CodeFile="facility.aspx.cs" Inherits="Admin_facility" Title="Facility Management" %>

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

        .add-new-item-section input[type="text"],
        .add-new-item-section select {
            width: 100%;
            padding: 10px;
            margin: 8px 0;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size: 14px;
        }

        .add-new-item-section input[type="text"]:focus,
        .add-new-item-section select:focus {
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

            .add-new-item-section input[type="text"],
            .add-new-item-section select {
                padding: 8px;
            }

            .add-new-item-section button {
                font-size: 14px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <!-- GridView to display Facility items -->
    <asp:GridView ID="GridViewCanteen" runat="server" AutoGenerateColumns="False"
                  DataKeyNames="ID" CssClass="table table-striped"
                  OnRowEditing="GridViewCanteen_RowEditing"
                  OnRowUpdating="GridViewCanteen_RowUpdating"
                  OnRowCancelingEdit="GridViewCanteen_RowCancelingEdit"
                  OnRowDeleting="GridViewCanteen_RowDeleting">
        <Columns>
            <asp:TemplateField HeaderText="🏠 Facility" SortExpression="Facility">
                <ItemTemplate>
                    <asp:Label ID="lblFacility" runat="server" Text='<%# Bind("Facility") %>' />
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtFacility" runat="server" Text='<%# Bind("Facility") %>' />
                </EditItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="🌍 Location" SortExpression="Location">
                <ItemTemplate>
                    <asp:Label ID="lblLocation" runat="server" Text='<%# Bind("Location") %>' />
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtLocation" runat="server" Text='<%# Bind("Location") %>' />
                </EditItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="🔒 Availability" SortExpression="Availability">
                <ItemTemplate>
                    <asp:Label ID="lblAvailability" runat="server" Text='<%# Bind("Availability") %>' />
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:DropDownList ID="ddlAvailability" runat="server">
                        <asp:ListItem Value="1" Text="Available" ToolTip="This item is available" Style="color: green;" />
                        <asp:ListItem Value="0" Text="Unavailable" ToolTip="This item is unavailable" Style="color: red;" />
                    </asp:DropDownList>
                </EditItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField>
                <ItemTemplate>
                    <asp:LinkButton ID="lnkEdit" runat="server" CommandName="Edit" Text="✏️" ToolTip="Edit" />
                    <asp:LinkButton ID="lnkDelete" runat="server" CommandName="Delete" Text="🗑️" ToolTip="Delete" />
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:LinkButton ID="lnkUpdate" runat="server" CommandName="Update" Text="Update" ToolTip="Update" />
                    <asp:LinkButton ID="lnkCancel" runat="server" CommandName="Cancel" Text="Cancel" ToolTip="Cancel" />
                </EditItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>

    <br />

    <!-- Section to Add New Facility -->
    <div class="add-new-item-section">
        <h3>Add New Facility</h3>
        <asp:Label ID="lblMessage" runat="server" CssClass="message" Visible="false"></asp:Label><br />
        
        <asp:TextBox ID="txtFacility" runat="server" CssClass="form-control"></asp:TextBox>
        <asp:TextBox ID="txtLocation" runat="server" CssClass="form-control"></asp:TextBox>
        <asp:DropDownList ID="ddlAvailability" runat="server" CssClass="form-control">
            <asp:ListItem Value="1" Text="Available" />
            <asp:ListItem Value="0" Text="Unavailable" />
        </asp:DropDownList><br />

        <script type="text/javascript">
            document.getElementById('<%=txtFacility.ClientID%>').setAttribute('placeholder', 'Facility');
            document.getElementById('<%=txtLocation.ClientID%>').setAttribute('placeholder', 'Location');
        </script>

        <asp:Button ID="btnAddNew" runat="server" Text="Add New" OnClick="btnAddNew_Click" CssClass="btn btn-success" /><br />
    </div>

</asp:Content>
