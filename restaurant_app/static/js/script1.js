/* =====================================
   JAVASCRIPT FILE
===================================== */
console.log("Golden Bites System: Initializing...");

document.addEventListener("DOMContentLoaded", () => {
    initCarousel();

    initCartSummary();
    initMenuCart();
    updateCartBadge();

});

/* =====================================
   TOAST MESSAGE
===================================== */
function showToast(message) {
    $('#signupToastBody').html(message);
    new bootstrap.Toast(
        document.getElementById('signupToast'),
        { delay: 500 }
    ).show();
}



/* =====================================
   CAROUSEL WITH VIDEO
===================================== */
function initCarousel() {
    const carousel = document.getElementById("carouselExample");
    if (!carousel) return;

    const bsCarousel = new bootstrap.Carousel(carousel, {
        interval: false,
        wrap: true
    });

    // Play video after slide change
    carousel.addEventListener("slid.bs.carousel", () => {
        const video = carousel.querySelector(".carousel-item.active .carousel-video");
        if (video) {
            video.currentTime = 0;
            video.loop = false;
            video.play().catch(() => { });
        }
    });

    // Move slide when video ends
    carousel.querySelectorAll(".carousel-video").forEach(video => {
        video.addEventListener("ended", () => {
            setTimeout(() => bsCarousel.next(), 500);
        });
    });

    // Play first video
    const firstVideo = carousel.querySelector(".carousel-item.active .carousel-video");
    firstVideo?.play().catch(() => { });
}







function initCartSummary() {
    const list = document.getElementById("summary-items");
    const totalEl = document.getElementById("summary-total");
    if (!list || !totalEl) return;

    const cart = getCart();
    let total = 0;
    list.innerHTML = "";

    if (!cart.length) {
        list.innerHTML = "<p style='text-align:center;color:#FFF'>Your cart is empty</p>";
        return;
    }

    cart.forEach(item => {
        const sub = item.price * item.qty;
        total += sub;

        list.innerHTML += `
      <div class="summary-item">
        <div class="summary-left">
          <img src="${item.image}">
          <div>
            <div>${item.name}</div>
            <small>Qty: ${item.qty}</small>
          </div>
        </div>
        <div>₹${sub.toFixed(2)}</div>
      </div>`;
    });

    totalEl.innerText = total.toFixed(2);
}

/* =====================================
   MENU ADD TO CART
===================================== */
function initMenuCart() {
    let cart = getCart();

    document.querySelectorAll(".menu-card1").forEach(card => {
        const addBtn = card.querySelector(".add-btn");
        const qtyBox = card.querySelector(".qty-circle");
        const qtyText = card.querySelector(".qty");

        const item = {
            name: card.querySelector(".item-name").innerText,
            price: parseFloat(card.querySelector(".price").innerText.replace("₹", "")),
            image: card.querySelector("img").src
        };

        let existing = cart.find(i => i.name === item.name);

        if (existing) {
            qtyBox.classList.remove("hide");
            addBtn.classList.add("hide");
            qtyText.innerText = existing.qty;
        }

        addBtn.onclick = () => {
            existing = { ...item, qty: 1 };
            cart.push(existing);
            saveCart(cart);
            qtyBox.classList.remove("hide");
            addBtn.classList.add("hide");
            qtyText.innerText = 1;
            updateCartBadge();
        };

        card.querySelector(".plus").onclick = () => {
            existing.qty++;
            qtyText.innerText = existing.qty;
            saveCart(cart);
            updateCartBadge();
        };

        card.querySelector(".minus").onclick = () => {
            if (--existing.qty <= 0) {
                cart = cart.filter(i => i.name !== item.name);
                qtyBox.classList.add("hide");
                addBtn.classList.remove("hide");
            }
            qtyText.innerText = existing.qty || 1;
            saveCart(cart);
            updateCartBadge();
        };
    });
}

/* =====================================
   CART COUNT BADGE
===================================== */
function updateCartBadge() {
    const badge = document.querySelector(".cart-count");
    if (!badge) return;

    const totalQty = getCart().reduce((sum, i) => sum + i.qty, 0);
    badge.innerText = totalQty;
}

/* =====================================
   CART HELPERS
===================================== */
function getCart() {
    return JSON.parse(localStorage.getItem("restaurantCart")) || [];
}

function saveCart(cart) {
    localStorage.setItem("restaurantCart", JSON.stringify(cart));
}
