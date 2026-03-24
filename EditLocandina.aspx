<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="EditLocandina.aspx.vb" Inherits="ReteGenitoriDSA.WebSite.EditLocandina" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title></title>
</head>
<body bgcolor="#CCCCFF">
    <form id="form1" runat="server">
    <div>
        
       
       
       
       

        
        <asp:RangeValidator ID="RangeValidator1" runat="server" 
            ControlToValidate="idAnnoLocandina" ErrorMessage="Anno non valido" 
            MaximumValue="2099" MinimumValue="2013" SetFocusOnError="True" 
            ValidationGroup="1"></asp:RangeValidator>
        <asp:ValidationSummary ID="ValidationSummary1" runat="server" 
            ShowMessageBox="True" ValidationGroup="1" ShowSummary="False" />
        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
            ControlToValidate="idAnnoLocandina" ErrorMessage="Selezionare l'anno" 
            ValidationGroup="1"></asp:RequiredFieldValidator>
        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
            ControlToValidate="FileUpload1" ErrorMessage="Selezionare l'immagine" 
            ValidationGroup="1"></asp:RequiredFieldValidator>
        
       
       
        <asp:RangeValidator ID="RangeValidator2" runat="server" 
            ControlToValidate="idAnnoLocandina2" ErrorMessage="Anno non valido" 
            MaximumValue="2099" MinimumValue="2013" SetFocusOnError="True" 
            ValidationGroup="2"></asp:RangeValidator>
        <asp:ValidationSummary ID="ValidationSummary2" runat="server" 
            ShowMessageBox="True" ValidationGroup="2" ShowSummary="False" />
        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
            ControlToValidate="idAnnoLocandina2" ErrorMessage="Selezionare l'anno" 
            ValidationGroup="2"></asp:RequiredFieldValidator>
        <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
            ControlToValidate="FileUpload2" ErrorMessage="Selezionare il documento" 
            ValidationGroup="2"></asp:RequiredFieldValidator>

       
       

        
        
        <br />
    
  	    <a>
		    <img  id="imgPreview" class="imgLocandina"  src="" runat="server" alt=""
                        style="width: 301px; height: 262px; position: relative; left: 20%; top: -1px;"/>
        </a>

        <br />
        <br />
        <br />


        <table>
            <tr>
                <td colspan="5">
                    <asp:Label ID="Label1" runat="server" Text="Locandina Immagine" Font-Names="Tahoma" Font-Bold="True" ForeColor="Blue"></asp:Label>
                </td>
            </tr>
            <tr>
                <td>
                    <asp:FileUpload ID="FileUpload1" runat="server" Font-Names="Tahoma" />
                </td>
                <td>
                    <asp:Label ID="Label3" runat="server" Text="Validità:" Font-Names="Tahoma"></asp:Label>
                </td>
                <td>
                    <asp:DropDownList ID="idMeseLocandina" runat="server" Font-Names="Tahoma" >
                        <asp:ListItem Value="01">Gennaio</asp:ListItem>
                        <asp:ListItem Value="02">Febbraio</asp:ListItem>
                        <asp:ListItem Value="03">Marzo</asp:ListItem>
                        <asp:ListItem Value="04">Aprile</asp:ListItem>
                        <asp:ListItem Value="05">Maggio</asp:ListItem>
                        <asp:ListItem Value="06">Giugno</asp:ListItem>
                        <asp:ListItem Value="07">Luglio</asp:ListItem>
                        <asp:ListItem Value="08">Agosto</asp:ListItem>
                        <asp:ListItem Value="09">Settembre</asp:ListItem>
                        <asp:ListItem Value="10">Ottobre</asp:ListItem>
                        <asp:ListItem Value="11">Novembre</asp:ListItem>
                        <asp:ListItem Value="12">Dicembre</asp:ListItem>
                    </asp:DropDownList>
                </td>
                <td>
                    <asp:TextBox ID="idAnnoLocandina" runat="server" MaxLength="4" Width="43px">2013</asp:TextBox>
                </td>
                <td>
                    <asp:Button ID="buttonSalva" runat="server" BackColor="CornflowerBlue" 
                                BorderColor="Blue" Text="Allega" ValidationGroup="1" BorderStyle="Solid" 
                                            BorderWidth="1px"/>
                </td>
            </tr>
        </table>

        <br />

        <hr style="margin-bottom: 10px" />

 
         <table>
            <tr>
                <td colspan="5">
                    <asp:Label runat="server" Text="Locandina Pdf" Font-Names="Tahoma" Font-Bold="True" ForeColor="Blue"></asp:Label>
                </td>
            </tr>
            <tr>
                <td>
                    <asp:FileUpload ID="FileUpload2" runat="server" Font-Names="Tahoma" />
                </td>
                <td>
                    <asp:Label runat="server" Text="Validità:" Font-Names="Tahoma"></asp:Label>
                </td>
                <td>
                    <asp:DropDownList ID="idMeseLocandina2" runat="server" Font-Names="Tahoma" >
                        <asp:ListItem Value="01">Gennaio</asp:ListItem>
                        <asp:ListItem Value="02">Febbraio</asp:ListItem>
                        <asp:ListItem Value="03">Marzo</asp:ListItem>
                        <asp:ListItem Value="04">Aprile</asp:ListItem>
                        <asp:ListItem Value="05">Maggio</asp:ListItem>
                        <asp:ListItem Value="06">Giugno</asp:ListItem>
                        <asp:ListItem Value="07">Luglio</asp:ListItem>
                        <asp:ListItem Value="08">Agosto</asp:ListItem>
                        <asp:ListItem Value="09">Settembre</asp:ListItem>
                        <asp:ListItem Value="10">Ottobre</asp:ListItem>
                        <asp:ListItem Value="11">Novembre</asp:ListItem>
                        <asp:ListItem Value="12">Dicembre</asp:ListItem>
                    </asp:DropDownList>
                </td>
                <td>
                    <asp:TextBox ID="idAnnoLocandina2" runat="server" MaxLength="4" Width="43px">2013</asp:TextBox>
                </td>
                <td>
                    <asp:Button ID="buttonSalva2" runat="server" BackColor="CornflowerBlue" 
                                BorderColor="Blue" Text="Allega" ValidationGroup="2" BorderStyle="Solid" 
                                            BorderWidth="1px"/>
                </td>
            </tr>
        </table>



        <br />
    
    <hr />

    </div>
    </form>
</body>
</html>
