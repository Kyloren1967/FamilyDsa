<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Explorer.aspx.vb" Inherits="ReteGenitoriDSA.WebSite.Explorer" EnableSessionState="False" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <asp:TreeView ID="TreeView1" runat="server" ImageSet="XPFileExplorer" 
            ShowCheckBoxes="Leaf" ShowLines="True">
        </asp:TreeView>
        </div>

    <asp:Panel ID="PanelAdmin" runat="server" Visible="False" Height="193px" 
        Width="433px">
       
        <asp:Table ID="TblDocum" runat="server" Width="85px" Font-Names="Tahoma" ForeColor="Blue" Height="78px">
            <asp:TableRow runat="server">
                <asp:TableCell runat="server" HorizontalAlign="Right" VerticalAlign="Top"><asp:FileUpload ID="FileUpload1" runat="server" /></asp:TableCell>
                <asp:TableCell runat="server"><asp:Button ID="buttonSalva" runat="server" Text="Allega" BackColor="CornflowerBlue" BorderColor="Blue"/></asp:TableCell>
            </asp:TableRow>
            
            <asp:TableRow runat="server">
                <asp:TableCell runat="server"><asp:TextBox ID="TextBox1" runat="server"></asp:TextBox></asp:TableCell>
                <asp:TableCell runat="server"><asp:Button ID="CreaCartellaButton" runat="server" Text="Crea cartella" BackColor="CornflowerBlue" BorderColor="Blue" Width="120px" /></asp:TableCell>
            </asp:TableRow>
            <asp:TableRow runat="server">
                <asp:TableCell runat="server"><asp:TextBox ID="TextBox2" runat="server"></asp:TextBox></asp:TableCell>
                <asp:TableCell runat="server"><asp:Button ID="RinominaCartellaButton" runat="server" Text="Rinomina cartella" BackColor="CornflowerBlue" Width="120px" BorderColor="Blue"/></asp:TableCell>
            </asp:TableRow>
            <asp:TableRow runat="server">
                <asp:TableCell runat="server"><asp:TextBox ID="TextBox3" runat="server"></asp:TextBox></asp:TableCell>
                <asp:TableCell runat="server"><asp:Button ID="btAnteprimaLocandina" runat="server" Text="Locandina" BackColor="CornflowerBlue" Width="120px" BorderColor="Blue"/></asp:TableCell>
            </asp:TableRow>
            <asp:TableRow runat="server">
                <asp:TableCell runat="server"><asp:TextBox ID="TextBox4" runat="server"></asp:TextBox></asp:TableCell>
                <asp:TableCell runat="server"><asp:Button ID="btAnteprimaBacheca" runat="server" Text="Bacheca" BackColor="CornflowerBlue" BorderColor="Blue" Width="120px"/></asp:TableCell>
            </asp:TableRow>
            <asp:TableRow ID="TableRow1" runat="server">
                <asp:TableCell ID="TableCell1" runat="server"><asp:ImageButton id="buttonCancella" runat="server"
                                                                AlternateText="Cancella Selezionati"
                                                                ImageAlign="left" 
                                                                style="background-color: transparent;" 
                                                                ImageUrl="Images/trash1.jpg"/></asp:TableCell>
            </asp:TableRow>
        </asp:Table>
         
    </asp:Panel>
   

    </form>
</body>
</html>
