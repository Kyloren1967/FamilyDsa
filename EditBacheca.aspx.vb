Public Class EditBacheca
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not Me.IsPostBack Then
            idAnnoBacheca.Text = Today.Year
            idAnnoBacheca2.Text = Today.Year
            idMeseBacheca.SelectedValue = Today.Month.ToString.PadLeft(2, "0")
            idMeseBacheca2.SelectedValue = Today.Month.ToString.PadLeft(2, "0")
        End If
    End Sub

    Private Sub buttonSalva_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles buttonSalva.Click

        Dim file = "Images/Bacheca/Bacheca " & idAnnoBacheca.Text & " " & idMeseBacheca.SelectedValue & ".bmp"
        FileUpload1.SaveAs(MapPath(file))
        Me.imgPreview.Src = file

    End Sub

    Private Sub buttonSalva2_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles buttonSalva2.Click
        Dim file = "Documenti/HomePage/Bacheca/Bacheca " & idAnnoBacheca2.Text & " " & idMeseBacheca2.SelectedValue & ".pdf"
        FileUpload2.SaveAs(MapPath(file))
    End Sub
End Class