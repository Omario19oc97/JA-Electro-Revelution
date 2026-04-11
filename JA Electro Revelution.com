<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>JA Electro Revelution.com</title>

<style>
/* =============================================================
   IA#2 – CSS3 Implementation 
   Requirements: Selectors, Layout, Theme, Code Quality
   ============================================================= */


/* =============================================================
   IA#2 – (A) CSS VARIABLES + THEME CONSISTENCY
   Using variables for colors, spacing, fonts
   ============================================================= */
:root {
    --primary: #ff6b00;
    --text-dark: #222;
    --text-light: #f1f1f1;
    --bg-light: #f0f0f0;
    --bg-dark: #0e0e0e;
    --spacing: 20px;
    --radius: 10px;
    --shadow: 0 0 15px rgba(0,0,0,0.1);
}

/* Dark theme variables */
body.dark {
    --text-dark: #e5e5e5;
    --bg-light: #111;
    --shadow: 0 0 15px rgba(255,255,255,0.05);
}

/* =============================================================
   IA#2 – (A) SELECTORS
   Includes: element, class, id, descendant, pseudo-class, pseudo-element
   ============================================================= */

/* Element selector (BODY) */
body {
    font-family: "Copperplate Gothic Light", Arial, sans-serif;
    background: url("Tech Spec Background 3.jpg") center/cover no-repeat;
    color: var(--text-dark);
    margin: 0;
    transition: 0.5s Color Wipe;
}

/* Class selector (.hero) */
.hero {
    height: 75vh;
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
    background: url("Tech back ground 2.jpg") center/cover no-repeat;
    text-align: center;
    padding: var(--spacing);
    margin: 20px auto;
    max-width: 900px;
    border-radius: 4px;
    border: 2px solid yellow;
    color: Gold;
}

/* Descendant selector (nav a) */
nav a {
    color: vg;
    margin-left: 20px;
    text-decoration: none;
}

/* Pseudo-class selector (:hover) */
nav a:hover {
    color: var(--primary);
}

/* Pseudo-element selector (::after) */
nav a::after {
    content: "";
    display: block;
    width: 0;
    height: 2px;
    background: var(--primary);
    transition: width 0.7s;
}

nav a:hover::after {
    width: 100%;
}

/* ID selector (#form-errors) */
#form-errors {
    font-weight: bold;
    margin-top: 10px;
}

 footer {
            background: #333;
            color: yellow;
            padding: 20px;
            text-align: center;
            margin-top: 40px;
        }

/* =============================================================
   IA#2 – (B) LAYOUT & POSITIONING
   Flexbox + Grid + Responsive layout
   ============================================================= */

/* Header uses Flexbox */
header {
    background: Gold;
    color: Black;
    padding: 20px 40px;
    display: flex;
    justify-content: space-between;
    align-items: center;
}


/* Features section uses GRID */
.features {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
    gap: 25px;
    padding: 60px;
    background: grey;
}

.feature-box {
    background: #fafafa;
    padding: 25px;
    border-radius: var(--radius);
    text-align: center;
    box-shadow: var(--shadow);
}


/* About section uses FLEX layout */
.about {
    display: flex;
    justify-content: center;
    align-items: center;
    gap: 40px;
    flex-wrap: wrap;
    padding: 60px;
    background: url("Tech back ground 1.jfif") center/cover no-repeat;
    color: Gold;
}


/* Contact section centered */
.contact form {
    max-width: 500px;
    margin: auto;
}



/* =============================================================
   IA#2 – (B) RESPONSIVE DESIGN
   Mobile adjustments
   ============================================================= */
@media (max-width: 768px) {
    header {
        flex-direction: column;
        gap: 15px;
    }

    .hero h2 {
        font-size: 32px;
    }

    .about {
        flex-direction: column;
        text-align: center;
    }
}



/* =============================================================
   IA#2 – (C) INTERACTIVITY & THEME
   Smooth animations and theme consistency
   ============================================================= */

.hero button {
    padding: 12px 28px;
    background: var(--primary);
    border: none;
    color: Black;
    cursor: pointer;
    border-radius: var(--radius);
    transition: transform 0.9s ease;
}

