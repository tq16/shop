// Hiding the notifications after a while

function setupGlobalUI() {
  var notification = document.querySelector('.global-notification');

  if (notification) {
    window.setTimeout(function() {
      notification.style.display = "none";
    }, 4000);
  }

  function toggleOtherField(selectId) {
    var select = document.getElementById(selectId);
    if (!select) return;

    var wrapper = document.querySelector('[data-other-for="' + selectId + '"]');
    if (!wrapper) return;

    var value = (select.value || "").trim().toLowerCase();
    if (value === "other") {
      wrapper.classList.remove("is-hidden");
    } else {
      wrapper.classList.add("is-hidden");
      var input = wrapper.querySelector("input");
      if (input) input.value = "";
    }
  }

  ["product_brand", "product_color", "product_category"].forEach(function(id) {
    var select = document.getElementById(id);
    if (!select) return;
    select.addEventListener("change", function() { toggleOtherField(id); });
    toggleOtherField(id);
  });
}

document.addEventListener("turbolinks:load", setupGlobalUI);
document.addEventListener("DOMContentLoaded", setupGlobalUI);
