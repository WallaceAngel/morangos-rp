$(document).ready(function(){
	window.addEventListener("message",function(event){
		var html = `<div class="item" style="background-image: url('nui://inventory/web-side/images/${event.data.item}.png');">
			<span></span>
			<span></span>
			<div class="top">
				<div class="itemWeight"><div>${event.data.mode}</div></div>
				<div class="itemAmount"><div>${event.data.amount}x</div></div>
			</div>
			<div class="nameItem"><div>${event.data.name}</div></div>
		</div>`;

		$(html).fadeIn(500).appendTo("#notifyitens").delay(3000).fadeOut(500);
	})
});