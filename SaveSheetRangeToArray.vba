Sub SaveSheetRangeToArray()
    ' Declaração de variáveis
    Dim dados As Variant
    Dim intervalo As Range
    Dim i As Long, j As Long
    Dim conteudoArquivo As String
    Dim nomeArquivo As String
    Dim caminhoArquivo As String
    
    On Error GoTo ErrorHandler
    
    ' Define o intervalo de dados (ajuste conforme necessário)
    ' Neste exemplo, usaremos o intervalo A1:C10 da planilha ativa
    Set intervalo = ActiveSheet.Range("A1:C10")
    
    ' Carrega os dados do intervalo para o array
    dados = intervalo.Value
    
    ' Cria conteúdo para o arquivo de texto
    conteudoArquivo = ""
    For i = 1 To UBound(dados, 1)  ' Linhas
        For j = 1 To UBound(dados, 2)  ' Colunas
            conteudoArquivo = conteudoArquivo & dados(i, j) & vbTab
        Next j
        conteudoArquivo = conteudoArquivo & vbCrLf
    Next i
    
    ' Gera um nome de arquivo aleatório usando data/hora e número aleatório
    Randomize
    nomeArquivo = "Dados_" & Format(Now, "yyyymmdd_hhmmss") & "_" & Int(Rnd() * 10000) & ".csv"
    caminhoArquivo = Environ("TEMP") & "\" & nomeArquivo  ' Salva na pasta temporária
    
    ' Salva o conteúdo no arquivo
    Open caminhoArquivo For Output As #1
    Print #1, conteudoArquivo
    Close #1
    
    ' Mensagem de confirmação
    MsgBox "Dados salvos com sucesso em: " & caminhoArquivo
    Exit Sub

ErrorHandler:
    MsgBox "Ocorreu um erro: " & Err.Description
End Sub