.hero button:hover {
    transform: scale(1.08);
}

.feature-box:hover {
    transform: translateY(-8px);
}


/* Dark mode overrides */
body.dark .feature-box {
    background: #1a1a1a;
}

body.dark .about {
    background: url("Tech back ground 1.jfif") center/cover no-repeat;
}



/* =============================================================
   IA#2 – (C) FORMS + ACCESSIBILITY
   Using spacing, contrast, readability
   ============================================================= */

input, textarea {
    width: 100%;
    padding: 14px;
    border-radius: 6px;
    border: 2px solid;
    margin-top: 12px;
}

form button {
    margin-top: 15px;
    padding: 12px 26px;
    background: Gold;
    color: blue;
    border-radius: 6px;
    border: none;
}

form button:hover {
    background: var(--primary);
}



/* =============================================================
   IA#2 – (D) ANIMATIONS
   Clean, reusable motion styles
   ============================================================= */

@keyframes fadeIn {
    from { opacity: 0; }
    to { opacity: 1; }
}

@keyframes slideUp {
    from { transform: translateY(20px); opacity: 0;}
    to { transform: translateY(0); opacity: 1;}
}



/* =============================================================
   IA#2 – (E) DARK MODE BUTTON
   Floating action button
   ============================================================= */
.dark-toggle {
    position: fixed;
    bottom: 20px;
    right: 20px;
    background: Gold;
    padding: 12px 20px;
    border: none;
    color: Blue;
    border-radius: 6px;
    cursor: pointer;
}
</style>
</head>

<body>

<!-- ===================== HEADER / NAV ===================== -->
<header>
    <h1>JA Electro Revelution</h1>

    <nav>
        <a href="#home">Home</a>
        <a href="#products">Products</a>
        <a href="#Create an Account">Create an Account</a>
        <a href="#register">Schedual Appointments</a>
        <a href="#about">About</a>
        <a href="#cart">Cart</a>
        <a href="#checkout">Checkout</a>
    </nav>
</header>


<!-- ===================== HOME (HERO) ===================== -->
<section id="home" class="hero">
    <h2>Welcome to JA Electro Revelution</h2>
    <p>For tech repairs and appliances this is the place to be.</p>
    <button onclick="location.href='#products'">Browes Now</button>
</section>


<!-- ===================== PRODUCTS SECTION ===================== -->
<section id="products" class="features">
    <h2>Appliances that we repair.
    Note: this will provide the Diagnosticts Fee which you will be provided the actual qutation of repair when unit is inspected
</h2>

    <div class="feature-box">
        <img src="Commercial laptops.webp" alt="Laptop" width="100%">
        <h3>Commercial laptops</h3>
        <p>$500 –for diagnostic charge, 2-3 busniess days.</p>
        <button>Add to Cart</button>
    </div>

    <div class="feature-box">
        <img src="Gaming Laptops.png" alt="G Laptops " width="100%">
        <h3>Gaming Laptops</h3>
        <p>$800 –for diagnostic charge, 2-3 busniess days.</p>
        <button>Add to Cart</button>
    </div>

    <div class="feature-box">
        <img src="PC Tower Busniess image.png" alt="Towers" width="50%">
        <h3>PC Towers Business/gaming</h3>
        <p>$1000 – for diagnostic charge, 5-10 busniess days.</p>
        <button>Add to Cart</button>
    </div>

    <div class="feature-box">
        <img src="Gaming Consoles.jpg" alt="Consoles" width="100%">
        <h3>Gaming Consoles</h3>
        <p>$2000 – for diagnostic charge, 5-7 busniess days.</p>
        <button>Add to Cart</button>
    </div>

    <div class="feature-box">
        <img src="Tablet.png" alt="Tablets" width="100%">
        <h3>Tablets</h3>
        <p>$500 – for diagnostic charge, 2-3 busniess days.</p>
        <button>Add to Cart</button>
    </div>

    <div class="feature-box">
        <img src="Smart Phones.webp" alt="Smartphone" width="100%">
        <h3>Smartphone</h3>
        <p>$1000 for Androids/ $2500 for Iphones– for diagnostic charge, 3-5 busniess days.</p>
        <button>Add to Cart</button>
    </div>

    <div class="feature-box">
        <img src="printers.jpg" alt="Printers" width="100%">
        <h3>Printers</h3>
        <p>$2000 – for diagnostic charge, 5-10 busniess days.</p>
        <button>Add to Cart</button>
    </div>
