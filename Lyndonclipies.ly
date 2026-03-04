# Clippies
This is a website about clips shop
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>CLIPPIES - Lyndon</title>

<style>
body{
    font-family:Arial,sans-serif;
    margin:0;
    background:#e8f5e9;
}
header{
    background:hotpink;
    color:white;
    padding:15px;
    text-align:center;
}
.social-links{
    text-align:center;
    padding:10px;
    background:lightgreen;
}
.social-links a{
    margin:0 10px;
    text-decoration:none;
    font-weight:bold;
    color: black;
    padding:5px 12px;
    border-radius:5px;
    background:hotpink;
}
.social-links a:hover{
    background:#66bb6a;
    color:blue;
}
.marquee-container{ackground:white;
    padding:10px;
    text-align:center;
}
.marquee-container img{
height:200px;
margin-right:15px;
}
.category-table{
margin:20px auto;
border-collapse:collapse;
width:80%;
background:blue;
cursor:pointer;
}
.category-table th{
border:2px solid pink;
padding:10px;
background:#a5d6a7;
}
.category-table th:hover{
background:pink;
}
.container{
padding:20px;
}
.products{
display:grid;
grid-template-columns:repeat(auto-fit,minmax(200px,1fr));
gap:20px;
}
.card{ackground:hotpink;
padding:15px;
border-radius:10px;
text-align:center;
box-shadow:0 4px 8px rgba(0,0,0,0.1);
}
.card img{
width:100%;
height:180px;
object-fit:cover;
border-radius:8px;
}
.card button{
background:#66bb6a;
color:white;
border:none;
padding:8px 15px;
border-radius:5px;
cursor:pointer;
}
.card button:hover{
background:darkgreen;
}
.cart{
background:white;
padding:15px;
border-radius:10px;
margin-top:20px;
}
.order-btn{
margin-top:10px;
background:#2e7d32;
color:white;
border:none;
padding:10px 18px;
border-radius:6px;
cursor:pointer;
}
.description{
padding:20px;
text-align:center;
background:#c8e6c9;
margin:10px auto;
border-radius:8px;
width:80%;
}
.video-section{ackground:white;
padding:20px;
margin:20px auto;
width:80%;
border-radius:10px;
text-align:center;
}
.video-section video{
width:300px;
margin:10px;
border-radius:10px;
}

/* ✅ SEARCH BAR STYLE ADDED */
.search-container{
text-align:center;
margin:20px;
}
.search-container input{
width:300px;
padding:10px;
border-radius:6px;
border:2px solid hotpink;
}

/* ✅ POPUP STYLE ADDED */
#searchPopup{
display:none;
position:fixed;
top:0;
left:0;
width:100%;
height:100%;ackground:rgba(0,0,0,0.6);
justify-content:center;
align-items:center;
z-index:999;
}
#popupBox{ackground:white;
padding:20px;
border-radius:10px;
width:300px;
text-align:center;
position:relative;
}
#popupBox button.closeBtn{
position:absolute;
top:10px;
right:10px;
background:red;
color:white;
border:none;
border-radius:50%;
width:25px;
height:25px;
cursor:pointer;
}
</style>
</head>

<body>

<audio id="bgMusic" loop>
<source src="/naruto.mp4" type="audio/mp4">
</audio>

<div style="text-align:center; margin:15px;">
<button id="musicBtn" onclick="toggleMusic()" style="background:#66bb6a; color:white; border:none; padding:8px 15px; border-radius:5px; cursor:pointer;">
Play Music
</button>
</div>

<header>
<h1>CLIPPIES Hair Clips Shop</h1>
</header>

<div class="social-links">
<a href="#" target="_blank">Facebook</a>
<a href="#" target="_blank">Instagram</a>
<a href="#" target="_blank">YouTube</a>
</div>

<div class="description">
<p>
Cliponsî hair clips are the perfect accessory for anyone who wants both style and convenience in their everyday look.
They are easy to use, lightweight, and gentle on the hair.
With their secure grip and cute designs, Cliponsî hair clips help keep hair neat while adding a fashionable touch.
</p>
</div>

<!-- ✅ SEARCH BAR ADDED -->
<div class="search-container">
<input type="text" id="searchInput" placeholder="Search product name..." onkeyup="searchProducts()">
</div>

<div class="video-section">
<h2>Product Videos</h2>

<!-- ✅ VIDEOS UPDATED -->
<video autoplay muted loop playsinline>
<source src="/b382baba272208fc19f3a6ead31ac98b.mp4" type="video/mp4">
</video>

<video autoplay muted loop playsinline>
<source src="/07b90ce2ca91e3fb7c27e7be1ea01b66_mute.mp4" type="video/mp4">
</video>

<video autoplay muted loop playsinline>
<source src="/5bef11f3fc84d242b75f3eb3332bc690.mp4" type="video/mp4">
</video>

</div>

