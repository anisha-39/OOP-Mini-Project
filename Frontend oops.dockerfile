import { useState, useEffect } from "react";
import { SplashScreen } from "./components/SplashScreen";
import { LoginSignupScreen } from "./components/LoginSignupScreen";
import { HomeScreen } from "./components/HomeScreen";
import { RestaurantDetailsScreen } from "./components/RestaurantDetailsScreen";
import { CartScreen } from "./components/CartScreen";
import { CheckoutScreen } from "./components/CheckoutScreen";
import { OrderTrackingScreen } from "./components/OrderTrackingScreen";
type Screen =
  | "splash"
  | "login"
  | "home"
  | "restaurant"
  | "cart"
  | "checkout"
  | "tracking";
interface CartItem {
  id: number;
  name: string;
  price: number;
  quantity: number;
  image: string;
}
interface MenuItem {
  id: number;
  name: string;
  description: string;
  price: number;
  image: string;
  category: string;
}
export default function App() {
  const [currentScreen, setCurrentScreen] = useState<Screen>("splash");
  const [cartItems, setCartItems] = useState<CartItem[]>([]);
  const [selectedRestaurantId, setSelectedRestaurantId] = useState<number | null>(
    null
  );
  const subtotal = cartItems.reduce(
    (sum, item) => sum + item.price * item.quantity,
    0
  );
  const deliveryFee = 2.99;
  const tax = subtotal * 0.1;
  const total = subtotal + deliveryFee + tax;
  const handleAddToCart = (item: MenuItem) => {
    setCartItems((prevItems) => {
      const existingItem = prevItems.find((i) => i.id === item.id);
      if (existingItem) {
        return prevItems.map((i) =>
          i.id === item.id ? { ...i, quantity: i.quantity + 1 } : i
        );
      } else {
        return [
          ...prevItems,
          {
            id: item.id,
            name: item.name,
            price: item.price,
            quantity: 1,
            image: item.image,
          },
        ];
      }
    });
  };
  const handleUpdateQuantity = (id: number, quantity: number) => {
    if (quantity <= 0) {
      handleRemoveItem(id);
    } else {
      setCartItems((prevItems) =>
        prevItems.map((item) => (item.id === id ? { ...item, quantity } : item))
      );
    }
  };
  const handleRemoveItem = (id: number) => {
    setCartItems((prevItems) => prevItems.filter((item) => item.id !== id));
  };
  const handleRestaurantClick = (restaurantId: number) => {
    setSelectedRestaurantId(restaurantId);
    setCurrentScreen("restaurant");
  };
  const renderScreen = () => {
    switch (currentScreen) {
      case "splash":
        return (
          <SplashScreen onFinish={() => setCurrentScreen("login")} />
        );
      case "login":
        return (
          <LoginSignupScreen onLogin={() => setCurrentScreen("home")} />
        );
      case "home":
        return (
          <HomeScreen onRestaurantClick={handleRestaurantClick} />
        );
      case "restaurant":
        return (
          <RestaurantDetailsScreen
            restaurantId={selectedRestaurantId!}
            onBack={() => setCurrentScreen("home")}
            onAddToCart={handleAddToCart}
            cartCount={cartItems.reduce((sum, item) => sum + item.quantity, 0)}
            onViewCart={() => setCurrentScreen("cart")}
          />
        );
      case "cart":
        return (
          <CartScreen
            items={cartItems}
            onBack={() => setCurrentScreen("restaurant")}
            onUpdateQuantity={handleUpdateQuantity}
            onRemoveItem={handleRemoveItem}
            onCheckout={() => setCurrentScreen("checkout")}
          />
        );
      case "checkout":
        return (
          <CheckoutScreen
            total={total}
            onBack={() => setCurrentScreen("cart")}
            onConfirmOrder={() => setCurrentScreen("tracking")}
          />
        );
      case "tracking":
        return (
          <OrderTrackingScreen
            onBackToHome={() => {
              setCartItems([]);
              setCurrentScreen("home");
            }}
          />
        );
      default:
        return <SplashScreen onFinish={() => setCurrentScreen("login")} />;
    }
  };
return (
    <div className="max-w-md mx-auto bg-white shadow-xl min-h-screen">
      {renderScreen()}
    </div>
  );
}

