package common.service;

import common.model.Medicine;
import common.model.Sale;
import common.model.SaleItem;
import common.model.UserDTO;
import common.model.Notification;

import java.rmi.Remote;
import java.rmi.RemoteException;
import java.util.List;

public interface PharmacyService extends Remote {

    // =====================================================
    // LOGIN
    // =====================================================

    UserDTO login(
            String username,
            String password
    ) throws RemoteException;


    // =====================================================
    // MEDICINE
    // =====================================================

    List<Medicine> getAllMedicines()
            throws RemoteException;

    List<Medicine> searchMedicine(
            String keyword
    ) throws RemoteException;

    Medicine getMedicineById(
            int id
    ) throws RemoteException;

    boolean addMedicine(
            Medicine medicine
    ) throws RemoteException;

    boolean updateMedicine(
            Medicine medicine
    ) throws RemoteException;

    boolean deleteMedicine(
            int id
    ) throws RemoteException;


    // =====================================================
    // NOTIFICATION
    // =====================================================

    boolean addNotification(
            Notification notification
    ) throws RemoteException;

    List<Notification> getAllNotifications()
            throws RemoteException;

    boolean clearNotifications()
            throws RemoteException;


    // =====================================================
    // DASHBOARD
    // =====================================================

    int getTotalMedicines()
            throws RemoteException;

    int getTotalStock()
            throws RemoteException;

    int getLowStock()
            throws RemoteException;


    // =====================================================
    // SALES
    // =====================================================

    /*
     * Creates ONE sale containing MANY medicines.
     */
    boolean addSale(
            Sale sale,
            List<SaleItem> items
    ) throws RemoteException;


    List<Sale> getAllSales()
            throws RemoteException;


    List<Sale> searchSales(
            String keyword
    ) throws RemoteException;


    Sale getSaleById(
            int id
    ) throws RemoteException;


    List<SaleItem> getSaleItems(
            int saleId
    ) throws RemoteException;
}