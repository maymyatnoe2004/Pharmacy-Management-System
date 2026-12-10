package server;

import common.service.PharmacyService;
import java.rmi.registry.LocateRegistry;
import java.rmi.registry.Registry;

public class PharmacyServer {

    private static final int PORT = 1099;

    // Computer 1 (RMI Server) IP Address
    private static final String SERVER_IP = System.getenv().getOrDefault("PHARMACY_RMI_HOST", "127.0.0.1");

    public static void main(String[] args) {

        try {

            // Tell RMI clients to connect to this server IP
            System.setProperty(
                    "java.rmi.server.hostname",
                    SERVER_IP
            );

            Registry registry;

            try {

                // Try to connect to existing RMI Registry
                registry = LocateRegistry.getRegistry(
                        "localhost",
                        PORT
                );

                // Test Registry
                registry.list();

                System.out.println(
                        "Using existing RMI Registry on port "
                        + PORT
                );

            } catch (Exception e) {

                // Create new RMI Registry
                registry = LocateRegistry.createRegistry(PORT);

                System.out.println(
                        "Created new RMI Registry on port "
                        + PORT
                );
            }

            // Create Pharmacy Service
            PharmacyService service =
                    new PharmacyServiceImpl();

            // Register the service
            registry.rebind(
                    "PharmacyService",
                    service
            );

            System.out.println();
            System.out.println(
                    "========================================"
            );
            System.out.println(
                    "       PHARMACY RMI SERVER STARTED"
            );
            System.out.println(
                    "========================================"
            );
            System.out.println(
                    "Server IP : " + SERVER_IP
            );
            System.out.println(
                    "RMI Port  : " + PORT
            );
            System.out.println(
                    "Service   : PharmacyService"
            );
            System.out.println(
                    "Status    : RUNNING"
            );
            System.out.println(
                    "========================================"
            );
            System.out.println();

        } catch (Exception e) {

            System.out.println();
            System.out.println(
                    "========================================"
            );
            System.out.println(
                    "          RMI SERVER ERROR"
            );
            System.out.println(
                    "========================================"
            );

            e.printStackTrace();
        }
    }
}
