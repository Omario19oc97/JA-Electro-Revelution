// ===============================
// CART SYSTEM (with localStorage)
// ===============================

let cart = JSON.parse(localStorage.getItem("cart")) || [];

// Save cart state
function saveCart() {
    localStorage.setItem("cart", JSON.stringify(cart));
}

// Add item to cart
function addToCart(name, price) {
    const existing = cart.find(item => item.name === name);

    if (existing) {
        existing.qty++;
    } else {
        cart.push({ name, price, qty: 1 });
    }

    saveCart();
    renderCart();
    renderCheckout();
}

// ===============================
// ACTIVATE PRODUCT BUTTONS
// ===============================
document.querySelectorAll("#products .feature-box").forEach(box => {
    const name = box.querySelector("h3").innerText;
    const priceText = box.querySelector("p").innerText;

    // Extract numeric price from text
    let price = parseInt(priceText.replace(/[^0-9]/g, ""));

    const btn = box.querySelector("button");

    btn.addEventListener("click", () => {
        addToCart(name, price);
        alert(`${name} added to cart!`);
    });
});

// ===============================
// RENDER SHOPPING CART
// ===============================
function renderCart() {
    const table = document.querySelector("#cart table");

    if (!table) return;

    let html = `
        <tr>
            <th>Item</th><th>Price</th><th>Qty</th><th>Sub-Total</th><th>Remove</th>
        </tr>
    `;

    let subtotal = 0;

    cart.forEach((item, index) => {
        const sub = item.qty * item.price;
        subtotal += sub;

        html += `
            <tr>
                <td>${item.name}</td>
                <td>$${item.price}</td>
                <td>${item.qty}</td>
                <td>$${sub}</td>
                <td><button onclick="removeItem(${index})">X</button></td>
            </tr>
        `;
    });

    table.innerHTML = html;

    // Discount and tax logic
    const discount = subtotal > 2000 ? 200 : 0;
    const tax = Math.round(subtotal * 0.10);
    const total = subtotal - discount + tax;

    document.querySelector("#cart h3:nth-of-type(1)").innerText = `Discount: $${discount}`;
    document.querySelector("#cart h3:nth-of-type(2)").innerText = `Tax: $${tax}`;
    document.querySelector("#cart h2").innerText = `Total: $${total}`;
}

// ===============================
// REMOVE ITEM FROM CART
// ===============================
function removeItem(index) {
    cart.splice(index, 1);
    saveCart();
    renderCart();
    renderCheckout();
}

// ===============================
// UPDATE CHECKOUT SECTION
// ===============================
function renderCheckout() {
    const checkout = document.querySelector("#checkout");

    if (!checkout) return;

    let subtotal = cart.reduce((sum, item) => sum + item.price * item.qty, 0);
    let tax = Math.round(subtotal * 0.10);
    let grand = subtotal + tax;

    checkout.querySelector("p:nth-of-type(1)").innerText = `Items Total: $${subtotal}`;
    checkout.querySelector("p:nth-of-type(2)").innerText = `Tax: $${tax}`;
    checkout.querySelector("p:nth-of-type(3)").innerHTML = `<strong>Grand Total: $${grand}</strong>`;
}

// ===============================
// INITIAL PAGE LOAD
// ===============================
renderCart();
renderCheckout();