package rmi.client;

import common.service.PharmacyService;

import java.rmi.registry.LocateRegistry;
import java.rmi.registry.Registry;

public class RMIClient {

    private static PharmacyService service;

    // Computer 1 RMI Server IP
    private static final String HOST = System.getenv().getOrDefault("PHARMACY_RMI_HOST", "127.0.0.1");

    // RMI Registry Port
    private static final int PORT = 1099;

    private RMIClient() {
    }

    public static synchronized PharmacyService getService()
            throws Exception {

        if (service == null) {

            Registry registry =
                    LocateRegistry.getRegistry(
                            HOST,
                            PORT
                    );

            service =
                    (PharmacyService) registry.lookup(
                            "PharmacyService"
                    );
        }

        return service;
    }

    public static synchronized void reset() {
        service = null;
    }
}