package edu.novalearn.app;

import java.util.Scanner;
import edu.novalearn.dao.AlumnoDAO;
import edu.novalearn.modelo.Alumno;

public class Main {
    public static void main(String[] args) {
        System.out.println("===== Sistema NovaLearn (Prototipo) =====");
        Scanner sc = new Scanner(System.in);
        AlumnoDAO alumnoDAO = new AlumnoDAO();

        while (true) {
            System.out.println("1) Listar alumnos");
            System.out.println("2) Crear alumno");
            System.out.println("3) Salir");
            System.out.print("Opción: ");
            int op = -1;
            try { op = Integer.parseInt(sc.nextLine()); } catch (Exception ignored) {}

            if (op == 1) {
                alumnoDAO.listarAlumnos().forEach(a ->
                    System.out.println(a.getIdAlumno() + " - " + a.getApellido() + ", " + a.getNombre())
                );
            } else if (op == 2) {
                System.out.print("Nombre: "); String nombre = sc.nextLine();
                System.out.print("Apellido: "); String apellido = sc.nextLine();
                System.out.print("DNI: "); String dni = sc.nextLine();
                System.out.print("Email: "); String email = sc.nextLine();
                System.out.print("Teléfono: "); String tel = sc.nextLine();
                Alumno a = new Alumno(0, nombre, apellido, dni, email, tel);
                alumnoDAO.insertarAlumno(a);
            } else if (op == 3) {
                System.out.println("Saliendo...");
                break;
            } else {
                System.out.println("Opción inválida.");
            }
        }
        sc.close();
    }
}