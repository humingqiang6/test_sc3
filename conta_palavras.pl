#!/usr/bin/perl
use strict;
use warnings;
use autodie;

# Texto de exemplo para contar palavras
my $texto = "Este é um exemplo de texto para contar palavras. Este texto contém várias palavras repetidas e únicas. Vamos contar cada palavra no texto.";

# Hash para armazenar contagem de palavras
my %contagem_palavras;

# Remover pontuação e converter para minúsculas
$texto =~ s/[[:punct:]]/ /g;
$texto = lc($texto);

# Dividir o texto em palavras
my @palavras = split(/\s+/, $texto);

# Contar cada palavra
foreach my $palavra (@palavras) {
    if ($palavra) {  # Verificar se a palavra não é vazia
        $contagem_palavras{$palavra}++;
    }
}

# Gerar nome de arquivo aleatório
my $nome_arquivo = "contagem_palavras_" . int(rand(10000)) . ".txt";

# Abrir arquivo para escrita
open(my $fh, '>', $nome_arquivo);

# Escrever resultados no arquivo
print $fh "Contagem de palavras:\n";
foreach my $palavra (sort keys %contagem_palavras) {
    print $fh "$palavra: $contagem_palavras{$palavra}\n";
}

close($fh);

print "Contagem de palavras salva em: $nome_arquivo\n";