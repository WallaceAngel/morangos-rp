var maxCheckpoint = 0;
var Checkpoint = 0;

$(document).ready(function(){
	document.onkeyup = function(data){
		if (data["which"] == 117){
			$("#displayGroup").css("display","none");
			$.post("https://groups/close");
		}
	}
	window.addEventListener("message",function(event){
		if (event["data"]["players"] !== undefined){
			if (event["data"]["players"] == false){
				$("#displayGroup").css("display","none");
			} else {
				var resultTable = event["data"]["players"];

				if (resultTable !== "[]"){
					$("#displayGroup").css("display","block");

					var position = 0;
					$("#displayGroup").html("");
					$("#displayGroup").html(`
						<div id="groupTitle">${event["data"]["group"] == undefined ? "Aceitar":event["data"]["group"]}</div>
						<div id="groupLegend">Lista de membro do grupo (ID / Nome).</div>
						`);

					$("#displayGroup").css("display","block");

					$.each(JSON.parse(resultTable),(k,v) => {
						console.log(v);
						$('#displayGroup').append(`
							<div id="groupLine">
							<div class="groupId">${v["id"]}</div>
							<div class="groupName">${v["name"]} ${v["name2"]}</div>
							</div>
							`);
					});

					$('#displayGroup').append(`<div id="groupButtom">Pressionando a tecla <key>F6</key> você fecha o painel</div>`);
				}
			}

			return
		}
	});
});