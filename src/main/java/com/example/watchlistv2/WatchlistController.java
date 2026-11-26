package com.example.watchlistv2;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.ArrayList;
import java.util.List;

@Controller
public class WatchlistController {

    private final List<Filme> filmes = new ArrayList<>();

    // Página inicial
    @GetMapping("/")
    public String inicio(Model model) {
        model.addAttribute("total", filmes.size());
        return "index";
    }

    // Minha lista
    @GetMapping("/filmes")
    public String listarFilmes(Model model) {
        model.addAttribute("filmes", filmes);
        return "lista";
    }

    // Formulário de cadastro
    @GetMapping("/filmes/novo")
    public String novoFilme() {
        return "formulario";
    }

    // Cadastrar filme ou série
    @PostMapping("/filmes")
    public String adicionarFilme(
            @RequestParam String titulo,
            @RequestParam String tipo,
            @RequestParam String genero,
            @RequestParam int ano) {

        filmes.add(new Filme(titulo, tipo, genero, ano));

        return "redirect:/filmes";
    }

    // Página de títulos assistidos
    @GetMapping("/assistidos")
    public String listarAssistidos(Model model) {
        model.addAttribute("filmes", filmes);
        return "assistidos";
    }

    // Marcar título como assistido
    @PostMapping("/filmes/{indice}/assistido")
    public String marcarAssistido(@PathVariable int indice) {

        if (indice >= 0 && indice < filmes.size()) {
            filmes.get(indice).setAssistido(true);
        }

        return "redirect:/filmes";
    }

    // Avaliar título
    @PostMapping("/filmes/{indice}/avaliar")
    public String avaliarFilme(
            @PathVariable int indice,
            @RequestParam int avaliacao) {

        if (indice >= 0 && indice < filmes.size()
                && avaliacao >= 0 && avaliacao <= 5) {

            filmes.get(indice).setAvaliacao(avaliacao);
        }

        return "redirect:/assistidos";
    }
}
