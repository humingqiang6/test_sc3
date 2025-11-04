#!/usr/bin/perl
use strict;
use warnings;

# Texto de exemplo
my $texto = "Este é um exemplo de texto para contar palavras. Este texto contém várias palavras repetidas e outras diferentes. A contagem de palavras é importante para análise de texto.";

# Hash para armazenar a contagem de palavras
my %contagem_palavras;

# Remover pontuação e converter para minúsculas
$texto =~ s/[[:punct:]]//g;
$texto = lc($texto);

# Separar palavras e contar
my @palavras = split(/\s+/, $texto);
foreach my $palavra (@palavras) {
    next if $palavra eq '';  # Ignorar strings vazias
    $contagem_palavras{$palavra}++;
}

# Gerar nome aleatório para o arquivo
my @caracteres = ('a'..'z', 'A'..'Z', '0'..'9');
my $nome_arquivo = "contagem_palavras_";
for (1..8) {
    $nome_arquivo .= $caracteres[rand @caracteres];
}
$nome_arquivo .= ".txt";

# Abrir arquivo para escrita
open(my $fh, '>', $nome_arquivo) or die "Não foi possível abrir o arquivo '$nome_arquivo': $!";

# Escrever resultados no arquivo
print $fh "Contagem de palavras:\n";
print $fh "-" x 20 . "\n";
foreach my $palavra (sort keys %contagem_palavras) {
    print $fh "$palavra: $contagem_palavras{$palavra}\n";
}
close($fh);

print "Contagem de palavras salva em: $nome_arquivo\n";
print "Conteúdo do arquivo:\n";
system("cat", $nome_arquivo);