<%@ Page Title="Suggest a Recipe - DishDash" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="SuggestRecipe.aspx.cs" Inherits="DishDash.SuggestRecipe" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .modern-table {
            width: 100%;
            background-color: #ffffff;
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.05);
            margin-top: 15px;
            border-collapse: separate;
            border-spacing: 0 10px;
        }

        .form-header {
            font-size: 26px;
            font-weight: 800;
            color: #ff4757; 
            text-align: center;
            padding-bottom: 25px;
            text-transform: uppercase;
            letter-spacing: 1.5px;
        }

        .label-column {
            text-align: right;
            font-weight: 700;
            color: #2f3542;
            padding-right: 20px;
            width: 30%;
            font-size: 13px;
            text-transform: uppercase;
        }

        .input-column {
            padding-bottom: 5px;
            text-align: left;
        }

        .modern-input {
            width: 90%;
            padding: 12px 18px;
            border: 2px solid #f1f2f6;
            border-radius: 12px;
            font-family: 'Poppins', sans-serif;
            font-size: 14px;
            color: #57606f;
            transition: all 0.3s ease;
            background-color: #f8f9fa;
        }

        .modern-input:focus {
            border-color: #ff4757;
            background-color: #ffffff;
            outline: none;
            box-shadow: 0 5px 15px rgba(255, 71, 87, 0.1);
        }

        input[type="file"].modern-input {
            padding: 8px;
            font-size: 12px;
        }

        .btn-submit {
            background: linear-gradient(135deg, #ff6b6b, #ff4757);
            color: white;
            font-weight: 700;
            padding: 15px 40px;
            border: none;
            border-radius: 30px;
            cursor: pointer;
            transition: all 0.3s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            font-size: 15px;
            letter-spacing: 1px;
            box-shadow: 0 8px 20px rgba(255, 71, 87, 0.3);
            text-transform: uppercase;
        }

        .btn-submit:hover {
            transform: translateY(-4px) scale(1.02);
            box-shadow: 0 12px 25px rgba(255, 71, 87, 0.4);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="modern-table">
        <tr>
            <td colspan="2" class="form-header">Suggest A Recipe</td>
        </tr>
        <tr>
            <td class="label-column">Recipe Name:</td>
            <td class="input-column">
                <asp:TextBox ID="TxtRecipeName" runat="server" CssClass="modern-input" placeholder="e.g. Spicy Italian Pasta"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="label-column">Category:</td>
            <td class="input-column">
                <asp:DropDownList ID="DdlCategories" runat="server" CssClass="modern-input"></asp:DropDownList>
            </td>
        </tr>
        <tr>
            <td class="label-column">Ingredients:</td>
            <td class="input-column">
                <asp:TextBox ID="TxtIngredients" runat="server" Height="100px" TextMode="MultiLine" CssClass="modern-input" placeholder="List your ingredients here..."></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="label-column">Instructions:</td>
            <td class="input-column">
                <asp:TextBox ID="TxtInstructions" runat="server" Height="180px" TextMode="MultiLine" CssClass="modern-input" placeholder="How do we cook this?"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="label-column">Recipe Photo:</td>
            <td class="input-column">
                <asp:FileUpload ID="FuRecipeImage" runat="server" CssClass="modern-input" />
            </td>
        </tr>
        <tr>
            <td class="label-column">Your Name:</td>
            <td class="input-column">
                <asp:TextBox ID="TxtAuthor" runat="server" CssClass="modern-input" placeholder="Who is the chef?"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="label-column">E-Mail Address:</td>
            <td class="input-column">
                <asp:TextBox ID="TxtEmail" runat="server" TextMode="Email" CssClass="modern-input" placeholder="chef@example.com"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td class="input-column" style="padding-top: 20px;">
                <asp:Button ID="BtnSuggestRecipe" runat="server" Text="SUBMIT RECIPE" CssClass="btn-submit" OnClick="BtnSuggestRecipe_Click" />
            </td>
        </tr>
    </table>
</asp:Content>