<%@ Page Language="C#" MasterPageFile="~/client/client.master" AutoEventWireup="true" CodeFile="online.aspx.cs" Inherits="client_online" Title="Online Admission Form" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Main Section for Online Admission Form -->
    <div class="admission-form-container" style="padding: 20px; background-color: #ffffff; margin-top: 20px; max-width: 800px; margin-left: auto; margin-right: auto;">
        <h2 style="text-align: center; color: #5E1D77;">Online Admission Form</h2>

        <!-- Table layout for the form fields -->
        <table style="width: 100%; border-spacing: 20px; border-collapse: separate;">
            <tr>
                <td style="text-align: left; padding-right: 10px; vertical-align: middle;">
                    <label for="txtName" style="font-size: 18px;">
                        <i class="fa fa-user" aria-hidden="true"></i> Full Name:
                    </label>
                </td>
                <td>
                    <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Enter your full name" required="true" style="background-color: #ffffff;"></asp:TextBox>
                </td>
            </tr>

            <tr>
                <td style="text-align: left; padding-right: 10px; vertical-align: middle;">
                    <label for="txtEmail" style="font-size: 18px;">
                        <i class="fa fa-envelope" aria-hidden="true"></i> Email Address:
                    </label>
                </td>
                <td>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Enter your email address" required="true" style="background-color: #ffffff;"></asp:TextBox>
                </td>
            </tr>

            <tr>
                <td style="text-align: left; padding-right: 10px; vertical-align: middle;">
                    <label for="txtPhone" style="font-size: 18px;">
                        <i class="fa fa-phone" aria-hidden="true"></i> Phone Number:
                    </label>
                </td>
                <td>
                    <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="Enter your phone number" required="true" style="background-color: #ffffff;"></asp:TextBox>
                </td>
            </tr>

            <tr>
                <td style="text-align: left; padding-right: 10px; vertical-align: middle;">
                    <label for="ddlCourse" style="font-size: 18px;">
                        <i class="fa fa-book" aria-hidden="true"></i> Select Course:
                    </label>
                </td>
                <td>
                    <asp:DropDownList ID="ddlCourse" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlCourse_SelectedIndexChanged" AutoPostBack="true">
                        <asp:ListItem Text="Select Course" Value="0" />
                        <asp:ListItem Text="BCA" Value="BCA" />
                        <asp:ListItem Text="BCOM" Value="BCOM" />
                        <asp:ListItem Text="BBA" Value="BBA" />
                        <asp:ListItem Text="BA" Value="BA" />
                    </asp:DropDownList>
                </td>
            </tr>

            <tr>
                <td style="text-align: left; padding-right: 10px; vertical-align: middle;">
                    <label for="txtFees" style="font-size: 18px;">
                        <i class="fa fa-money" aria-hidden="true"></i> Fees:
                    </label>
                </td>
                <td>
                    <asp:TextBox ID="txtFees" runat="server" CssClass="form-control" placeholder="Fees will be displayed here" ReadOnly="true" style="background-color: #ffffff;"></asp:TextBox>
                </td>
            </tr>

            <tr>
                <td style="text-align: left; padding-right: 10px; vertical-align: middle;">
                    <label for="txtAddress" style="font-size: 18px;">
                        <i class="fa fa-home" aria-hidden="true"></i> Address:
                    </label>
                </td>
                <td>
                    <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" placeholder="Enter your address" required="true" style="background-color: #ffffff;"></asp:TextBox>
                </td>
            </tr>
        </table>

        <!-- Submit Button -->
        <div class="form-group" style="text-align: center; margin-top: 20px;">
            <asp:Button ID="btnSubmit" runat="server" CssClass="btn btn-primary" Text="Submit" OnClick="btnSubmit_Click" />
        </div>
    </div>
</asp:Content>
