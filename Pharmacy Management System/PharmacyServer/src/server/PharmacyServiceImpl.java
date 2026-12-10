package server;

import common.service.PharmacyService;
import common.model.Medicine;
import common.model.Sale;
import common.model.SaleItem;
import common.model.UserDTO;
import common.model.Notification;

import java.rmi.RemoteException;
import java.rmi.server.UnicastRemoteObject;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

import java.util.ArrayList;
import java.util.List;

/**
 * Implementation class for PharmacyService.
 *
 * This class handles login, medicine management,
 * notifications, dashboard information and sales.
 */
public class PharmacyServiceImpl
        extends UnicastRemoteObject
        implements PharmacyService {

    private static final long serialVersionUID = 1L;

    /**
     * Creates a new PharmacyServiceImpl object.
     *
     * @throws RemoteException if RMI initialization fails
     */
    public PharmacyServiceImpl() throws RemoteException {
        super();
    }

    // =====================================================
    // LOGIN
    // =====================================================

    /**
     * Authenticates a user.
     *
     * @param username username
     * @param password password
     * @return UserDTO if login is successful, otherwise null
     * @throws RemoteException if a database error occurs
     */
    @Override
    public UserDTO login(
            String username,
            String password)
            throws RemoteException {

        String sql =
                "SELECT id, username, role " +
                "FROM users " +
                "WHERE username = ? AND password = ?";

        try (Connection con =
                     DBConnection.getConnection();
             PreparedStatement ps =
                     con.prepareStatement(sql)) {

            ps.setString(1, username);
            ps.setString(2, password);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    UserDTO user = new UserDTO();

                    user.setId(
                            rs.getInt("id")
                    );

                    user.setUsername(
                            rs.getString("username")
                    );

                    user.setRole(
                            rs.getString("role")
                    );

                    return user;
                }
            }

        } catch (Exception e) {

            e.printStackTrace();

            throw new RemoteException(
                    "Database login error",
                    e
            );
        }

        return null;
    }

    // =====================================================
    // GET ALL MEDICINES
    // =====================================================

    /**
     * Retrieves all medicines.
     *
     * @return list of medicines
     * @throws RemoteException if a database error occurs
     */
    @Override
    public List<Medicine> getAllMedicines()
            throws RemoteException {

        List<Medicine> list =
                new ArrayList<>();

        String sql =
                "SELECT id, name, generic_name, form, " +
                "quantity, price, expiry_date " +
                "FROM medicines " +
                "ORDER BY id ASC";

        try (Connection con =
                     DBConnection.getConnection();
             PreparedStatement ps =
                     con.prepareStatement(sql);
             ResultSet rs =
                     ps.executeQuery()) {

            while (rs.next()) {

                Medicine medicine =
                        new Medicine();

                medicine.setId(
                        rs.getInt("id")
                );

                medicine.setName(
                        rs.getString("name")
                );

                medicine.setGenericName(
                        rs.getString("generic_name")
                );

                medicine.setCategory(
                        rs.getString("form")
                );

                medicine.setQuantity(
                        rs.getInt("quantity")
                );

                medicine.setPrice(
                        rs.getDouble("price")
                );

                medicine.setExpiryDate(
                        rs.getDate("expiry_date")
                );

                list.add(medicine);
            }

        } catch (Exception e) {

            e.printStackTrace();

            throw new RemoteException(
                    "Cannot load medicines",
                    e
            );
        }

        return list;
    }

    // =====================================================
    // SEARCH MEDICINE
    // =====================================================

    /**
     * Searches medicines by name, generic name or form.
     *
     * @param keyword search keyword
     * @return matching medicines
     * @throws RemoteException if a database error occurs
     */
    @Override
    public List<Medicine> searchMedicine(
            String keyword)
            throws RemoteException {

        List<Medicine> list =
                new ArrayList<>();

        String sql =
                "SELECT id, name, generic_name, form, " +
                "quantity, price, expiry_date " +
                "FROM medicines " +
                "WHERE name LIKE ? " +
                "OR generic_name LIKE ? " +
                "OR form LIKE ? " +
                "ORDER BY id ASC";

        try (Connection con =
                     DBConnection.getConnection();
             PreparedStatement ps =
                     con.prepareStatement(sql)) {

            String search =
                    "%" + keyword + "%";

            ps.setString(1, search);
            ps.setString(2, search);
            ps.setString(3, search);

            try (ResultSet rs =
                         ps.executeQuery()) {

                while (rs.next()) {

                    Medicine medicine =
                            new Medicine();

                    medicine.setId(
                            rs.getInt("id")
                    );

                    medicine.setName(
                            rs.getString("name")
                    );

                    medicine.setGenericName(
                            rs.getString("generic_name")
                    );

                    medicine.setCategory(
                            rs.getString("form")
                    );

                    medicine.setQuantity(
                            rs.getInt("quantity")
                    );

                    medicine.setPrice(
                            rs.getDouble("price")
                    );

                    medicine.setExpiryDate(
                            rs.getDate("expiry_date")
                    );

                    list.add(medicine);
                }
            }

        } catch (Exception e) {

            e.printStackTrace();

            throw new RemoteException(
                    "Medicine search error",
                    e
            );
        }

        return list;
    }

    // =====================================================
    // GET MEDICINE BY ID
    // =====================================================

    /**
     * Retrieves a medicine by ID.
     *
     * @param id medicine ID
     * @return medicine or null if not found
     * @throws RemoteException if a database error occurs
     */
    @Override
    public Medicine getMedicineById(int id)
            throws RemoteException {

        String sql =
                "SELECT id, name, generic_name, form, " +
                "quantity, price, expiry_date " +
                "FROM medicines " +
                "WHERE id = ?";

        try (Connection con =
                     DBConnection.getConnection();
             PreparedStatement ps =
                     con.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs =
                         ps.executeQuery()) {

                if (rs.next()) {

                    Medicine medicine =
                            new Medicine();

                    medicine.setId(
                            rs.getInt("id")
                    );

                    medicine.setName(
                            rs.getString("name")
                    );

                    medicine.setGenericName(
                            rs.getString("generic_name")
                    );

                    medicine.setCategory(
                            rs.getString("form")
                    );

                    medicine.setQuantity(
                            rs.getInt("quantity")
                    );

                    medicine.setPrice(
                            rs.getDouble("price")
                    );

                    medicine.setExpiryDate(
                            rs.getDate("expiry_date")
                    );

                    return medicine;
                }
            }

        } catch (Exception e) {

            e.printStackTrace();

            throw new RemoteException(
                    "Cannot get medicine",
                    e
            );
        }

        return null;
    }

    // =====================================================
    // ADD MEDICINE
    // =====================================================

    /**
     * Adds a new medicine.
     *
     * @param medicine medicine to add
     * @return true if successfully added
     * @throws RemoteException if a database error occurs
     */
    @Override
    public boolean addMedicine(
            Medicine medicine)
            throws RemoteException {

        String sql =
                "INSERT INTO medicines " +
                "(name, generic_name, form, quantity, " +
                "price, expiry_date) " +
                "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection con =
                     DBConnection.getConnection();
             PreparedStatement ps =
                     con.prepareStatement(sql)) {

            ps.setString(
                    1,
                    medicine.getName()
            );

            ps.setString(
                    2,
                    medicine.getGenericName()
            );

            ps.setString(
                    3,
                    medicine.getCategory()
            );

            ps.setInt(
                    4,
                    medicine.getQuantity()
            );

            ps.setDouble(
                    5,
                    medicine.getPrice()
            );

            ps.setDate(
                    6,
                    medicine.getExpiryDate()
            );

            return ps.executeUpdate() > 0;

        } catch (Exception e) {

            e.printStackTrace();

            throw new RemoteException(
                    "Cannot add medicine",
                    e
            );
        }
    }

    // =====================================================
    // UPDATE MEDICINE
    // =====================================================

    /**
     * Updates medicine information.
     *
     * @param medicine medicine to update
     * @return true if successfully updated
     * @throws RemoteException if a database error occurs
     */
    @Override
    public boolean updateMedicine(
            Medicine medicine)
            throws RemoteException {

        String sql =
                "UPDATE medicines SET " +
                "name = ?, " +
                "generic_name = ?, " +
                "form = ?, " +
                "quantity = ?, " +
                "price = ?, " +
                "expiry_date = ? " +
                "WHERE id = ?";

        try (Connection con =
                     DBConnection.getConnection();
             PreparedStatement ps =
                     con.prepareStatement(sql)) {

            ps.setString(
                    1,
                    medicine.getName()
            );

            ps.setString(
                    2,
                    medicine.getGenericName()
            );

            ps.setString(
                    3,
                    medicine.getCategory()
            );

            ps.setInt(
                    4,
                    medicine.getQuantity()
            );

            ps.setDouble(
                    5,
                    medicine.getPrice()
            );

            ps.setDate(
                    6,
                    medicine.getExpiryDate()
            );

            ps.setInt(
                    7,
                    medicine.getId()
            );

            return ps.executeUpdate() > 0;

        } catch (Exception e) {

            e.printStackTrace();

            throw new RemoteException(
                    "Cannot update medicine",
                    e
            );
        }
    }

    // =====================================================
    // DELETE MEDICINE
    // =====================================================

    /**
     * Deletes a medicine if it has not been used in sales.
     *
     * @param id medicine ID
     * @return true if successfully deleted
     * @throws RemoteException if deletion fails
     */
    @Override
    public boolean deleteMedicine(int id)
            throws RemoteException {

        if (id <= 0) {

            throw new RemoteException(
                    "Invalid medicine ID."
            );
        }

        String checkSql =
                "SELECT COUNT(*) " +
                "FROM sale_items " +
                "WHERE medicine_id = ?";

        String deleteSql =
                "DELETE FROM medicines " +
                "WHERE id = ?";

        try (Connection conn =
                     DBConnection.getConnection()) {

            try (PreparedStatement ps =
                         conn.prepareStatement(checkSql)) {

                ps.setInt(1, id);

                try (ResultSet rs =
                             ps.executeQuery()) {

                    if (rs.next()) {

                        int salesCount =
                                rs.getInt(1);

                        if (salesCount > 0) {

                            throw new RemoteException(
                                    "Cannot delete medicine " +
                                    "because it is already " +
                                    "used in sales."
                            );
                        }
                    }
                }
            }

            try (PreparedStatement ps =
                         conn.prepareStatement(deleteSql)) {

                ps.setInt(1, id);

                return ps.executeUpdate() > 0;
            }

        } catch (RemoteException e) {

            throw e;

        } catch (Exception e) {

            e.printStackTrace();

            throw new RemoteException(
                    "Cannot delete medicine.",
                    e
            );
        }
    }

    // =====================================================
    // TOTAL MEDICINES
    // =====================================================

    /**
     * Gets total number of medicine records.
     *
     * @return total medicine count
     * @throws RemoteException if a database error occurs
     */
    @Override
    public int getTotalMedicines()
            throws RemoteException {

        String sql =
                "SELECT COUNT(*) FROM medicines";

        try (Connection con =
                     DBConnection.getConnection();
             PreparedStatement ps =
                     con.prepareStatement(sql);
             ResultSet rs =
                     ps.executeQuery()) {

            if (rs.next()) {

                return rs.getInt(1);
            }

        } catch (Exception e) {

            e.printStackTrace();

            throw new RemoteException(
                    "Cannot count medicines",
                    e
            );
        }

        return 0;
    }

    // =====================================================
    // TOTAL STOCK
    // =====================================================

    /**
     * Gets total quantity of all medicines.
     *
     * @return total stock
     * @throws RemoteException if a database error occurs
     */
    @Override
    public int getTotalStock()
            throws RemoteException {

        String sql =
                "SELECT COALESCE(SUM(quantity), 0) " +
                "FROM medicines";

        try (Connection con =
                     DBConnection.getConnection();
             PreparedStatement ps =
                     con.prepareStatement(sql);
             ResultSet rs =
                     ps.executeQuery()) {

            if (rs.next()) {

                return rs.getInt(1);
            }

        } catch (Exception e) {

            e.printStackTrace();

            throw new RemoteException(
                    "Cannot calculate total stock",
                    e
            );
        }

        return 0;
    }

    // =====================================================
    // ADD NOTIFICATION
    // =====================================================

    /**
     * Adds a notification.
     *
     * @param notification notification to add
     * @return true if successfully added
     * @throws RemoteException if a database error occurs
     */
    @Override
    public boolean addNotification(
            Notification notification)
            throws RemoteException {

        String sql =
                "INSERT INTO notifications " +
                "(medicine_name, message, is_read) " +
                "VALUES (?, ?, ?)";

        try (Connection con =
                     DBConnection.getConnection();
             PreparedStatement ps =
                     con.prepareStatement(sql)) {

            ps.setString(
                    1,
                    notification.getMedicineName()
            );

            ps.setString(
                    2,
                    notification.getMessage()
            );

            ps.setBoolean(
                    3,
                    notification.isRead()
            );

            return ps.executeUpdate() > 0;

        } catch (Exception e) {

            e.printStackTrace();

            throw new RemoteException(
                    "Cannot add notification",
                    e
            );
        }
    }

    // =====================================================
    // GET ALL NOTIFICATIONS
    // =====================================================

    /**
     * Retrieves all notifications.
     *
     * @return list of notifications
     * @throws RemoteException if a database error occurs
     */
    @Override
    public List<Notification> getAllNotifications()
            throws RemoteException {

        List<Notification> notifications =
                new ArrayList<>();

        String sql =
                "SELECT id, medicine_name, message, " +
                "created_at, is_read " +
                "FROM notifications " +
                "ORDER BY created_at DESC";

        try (Connection con =
                     DBConnection.getConnection();
             PreparedStatement ps =
                     con.prepareStatement(sql);
             ResultSet rs =
                     ps.executeQuery()) {

            while (rs.next()) {

                Notification notification =
                        new Notification();

                notification.setId(
                        rs.getInt("id")
                );

                notification.setMedicineName(
                        rs.getString("medicine_name")
                );

                notification.setMessage(
                        rs.getString("message")
                );

                notification.setCreatedAt(
                        rs.getTimestamp("created_at")
                );

                notification.setRead(
                        rs.getBoolean("is_read")
                );

                notifications.add(
                        notification
                );
            }

        } catch (Exception e) {

            e.printStackTrace();

            throw new RemoteException(
                    "Cannot get notifications",
                    e
            );
        }

        return notifications;
    }

    // =====================================================
    // CLEAR NOTIFICATIONS
    // =====================================================

    /**
     * Clears all notifications.
     *
     * @return true if notifications were deleted
     * @throws RemoteException if a database error occurs
     */
    @Override
    public boolean clearNotifications()
            throws RemoteException {

        String sql =
                "DELETE FROM notifications";

        try (Connection con =
                     DBConnection.getConnection();
             PreparedStatement ps =
                     con.prepareStatement(sql)) {

            ps.executeUpdate();

            return true;

        } catch (Exception e) {

            e.printStackTrace();

            throw new RemoteException(
                    "Cannot clear notifications",
                    e
            );
        }
    }

    // =====================================================
    // LOW STOCK
    // =====================================================

    /**
     * Counts medicines with low stock.
     *
     * @return number of low-stock medicines
     * @throws RemoteException if a database error occurs
     */
    @Override
    public int getLowStock()
            throws RemoteException {

        String sql =
                "SELECT COUNT(*) " +
                "FROM medicines " +
                "WHERE quantity <= 10";

        try (Connection con =
                     DBConnection.getConnection();
             PreparedStatement ps =
                     con.prepareStatement(sql);
             ResultSet rs =
                     ps.executeQuery()) {

            if (rs.next()) {

                return rs.getInt(1);
            }

        } catch (Exception e) {

            e.printStackTrace();

            throw new RemoteException(
                    "Cannot calculate low stock",
                    e
            );
        }

        return 0;
    }

    // =====================================================
    // ADD MULTIPLE MEDICINE SALE
    // =====================================================

    /**
     * Adds a sale containing multiple medicine items.
     *
     * @param sale sale information
     * @param items list of sale items
     * @return true if successfully added
     * @throws RemoteException if the sale cannot be added
     */
    @Override
    public boolean addSale(
            Sale sale,
            List<SaleItem> items)
            throws RemoteException {

        if (sale == null) {

            throw new RemoteException(
                    "Sale information is required."
            );
        }

        if (items == null ||
                items.isEmpty()) {

            throw new RemoteException(
                    "At least one medicine is required."
            );
        }

        Connection con = null;

        try {

            con =
                    DBConnection.getConnection();

            if (con == null) {

                throw new RemoteException(
                        "Cannot connect to database."
                );
            }

            con.setAutoCommit(false);

            String paymentMethod =
                    sale.getPaymentMethod();

            if (paymentMethod == null ||
                    paymentMethod.trim().isEmpty()) {

                paymentMethod = "Cash";
            }

            double grandTotal = 0.0;

            // -------------------------------------------------
            // INSERT SALE HEADER
            // -------------------------------------------------

            String saleSql =
                    "INSERT INTO sales " +
                    "(total_amount, payment_method) " +
                    "VALUES (?, ?)";

            int saleId;

            try (PreparedStatement ps =
                         con.prepareStatement(
                                 saleSql,
                                 Statement.RETURN_GENERATED_KEYS)) {

                /*
                 * We initially insert 0.
                 * The actual total is calculated from
                 * medicine prices in the database.
                 */
                ps.setDouble(1, 0.0);
                ps.setString(2, paymentMethod);

                ps.executeUpdate();

                try (ResultSet keys =
                             ps.getGeneratedKeys()) {

                    if (!keys.next()) {

                        throw new RemoteException(
                                "Cannot get sale ID."
                        );
                    }

                    saleId =
                            keys.getInt(1);
                }
            }

            // -------------------------------------------------
            // INSERT SALE ITEMS
            // -------------------------------------------------

            String medicineSql =
                    "SELECT name, price, quantity " +
                    "FROM medicines " +
                    "WHERE id = ? " +
                    "FOR UPDATE";

            String itemSql =
                    "INSERT INTO sale_items " +
                    "(sale_id, medicine_id, medicine_name, " +
                    "quantity, unit_price, subtotal) " +
                    "VALUES (?, ?, ?, ?, ?, ?)";

            String stockSql =
                    "UPDATE medicines " +
                    "SET quantity = quantity - ? " +
                    "WHERE id = ? " +
                    "AND quantity >= ?";

            for (SaleItem item : items) {

                if (item == null) {

                    throw new RemoteException(
                            "Invalid sale item."
                    );
                }

                if (item.getMedicineId() <= 0) {

                    throw new RemoteException(
                            "Invalid medicine ID."
                    );
                }

                if (item.getQuantity() <= 0) {

                    throw new RemoteException(
                            "Quantity must be greater than zero."
                    );
                }

                String medicineName;
                double unitPrice;
                int stock;

                // ---------------------------------------------
                // GET MEDICINE
                // ---------------------------------------------

                try (PreparedStatement ps =
                             con.prepareStatement(
                                     medicineSql)) {

                    ps.setInt(
                            1,
                            item.getMedicineId()
                    );

                    try (ResultSet rs =
                                 ps.executeQuery()) {

                        if (!rs.next()) {

                            throw new RemoteException(
                                    "Medicine not found. ID: "
                                    + item.getMedicineId()
                            );
                        }

                        medicineName =
                                rs.getString("name");

                        unitPrice =
                                rs.getDouble("price");

                        stock =
                                rs.getInt("quantity");
                    }
                }

                // ---------------------------------------------
                // CHECK STOCK
                // ---------------------------------------------

                if (item.getQuantity() > stock) {

                    throw new RemoteException(
                            "Not enough stock for "
                            + medicineName
                            + ". Available: "
                            + stock
                    );
                }

                // ---------------------------------------------
                // CALCULATE SUBTOTAL
                // ---------------------------------------------

                double subtotal =
                        unitPrice *
                        item.getQuantity();

                grandTotal += subtotal;

                // ---------------------------------------------
                // INSERT SALE ITEM
                // ---------------------------------------------

                try (PreparedStatement ps =
                             con.prepareStatement(itemSql)) {

                    ps.setInt(
                            1,
                            saleId
                    );

                    ps.setInt(
                            2,
                            item.getMedicineId()
                    );

                    ps.setString(
                            3,
                            medicineName
                    );

                    ps.setInt(
                            4,
                            item.getQuantity()
                    );

                    ps.setDouble(
                            5,
                            unitPrice
                    );

                    ps.setDouble(
                            6,
                            subtotal
                    );

                    ps.executeUpdate();
                }

                // ---------------------------------------------
                // UPDATE STOCK
                // ---------------------------------------------

                try (PreparedStatement ps =
                             con.prepareStatement(
                                     stockSql)) {

                    ps.setInt(
                            1,
                            item.getQuantity()
                    );

                    ps.setInt(
                            2,
                            item.getMedicineId()
                    );

                    ps.setInt(
                            3,
                            item.getQuantity()
                    );

                    int rows =
                            ps.executeUpdate();

                    if (rows == 0) {

                        throw new RemoteException(
                                "Stock update failed for "
                                + medicineName
                        );
                    }
                }
            }

            // -------------------------------------------------
            // UPDATE SALE TOTAL
            // -------------------------------------------------

            String updateSaleSql =
                    "UPDATE sales " +
                    "SET total_amount = ? " +
                    "WHERE id = ?";

            try (PreparedStatement ps =
                         con.prepareStatement(
                                 updateSaleSql)) {

                ps.setDouble(
                        1,
                        grandTotal
                );

                ps.setInt(
                        2,
                        saleId
                );

                ps.executeUpdate();
            }

            // -------------------------------------------------
            // COMMIT
            // -------------------------------------------------

            con.commit();

            return true;

        } catch (RemoteException e) {

            if (con != null) {

                try {
                    con.rollback();
                } catch (Exception ignored) {
                }
            }

            throw e;

        } catch (Exception e) {

            if (con != null) {

                try {
                    con.rollback();
                } catch (Exception ignored) {
                }
            }

            e.printStackTrace();

            throw new RemoteException(
                    "Cannot create sale.",
                    e
            );

        } finally {

            if (con != null) {

                try {

                    con.setAutoCommit(true);
                    con.close();

                } catch (Exception ignored) {
                }
            }
        }
    }

    // =====================================================
    // GET ALL SALES
    // =====================================================

    /**
     * Retrieves all sale items.
     *
     * Each medicine in a multi-medicine transaction
     * is returned as a separate Sale object.
     *
     * @return list of sales
     * @throws RemoteException if a database error occurs
     */
    @Override
    public List<Sale> getAllSales()
            throws RemoteException {

        List<Sale> list =
                new ArrayList<>();

        String sql =
                "SELECT " +
                "s.id AS sale_id, " +
                "s.total_amount AS sale_total, " +
                "s.payment_method, " +
                "s.sale_date, " +
                "si.medicine_id, " +
                "si.medicine_name, " +
                "si.quantity, " +
                "si.unit_price, " +
                "si.subtotal " +
                "FROM sales s " +
                "INNER JOIN sale_items si " +
                "ON s.id = si.sale_id " +
                "ORDER BY s.sale_date DESC, si.id ASC";

        try (Connection con =
                     DBConnection.getConnection();
             PreparedStatement ps =
                     con.prepareStatement(sql);
             ResultSet rs =
                     ps.executeQuery()) {

            while (rs.next()) {

                Sale sale =
                        new Sale();

                sale.setId(
                        rs.getInt("sale_id")
                );

                sale.setMedicineId(
                        rs.getInt("medicine_id")
                );

                sale.setMedicineName(
                        rs.getString("medicine_name")
                );

                sale.setQuantity(
                        rs.getInt("quantity")
                );

                sale.setUnitPrice(
                        rs.getDouble("unit_price")
                );

                /*
                 * For sales list, Total Amount is the
                 * subtotal of the individual medicine.
                 */
                sale.setTotalAmount(
                        rs.getDouble("subtotal")
                );

                sale.setPaymentMethod(
                        rs.getString(
                                "payment_method"
                        )
                );

                sale.setSaleDate(
                        rs.getTimestamp(
                                "sale_date"
                        )
                );

                list.add(sale);
            }

        } catch (Exception e) {

            e.printStackTrace();

            throw new RemoteException(
                    "Cannot load sales.",
                    e
            );
        }

        return list;
    }

    // =====================================================
    // SEARCH SALES
    // =====================================================

    /**
     * Searches sales by medicine name,
     * sale ID or payment method.
     *
     * @param keyword search keyword
     * @return matching sales
     * @throws RemoteException if a database error occurs
     */
    @Override
    public List<Sale> searchSales(
            String keyword)
            throws RemoteException {

        List<Sale> list =
                new ArrayList<>();

        String sql =
                "SELECT " +
                "s.id AS sale_id, " +
                "s.total_amount AS sale_total, " +
                "s.payment_method, " +
                "s.sale_date, " +
                "si.medicine_id, " +
                "si.medicine_name, " +
                "si.quantity, " +
                "si.unit_price, " +
                "si.subtotal " +
                "FROM sales s " +
                "INNER JOIN sale_items si " +
                "ON s.id = si.sale_id " +
                "WHERE si.medicine_name LIKE ? " +
                "OR CAST(s.id AS CHAR) LIKE ? " +
                "OR s.payment_method LIKE ? " +
                "ORDER BY s.sale_date DESC, si.id ASC";

        try (Connection con =
                     DBConnection.getConnection();
             PreparedStatement ps =
                     con.prepareStatement(sql)) {

            String search =
                    "%" + keyword + "%";

            ps.setString(
                    1,
                    search
            );

            ps.setString(
                    2,
                    search
            );

            ps.setString(
                    3,
                    search
            );

            try (ResultSet rs =
                         ps.executeQuery()) {

                while (rs.next()) {

                    Sale sale =
                            new Sale();

                    sale.setId(
                            rs.getInt("sale_id")
                    );

                    sale.setMedicineId(
                            rs.getInt("medicine_id")
                    );

                    sale.setMedicineName(
                            rs.getString(
                                    "medicine_name"
                            )
                    );

                    sale.setQuantity(
                            rs.getInt("quantity")
                    );

                    sale.setUnitPrice(
                            rs.getDouble(
                                    "unit_price"
                            )
                    );

                    sale.setTotalAmount(
                            rs.getDouble(
                                    "subtotal"
                            )
                    );

                    sale.setPaymentMethod(
                            rs.getString(
                                    "payment_method"
                            )
                    );

                    sale.setSaleDate(
                            rs.getTimestamp(
                                    "sale_date"
                            )
                    );

                    list.add(sale);
                }
            }

        } catch (Exception e) {

            e.printStackTrace();

            throw new RemoteException(
                    "Sales search error.",
                    e
            );
        }

        return list;
    }

    // =====================================================
    // GET SALE BY ID
    // =====================================================

    /**
     * Retrieves the first item of a sale by sale ID.
     *
     * @param id sale ID
     * @return sale information or null
     * @throws RemoteException if a database error occurs
     */
    @Override
    public Sale getSaleById(
            int id)
            throws RemoteException {

        String sql =
                "SELECT " +
                "s.id AS sale_id, " +
                "s.total_amount AS sale_total, " +
                "s.payment_method, " +
                "s.sale_date, " +
                "si.medicine_id, " +
                "si.medicine_name, " +
                "si.quantity, " +
                "si.unit_price, " +
                "si.subtotal " +
                "FROM sales s " +
                "INNER JOIN sale_items si " +
                "ON s.id = si.sale_id " +
                "WHERE s.id = ? " +
                "ORDER BY si.id ASC";

        try (Connection con =
                     DBConnection.getConnection();
             PreparedStatement ps =
                     con.prepareStatement(sql)) {

            ps.setInt(
                    1,
                    id
            );

            try (ResultSet rs =
                         ps.executeQuery()) {

                if (rs.next()) {

                    Sale sale =
                            new Sale();

                    sale.setId(
                            rs.getInt("sale_id")
                    );

                    sale.setMedicineId(
                            rs.getInt("medicine_id")
                    );

                    sale.setMedicineName(
                            rs.getString(
                                    "medicine_name"
                            )
                    );

                    sale.setQuantity(
                            rs.getInt("quantity")
                    );

                    sale.setUnitPrice(
                            rs.getDouble(
                                    "unit_price"
                            )
                    );

                    /*
                     * Here totalAmount is the complete
                     * transaction total.
                     */
                    sale.setTotalAmount(
                            rs.getDouble(
                                    "sale_total"
                            )
                    );

                    sale.setPaymentMethod(
                            rs.getString(
                                    "payment_method"
                            )
                    );

                    sale.setSaleDate(
                            rs.getTimestamp(
                                    "sale_date"
                            )
                    );

                    return sale;
                }
            }

        } catch (Exception e) {

            e.printStackTrace();

            throw new RemoteException(
                    "Cannot get sale.",
                    e
            );
        }

        return null;
    }

    // =====================================================
    // GET SALE ITEMS
    // =====================================================

    /**
     * Retrieves all medicine items belonging to a sale.
     *
     * @param saleId sale ID
     * @return list of sale items
     * @throws RemoteException if a database error occurs
     */
    @Override
    public List<SaleItem> getSaleItems(
            int saleId)
            throws RemoteException {

        List<SaleItem> items =
                new ArrayList<>();

        String sql =
                "SELECT " +
                "id, " +
                "sale_id, " +
                "medicine_id, " +
                "medicine_name, " +
                "quantity, " +
                "unit_price, " +
                "subtotal " +
                "FROM sale_items " +
                "WHERE sale_id = ? " +
                "ORDER BY id ASC";

        try (Connection con =
                     DBConnection.getConnection();
             PreparedStatement ps =
                     con.prepareStatement(sql)) {

            ps.setInt(
                    1,
                    saleId
            );

            try (ResultSet rs =
                         ps.executeQuery()) {

                while (rs.next()) {

                    SaleItem item =
                            new SaleItem();

                    item.setId(
                            rs.getInt("id")
                    );

                    item.setSaleId(
                            rs.getInt("sale_id")
                    );

                    item.setMedicineId(
                            rs.getInt("medicine_id")
                    );

                    item.setMedicineName(
                            rs.getString(
                                    "medicine_name"
                            )
                    );

                    item.setQuantity(
                            rs.getInt("quantity")
                    );

                    item.setUnitPrice(
                            rs.getDouble(
                                    "unit_price"
                            )
                    );

                    item.setSubtotal(
                            rs.getDouble(
                                    "subtotal"
                            )
                    );

                    items.add(item);
                }
            }

        } catch (Exception e) {

            e.printStackTrace();

            throw new RemoteException(
                    "Cannot load sale items.",
                    e
            );
        }

        return items;
    }
}