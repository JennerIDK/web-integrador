package com.example.demo.Controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestParam;

import com.example.demo.model.Producto;
import com.example.demo.service.ProductService;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

@Controller
public class MiControlador {

    @Autowired
    private ProductService productService;
    
    // --- Login ---
    @GetMapping("/login")
    public String mostrarLogin() {
        return "login";
    }

    @PostMapping("/login")
    public String procesarLogin(@RequestParam("username") String username, 
                                @RequestParam("password") String password, 
                                Model model) {
        System.out.println("Usuario: " + username);
        System.out.println("Contraseña: " + password);
        return "redirect:/dashboard";
    }
    
    // --- Dashboard ---
    @GetMapping("/")
    public String redirectToLogin() {
        return "redirect:/login";
    }

    @GetMapping("/dashboard")
    public String mostrarDashboard() {
        return "dashboard";
    }

    // --- Catálogo ---
    @GetMapping("/catalogo")
    public String mostrarCatalogo() {
        return "catalogo";
    }
    // --- Salidas ---
    @GetMapping("/salidas")
    public String mostrarSalidas() {
        return "salidas";
    }

    // --- Lista de Productos ---
    @GetMapping("/lista-productos")
    public String mostrarListaProductos(Model model) {
        List<Producto> listaProducto= productService.listProduct();
        model.addAttribute("miListaProducto", listaProducto);
        return "lista-productos";

    }
    // --- Lista de Productos ---
    @GetMapping("/buscar-productos")
    public String buscarProductos(@RequestParam("query") String query,Model model) {
        Producto buscarProducto= productService.buscarProducto(query);
        model.addAttribute("miProducto", buscarProducto);
        return "lista-productos";

    }
    // --- Publicidad ---
    @GetMapping("/publicidad")
    public String mostrarPublicidad() {
        return "publicidad";
    }
    //
    // --- Redes Sociales ---
    @GetMapping("/redes-sociales")
    public String mostrarRedesSociales() {
        return "redes-sociales";
    }

    // --- Gestión de Usuarios ---
    @GetMapping("/gestion-usuarios")
    public String mostrarGestionUsuarios() {
        return "gestion-usuarios";
    }

    // --- Métricas ---
    @GetMapping("/metricas")
    public String mostrarMetricas() {
        return "metricas";
    }

    // --- Contacto ---
    @GetMapping("/contacto")
    public String mostrarContacto() {
        return "contacto";
    }

    @GetMapping("/direccion")
    public String mostrarDireccion() {
        return "direccion";
    }


    @PostMapping("/contacto")
    public String procesarContacto(@RequestParam("name") String name,
                                   @RequestParam("email") String email,
                                   @RequestParam("subject") String subject,
                                   @RequestParam("message") String message,
                                   Model model) {
        // Aquí podrías guardar los datos en DB o enviarlos por email
        System.out.println("Nuevo mensaje de contacto:");
        System.out.println("Nombre: " + name);
        System.out.println("Email: " + email);
        System.out.println("Asunto: " + subject);
        System.out.println("Mensaje: " + message);

        // Mandamos un atributo para mostrar mensaje de éxito en la vista
        model.addAttribute("successMessage", "¡Mensaje enviado correctamente!");
        return "contacto"; // recarga la página de contacto
    }

    // --- Configuración ---
    @GetMapping("/configuracion")
    public String mostrarConfiguracion() {
        return "configuracion";
    }

    @PostMapping("/configuracion")
    public String procesarConfiguracion(@RequestParam("nombreEmpresa") String nombreEmpresa,
                                        @RequestParam("emailEmpresa") String emailEmpresa,
                                        @RequestParam("telefono") String telefono,
                                        @RequestParam("direccion") String direccion,
                                        Model model) {
        // Aquí podrías guardar la configuración en la DB
        System.out.println("Configuración actualizada:");
        System.out.println("Nombre Empresa: " + nombreEmpresa);
        System.out.println("Email: " + emailEmpresa);
        System.out.println("Teléfono: " + telefono);
        System.out.println("Dirección: " + direccion);

        model.addAttribute("successMessage", "¡Configuración actualizada con éxito!");
        return "configuracion";
    }
}