</section>


<!-- ===================== REGISTRATION ===================== -->
<section id="Create an Account" class="contact">
    <h2>Create an Account</h2>

    <form>
        <label for="reg-name">Full Name</label>
        <input id="reg-name" type="text" required>

        <label for="reg-dob">Date of Birth</label>
        <input id="reg-dob" type="date" required>

        <label for="reg-email">Email</label>
        <input id="reg-email" type="email" required>

        <label for="reg-user">Username</label>
        <input id="reg-user" type="text" required>

        <label for="reg-pass">Password</label>
        <input id="reg-pass" type="password" required>

        <button type="submit">Register</button>
    </form>
</section>


<!-- ===================== Schedual Apointments ===================== -->
<section id="register" class="contact">
    <h2>Schedual Apointments</h2>

    <form>
        <label for="reg-name">Full Name</label>
        <input id="reg-name" type="text" required>

        <label for="reg-dob">Date of Schedual</label>
        <input id="reg-dob" type="date" required>

        <label for="reg-email">Email</label>
        <input id="reg-email" type="email" required>

        <button type="submit">Register</button>
    </form>
</section>


<!-- ===================== ABOUT US SECTION ===================== -->
<section id="about" class="about">
    <img src="Main Symbol.avif" alt="Company Image" width="200">

    <div>
        <h2>About Us</h2>

        <p><strong>Ja Electro Is about providing customers with eht best profesonial</p>
       <p><strong>Repair and preplacment servcies for the technical units and gagets.</p>
        <p><strong>Opening hours</strong> Mondays - Friday 10AM - 10PM</p>
        <p><strong>Address</strong> Spanish Town, Oasis Plaza Building #5</p>
    </div>
</section>


<!-- ===================== CART SECTION ===================== -->
<section id="cart" class="contact">
    <h2>Shopping Cart</h2>

    <table width="100%">
        <tr>
            <th>Item</th><th>Price</th><th>Qty</th><th>Sub-Total</th>
        </tr>

        <tr>
            <td>Laptop</td>
            <td>$1200</td>
            <td>1</td>
            <td>$1200</td>
        </tr>

        <tr>
            <td>Headphones</td>
            <td>$350</td>
            <td>1</td>
            <td>$350</td>
        </tr>
    </table>

    <h3>Discount: $50</h3>
    <h3>Tax: $150</h3>
    <h2>Total: $1650</h2>

    <button onclick="location.href='#checkout'">Go to Checkout</button>
</section>


<!-- ===================== CHECKOUT SECTION ===================== -->
<section id="checkout" class="contact">
    <h2>Checkout</h2>

    <h3>Order Summary</h3>
    <p>Items Total: $1550</p>
    <p>Tax: $150</p>
    <p><strong>Grand Total: $1700</strong></p>

    <h3>Shipping Information</h3>

    <form>
        <label for="ship-name">Full Name</label>
        <input id="ship-name" type="text" required>

        <label for="ship-address">Address</label>
        <textarea id="ship-address" rows="3" required></textarea>

        <label for="ship-amount">Amount Being Paid</label>
        <input id="ship-amount" type="number" required>

        <button type="submit">Confirm</button>
        <button type="reset">Clear All</button>
        <button type="button" onclick="location.href='#home'">Close</button>
    </form>
</section>


<!-- ===================== FOOTER ===================== -->
<footer>
    © 2026JA Electro REV – All Rights Reserved
</footer>

<script src="script.js"></script>

<!-- DARK MODE BUTTON -->
<button class="dark-toggle" onclick="document.body.classList.toggle('dark')">
    Dark Mode
</button>

</body>
</html>
