<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>BETPH.COM</title>

<style>
body {
    font-family: Arial;
    text-align: center;
    background: #111;
    color: white;
}

h1 {
    color: #00ffcc;
}

.slot {
    font-size: 50px;
    margin: 20px;
}

button {
    padding: 15px 30px;
    font-size: 18px;
    background: #00ffcc;
    border: none;
    border-radius: 10px;
    cursor: pointer;
}

#result {
    margin-top: 20px;
    font-size: 20px;
}
</style>
</head>

<body>

<h1>BETPH.COM 🎰</h1>

<div class="slot" id="slot">🍒 🍋 🍉</div>

<button onclick="spin()">SPIN</button>

<div id="result"></div>

<script>
function spin() {
    const symbols = ["🍒","🍋","🍉","⭐","💎"];
    
    let s1 = symbols[Math.floor(Math.random()*symbols.length)];
    let s2 = symbols[Math.floor(Math.random()*symbols.length)];
    let s3 = symbols[Math.floor(Math.random()*symbols.length)];

    document.getElementById("slot").innerHTML = s1 + " " + s2 + " " + s3;

    if (s1 === s2 && s2 === s3) {
        document.getElementById("result").innerHTML = "🎉 JACKPOT! You win!";
    } else {
        document.getElementById("result").innerHTML = "Try again!";
    }
}
</script>

</body>
</html>
