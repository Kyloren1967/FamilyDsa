Public Class EditLocandina
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not Me.IsPostBack Then
            idAnnoLocandina.Text = Today.Year
            idAnnoLocandina2.Text = Today.Year
            idMeseLocandina.SelectedValue = Today.Month.ToString.PadLeft(2, "0")
            idMeseLocandina2.SelectedValue = Today.Month.ToString.PadLeft(2, "0")
        End If
    End Sub

    Private Sub buttonSalva_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles buttonSalva.Click

        Dim file = "Images/Locandine/Locandina " & idAnnoLocandina.Text & " " & idMeseLocandina.SelectedValue & ".bmp"
        FileUpload1.SaveAs(MapPath(file))
        Me.imgPreview.Src = file

    End Sub

    Private Sub buttonSalva2_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles buttonSalva2.Click
        Dim file = "Documenti/HomePage/Locandine/Locandina " & idAnnoLocandina2.Text & " " & idMeseLocandina2.SelectedValue & ".pdf"
        FileUpload2.SaveAs(MapPath(file))
    End Sub
End Class