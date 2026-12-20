function RequestManager(){
	var _this = this;
	setInterval(function(){ _this.tick(); },1000);
	this.requests = []
	this.div = document.createElement("div");
	this.div.classList.add("requestManager");
	document.body.appendChild(this.div);
}

RequestManager.prototype.buildText = function(text,accept,reject,time,id){
	let html = `
	<div class="request ger${id}">
	<div class="title">
	<div class="column">
	<i class="fa-solid fa-hexagon-exclamation"></i>
	<p>
	<span>requisição</span>
	<small>Você recebeu um pedido</small>
	</p>
	</div>
	<div class="column">
	<div class="btn">
	<div class="mark">Y</div>
	<button>${accept == undefined ? "Aceitar":accept}</button>
	</div>
	<div class="btn">
	<div class="mark">U</div>
	<button>${reject == undefined ? "Recusar":reject}</button>
	</div>
	</div>
	</div>
	<p id="text">${text}</p>
	<div class="bar"><div class="fill random${id}"></div></div>
	</div>`
	$(html).fadeIn(500).appendTo('.requestManager').delay(formatSeconds(time)).fadeOut(500);
	$(`.random${id}`).css('transition', `width ${formatSeconds(time)}ms cubic-bezier(0.24, 0.35, 0.63, 0.78)`);
	setTimeout(() => {$(`.random${id}`).css('width', '0%');}, 100);
}

RequestManager.prototype.addRequest = function(id,text,accept,reject,time){
	var request = {}
	request.id = id;
	if (!time) {
		time = 30;
	}
	request.time = time-1;
	request.text = text;
	this.requests.push(request);
	this.buildText(text,accept,reject,time-1,id);
}

RequestManager.prototype.respond = function(ok){
	if(this.requests.length > 0){
		var request = this.requests[0];
		if(this.onResponse)
			this.onResponse(request.id,ok);
		$(`.ger${request.id}`).remove()
		this.requests.splice(0,1);
	}
}

RequestManager.prototype.tick = function(){
	for(var i = this.requests.length-1; i >= 0; i--){
		var request = this.requests[i];
		request.time -= 1;
		if(request.time <= 0){
			this.requests.splice(i,1);
		}
	}
}

function formatSeconds(segundos) {
	return segundos.toFixed(3).replace('.', '')
}