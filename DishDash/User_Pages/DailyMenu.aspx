<%@ Page Title="" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="DailyMenu.aspx.cs" Inherits="DishDash.DailyMenu" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">

    .daily-meal-card {
        width: 100%;
        background-color: #ffffff;
        border-radius: 15px;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
        margin-bottom: 30px;
        padding: 25px;
        transition: transform 0.3s ease;
    }

    .daily-meal-card:hover {
        transform: translateY(-5px);
    }

    .daily-meal-title {
        font-size: 24px;
        font-weight: 800;
        color: #ff4757;
        text-align: center;
        border-bottom: 2px solid #f1f2f6;
        padding-bottom: 15px;
        margin-bottom: 20px;
        text-transform: uppercase;
        letter-spacing: 1px;
    }

    .daily-meal-text {
        font-size: 15px;
        line-height: 1.6;
        margin-bottom: 20px;
        padding: 10px;
        background-color: #f8f9fa;
        border-radius: 8px;
    }

    .daily-meal-text strong { 
        display: block;
        margin-bottom: 5px;
        font-size: 16px;
    }

    .daily-meal-img {
        width: 100%;
        max-height: 400px;
        object-fit: cover;
        border-radius: 12px;
        margin: 15px 0;
        box-shadow: 0 5px 15px rgba(0,0,0,0.1);
    }

    .meal-footer {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-top: 20px;
        padding-top: 15px;
        border-top: 1px dashed #dcdde1;
        font-size: 14px;
        color: #747d8c;
    }

    .meal-footer strong {
        color: #2f3542;
    }
</style>
</asp:Content>

<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">
    
    <asp:DataList ID="DataList2" runat="server" Width="100%">
        <ItemTemplate>
            
            <div class="daily-meal-card">
                <div class="daily-meal-title">
                    DAILY MENU : <asp:Label ID="Label9" runat="server" Text='<%# Eval("MealName") %>'></asp:Label>
                </div>

                <div class="daily-meal-text">
                    <strong>INGREDIENTS:</strong> <br />
                    <asp:Label ID="Label4" runat="server" Text='<%# Eval("MealIngredients") %>'></asp:Label>
                </div>

                <div class="daily-meal-text">
                    <strong>INSTRUCTIONS:</strong> <br />
                    <asp:Label ID="Label5" runat="server" Text='<%# Eval("MealInstructions") %>'></asp:Label>
                </div>

                <asp:Image ID="Image1" runat="server" CssClass="daily-meal-img" ImageUrl='<%# Eval("MealImage") %>' />

                <div class="meal-footer">
                    <span><strong>SCORE:</strong> <asp:Label ID="Label7" runat="server" Text='<%# Eval("MealScore") %>'></asp:Label></span>
                    <span><strong>DATE:</strong> <asp:Label ID="Label8" runat="server" Text='<%# Eval("MealDate", "{0:dd.MM.yyyy}") %>'></asp:Label></span>
                </div>
            </div>

        </ItemTemplate>
    </asp:DataList>

</asp:Content>