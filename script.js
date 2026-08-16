
      
    function calculateOrder() {
      let bread = Number(document.getElementById("bread").value);
      let filling = Number(document.getElementById("filling").value);
      let sauce = Number(document.getElementById("sauce").value);

      let subtotal = bread + filling + sauce;

      document.getElementById("total").innerHTML =
        "Sandwich total: £" + subtotal.toFixed(2);

      document.getElementById("mealOptions").style.display = "block";
    }

    function finalTotal() {
      let bread = Number(document.getElementById("bread").value);
      let filling = Number(document.getElementById("filling").value);
      let sauce = Number(document.getElementById("sauce").value);

      let total = bread + filling + sauce;

      // Add meal deal
      if (document.getElementById("mealDeal").checked) {
        total += 2.00;
      }

      // 10% discount
      total = total * 0.90;

      document.getElementById("total").innerHTML =
        "Your final total: £" + total.toFixed(2) +
        "<br><br>Thanks for your order!";
    }
