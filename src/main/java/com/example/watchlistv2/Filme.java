package com.example.watchlistv2;

public class Filme {

    private String titulo;
    private String tipo;
    private String genero;
    private int ano;
    private boolean assistido;
    private int avaliacao;

    public Filme(String titulo, String tipo, String genero, int ano) {
        this.titulo = titulo;
        this.tipo = tipo;
        this.genero = genero;
        this.ano = ano;
        this.assistido = false;
        this.avaliacao = 0;
    }

    public String getTitulo() {
        return titulo;
    }

    public String getTipo() {
        return tipo;
    }

    public String getGenero() {
        return genero;
    }

    public int getAno() {
        return ano;
    }

    public boolean isAssistido() {
        return assistido;
    }

    public int getAvaliacao() {
        return avaliacao;
    }

    public void setAssistido(boolean assistido) {
        this.assistido = assistido;
    }

    public void setAvaliacao(int avaliacao) {
        this.avaliacao = avaliacao;
    }
}