<div class="marquee-container">
<marquee behavior="scroll" direction="right">
<img src="/Screenshot_20260213_094444_Google.jpg">
<img src="/Screenshot_20260213_094500_Google.jpg">
<img src="/Screenshot_20260213_094524_Google.jpg">
<img src="/Screenshot_20260213_094545_Google.jpg">
<img src="/Screenshot_20260213_094608_Google.jpg">
</marquee>
</div>

<table class="category-table">
<tr>
<th onclick="toggleCategory('dako')">DAKO</th>
<th onclick="toggleCategory('jutsie')">JUTSIE</th>
<th onclick="toggleCategory('premium')">PREMIUM</th>
<th onclick="toggleCategory('vip')">VIP</th>
<th onclick="toggleCategory('common')">COMMON</th>
</tr>
</table>

<div class="container">
<div id="dako" class="products" style="display:none;"></div>
<div id="jutsie" class="products" style="display:none;"></div>
<div id="premium" class="products" style="display:none;"></div>
<div id="vip" class="products" style="display:none;"></div>
<div id="common" class="products" style="display:none;"></div>

<div class="cart">
<h2>Shopping Cart</h2>
<ul id="cart-items"></ul>
<h3>Total: ₱<span id="total">0</span></h3>
<button class="order-btn" onclick="checkout()">Place Order</button>
</div>
</div>

<!-- ✅ POPUP HTML ADDED -->
<div id="searchPopup">
<div id="popupBox">
<button class="closeBtn" onclick="closePopup()">X</button>
<div id="popupContent"></div>
</div>
</div>

<script>
let total=0;

const productImages = {
dako:["/images (6).jpeg","/images (7).jpeg","/images (8).jpeg","/images (9).jpeg","/images (10).jpeg","/images (11).jpeg","/images (12).jpeg","/images (13).jpeg","/images (14).jpeg","/images (15).jpeg"],
jutsie:["/images (16).jpeg","/images (17).jpeg","/images (18).jpeg","/images (19).jpeg","/images (20).jpeg","/images (21).jpeg","/images (22).jpeg","/images (6).jpeg","/images (7).jpeg","/images (8).jpeg"],
premium:["/images (9).jpeg","/images (10).jpeg","/images (11).jpeg","/images (12).jpeg","/images (13).jpeg","/images (14).jpeg","/images (15).jpeg","/images (16).jpeg","/images (17).jpeg","/images (18).jpeg"],
vip:["/images (19).jpeg","/images (20).jpeg","/images (21).jpeg","/images (22).jpeg","/images (6).jpeg","/images (7).jpeg","/images (8).jpeg","/images (9).jpeg","/images (10).jpeg","/images (11).jpeg"],
common:["/images (12).jpeg","/images (13).jpeg","/images (14).jpeg","/images (15).jpeg","/images (16).jpeg","/images (17).jpeg","/images (18).jpeg","/images (19).jpeg","/images (20).jpeg","/images (21).jpeg"]
};

function generateProducts(category, basePrice){
let container = document.getElementById(category);
for(let i = 0; i < 10; i++){
let card = document.createElement("div");
card.className = "card";
let imgSrc = productImages[category][i];
card.innerHTML = `
<img src="${imgSrc}">
<h3>${category.toUpperCase()} Clip ${i+1}</h3>
<p>₱${basePrice + ((i+1)*10)}</p>
<button onclick="addToCart('${category} Clip ${i+1}', ${basePrice + ((i+1)*10)})">Add to Cart</button>
`;
container.appendChild(card);
}
}

generateProducts("dako",100);
generateProducts("jutsie",40);
generateProducts("premium",250);
generateProducts("vip",400);
generateProducts("common",30);

function toggleCategory(id){
["dako","jutsie","premium","vip","common"].forEach(cat=>document.getElementById(cat).style.display="none");
document.getElementById(id).style.display="grid";
}

function addToCart(product,price){
let li=document.createElement("li");
li.textContent=product+" - ₱"+price;
document.getElementById("cart-items").appendChild(li);
total+=price;
document.getElementById("total").textContent=total;
}

function checkout(){
if(total===0){alert("Your cart is empty!");return;}
alert("Receipt\n\nTotal: ₱"+total+"\n\nThank you for your order!");
document.getElementById("cart-items").innerHTML="";
total=0;
document.getElementById("total").textContent=0;
}

function toggleMusic(){
const music=document.getElementById("bgMusic");
const btn=document.getElementById("musicBtn");
if(music.paused){music.play();btn.textContent="Pause Music";}
else{music.pause();btn.textContent="Play Music";}
}

/* ✅ SEARCH POPUP FUNCTION */
function searchProducts(){
let input=document.getElementById("searchInput").value.toLowerCase();
let cards=document.querySelectorAll(".card");

cards.forEach(card=>{
let name=card.querySelector("h3").innerText.toLowerCase();
if(name.includes(input) && input!=""){
document.getElementById("popupContent").innerHTML=card.innerHTML;
document.getElementById("searchPopup").style.display="flex";
}
});
}

function closePopup(){
document.getElementById("searchPopup").style.display="none";
}
</script>

</body>
</html>
