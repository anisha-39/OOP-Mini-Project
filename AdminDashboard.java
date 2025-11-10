// Simplified Food Delivery Management System
// Works in online compilers (no GUI or DB)

import java.util.*;

// ====================== MODULE 1: CORE SYSTEM ======================
abstract class FoodItem {
    protected String name;
    protected double price;

    public FoodItem(String name) {
        this.name = name;
    }

    public abstract double calculatePrice();
}

class RegularFood extends FoodItem {
    public RegularFood(String name) {
        super(name);
    }

    @Override
    public double calculatePrice() {
        return 150.0; // base food price
    }
}

class Restaurant {
    private String restaurantName;
    private int availableOrders;
    private static int totalOrders = 0;

    public Restaurant(String restaurantName, int availableOrders) {
        this.restaurantName = restaurantName;
        this.availableOrders = availableOrders;
    }

    public static void incrementOrders() {
        totalOrders++;
    }

    public static int getTotalOrders() {
        return totalOrders;
    }
}

// ====================== MODULE 2: EXCEPTION HANDLING ======================
class OrderLimitException extends Exception {
    public OrderLimitException(String msg) {
        super(msg);
    }
}

class OrderUtility {
    public static void validateOrder(int requested, int available) throws OrderLimitException {
        if (requested > available)
            throw new OrderLimitException("Orders exceed available capacity!");
    }
}

// ====================== MODULE 3: GENERICS & MULTITHREADING ======================
class GenericCart<T> {
    private List<T> cartItems = new ArrayList<>();

    public void addItem(T item) {
        cartItems.add(item);
    }

    public void displayItems() {
        System.out.println("Cart Items: " + cartItems);
    }
}

class OrderThread extends Thread {
    private String orderName;

    public OrderThread(String orderName) {
        this.orderName = orderName;
    }

    public void run() {
        synchronized (this) {
            System.out.println(orderName + " is being prepared...");
            try {
                Thread.sleep(1000);
            } catch (InterruptedException e) {}
            System.out.println(orderName + " is ready for delivery!");
        }
    }
}

// ====================== MAIN CLASS ======================
public class AdminDashboard {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);

        System.out.println("🍔 Welcome to Food Delivery Management System 🍔");
        System.out.print("Enter your name: ");
        String name = sc.nextLine();
        System.out.print("Enter food item: ");
        String item = sc.nextLine();

        // Create Food Item
        RegularFood food = new RegularFood(item);
        double price = food.calculatePrice();

        // Validate order availability
        try {
            OrderUtility.validateOrder(1, 10); // available = 10
            System.out.println("✅ Order placed successfully for " + name + " - " + item);
            System.out.println("Total Price: Rs. " + price);
        } catch (OrderLimitException e) {
            System.out.println("❌ Error: " + e.getMessage());
        }

        // Add to generic cart
        GenericCart<String> cart = new GenericCart<>();
        cart.addItem(item);
        cart.displayItems();

        // Start threads for simulation
        OrderThread order1 = new OrderThread("Order #1");
        OrderThread order2 = new OrderThread("Order #2");
        order1.start();
        order2.start();
    }
}
