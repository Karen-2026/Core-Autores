error id: file://<HOME>/Documentos/Beca%20Java%20Skill%20Banco%20de%20Chile/Estudio%20SPRING/cores/Core%20Autores/autores/src/main/java/com/karen/autores/controladores/ControladorLibros.java:_empty_/Model#addAttribute#
file://<HOME>/Documentos/Beca%20Java%20Skill%20Banco%20de%20Chile/Estudio%20SPRING/cores/Core%20Autores/autores/src/main/java/com/karen/autores/controladores/ControladorLibros.java
empty definition using pc, found symbol in pc: _empty_/Model#addAttribute#
empty definition using semanticdb
empty definition using fallback
non-local guesses:

offset: 1400
uri: file://<HOME>/Documentos/Beca%20Java%20Skill%20Banco%20de%20Chile/Estudio%20SPRING/cores/Core%20Autores/autores/src/main/java/com/karen/autores/controladores/ControladorLibros.java
text:
```scala
package com.karen.autores.controladores;

import java.util.HashMap;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.karen.autores.models.listaDeLibros;


import java.util.Map;

@Controller
public class ControladorLibros {

  
    private static final Map<String, String> listaLibros = new HashMap<>();

    public ControladorLibros() {
        listaLibros.put("Odisea", "Homero");
        listaLibros.put("Don-Quijote-de-la-Mancha", "Miguel de Cervantes");
        listaLibros.put("El-Código-Da-Vinci", "Dan Brown");
        listaLibros.put("Alicia-en-el-país-de-las-maravillas", "Lewis Carroll");
        listaLibros.put("El-Hobbit", "J.R.R. Tolkien");
        listaLibros.put("El-alquimista", "Paulo Coelho");
    }

    @GetMapping("/libros")
    public String obtenerTodosLosLibros(Model model) {
        model.addAttribute("listaDeLibros", listaLibros);
        return "libros.jsp"; 
    }

    @GetMapping("/libros/{nombre}")
    public String obtenerInformacionDeLibro(@PathVariable("nombre") String nombre, Model model) {
        if (!listaLibros.containsKey(nombre)) {
            model.addAttribut@@e("mensajeError", "El libro no se encuentra en nuestra lista.");
        } else {
            model.addAttribute("libro", nombre);
            model.addAttribute("autor", listaLibros.get(nombre));
        }
        return "detalleLibro.jsp";
    }

    @GetMapping("/libros/formulario")
    public String formularioLibros() {
        return "formularioLibros.jsp";
    }

    @PostMapping("/procesa/libro")
    public String procesaLibro(@RequestParam String nombreLibro, @RequestParam String nombreAutor) {
        listaLibros.put(nombreLibro, nombreAutor);
        return "redirect:/libros";
    }
}

```


#### Short summary: 

empty definition using pc, found symbol in pc: _empty_/Model#addAttribute#