
<!DOCTYPE html>
<html lang="pt-BR">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>Entrega JB Lanches</title>
<style>
body {
background: #000;
color: #ffcc00;
font-family: 'Courier New', Courier, monospace;
margin: 0; padding: 0;
}
header {
background: #222;
padding: 1rem;
text-align: center;
font-size: 2rem;
font-weight: bold;
letter-spacing: 2px;
border-bottom: 3px solid #ffcc00;
}
.container {
max-width: 600px;
margin: 1rem auto;
padding: 0 1rem;
}
h2 {
border-bottom: 2px solid #ffcc00;
padding-bottom: 0,25 rem;
}
.item {
display: flex;
justify-content: espaço entre;
padding: 0,3 rem 0;
cursor: ponteiro;
}
.item: hover {
background: #333;
}
#cart {
margin-top: 1 rem;
background: #111;
padding: 1 rem;
border: 2 px solid #ffcc00;
}
#cart h3 {
margin-top: 0;
}
#cart-items {
list-style: none;
padding-left: 0;
}
#cart-items li {
display: flex;
justify-content: espaço entre;
margin-bottom: 0,5 rem;
}
button {
background: #ffcc00;
color: #000;
border: none;
padding: 0,5 rem 1 rem;
font-weight: bold;
cursor: ponteiro;
border-radius: 4 px;
}
button:hover {
background: #e6b800;
}
footer {
text-align: center;
margin: 2rem 0 1rem 0;
}
a {
color: #ffcc00;
text-decoration: none;
font-weight: bold;
}
</style>
</head>
<body>

<header>JB Lanches Delivery</header>

<div class="container">
<h2>Combos</h2>
<div class="item" data-name="Combo 1" data-price="30.00">Combo 1 <span>R$30,00</span></div>
<div class="item" data-name="Combo 2" data-price="35.00">Combo 2 <span>R$35,00</span></div>

<h2>Artesanais</h2>
<div class="item" data-name="Artesanal 1" data-price="20.00">Artesanal 1 <span>R$20,00</span></div>
<div class="item" data-name="Artesanal 2" data-price="22.00">Artesanal 2 <span>R$22,00</span></div>

<h2>Petiscos</h2>
<div class="item" data-name="Coxinha" data-price="5.00">Coxinha <span>R$5,00</span></div>
<div class="item" data-name="Kibe" data-price="5.00">Kibe <span>R$5,00</span></div>

<h2>Bebidas</h2>
<div class="item" data-name="Coca-Cola" data-price="5.00">Coca-Cola <span>R$5,00</span></div>
<div class="item" data-name="Guaraná" data-price="5.00">Guaraná <span>R$5,00</span></div>

<div id="cart">
<h3>Carrinho</h3>
<ul id="cart-items"></ul>
<p><strong>Total:</strong> R$ <span id="total">0,00</span></p>
<label>
Endereço:<br />
<input type="text" id="address" placeholder="Seu endereço" style="width: 100%; margin-bottom: 0.5rem;" />
</label>
<label>
Observações:<br />
<textarea id="notes" placeholder="Alguma observação?" style="width: 100%; height: 50px;"></textarea>
</label>
<button id="send-order">Enviar pedido pelo WhatsApp</button>
</div>
</div>

<footer>
Siga no Instagram: <a href=" https://www.instagram. com/jblanche.delivery " target="_blank"> @jblanche. entrega</a> </footer> <script> const items = document.querySelectorAll('. item'); const cartItems = document.getElementById('cart- items'); const totalSpan = document.getElementById(' total'); const addressInput = document.getElementById(' address'); const notesInput = document.getElementById(' notes'); const sendOrderBtn = document.getElementById('send- order'); let cart = []; function updateCart() { cartItems.innerHTML = ''; let total = 0; cart.forEach((item, index) => { total += item.price; const li = document.createElement('li'); li.textContent = `${ item.nome } - R$${item.price.toFixed(2)}`; const removeBtn = document.createElement(' botão'); removeBtn.textContent = 'x'; removeBtn.style.marginLeft = '10px'; removeBtn.onclick = () => { carrinho.splice(índice, 1); updateCart(); }; li.appendChild(removeBtn); cartItems.appendChild(li); }); totalSpan.textContent = total.toFixed(2); } itens.forEach(item => {


