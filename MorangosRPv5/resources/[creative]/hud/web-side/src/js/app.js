const gears = ['R', 'N', '1', '2', '3', '4', '5', '6', '7']

let tickInterval = undefined;
let interval = undefined;
const progress = document.querySelector(".progress-circle");
const cirfProgress = progress.r.baseVal.value * 2 * Math.PI;
var microfone = $('.microphone').find('i');
function remove_voices_bars() {
  $('.micStatus').removeClass('active');
  let elements = document.querySelectorAll('.qTalk')

  for (let i in elements) {
    if (typeof elements[i] == 'object') {
      elements[i].classList.remove('active')
      elements[i].style.background = 'rgba(255, 255, 255, 0.4)'
    }
  }
}

function talking_voice() {

  let elements = document.querySelectorAll('.active')
  microfone.addClass('activeMic');
  for (let i in elements) {
    if (typeof elements[i] == 'object') {
      elements[i].style.background = '#00a551'
    }
  }
}

window.addEventListener('message', ({ data }) => {

  var wantedText = ""
  var wantedTimers = parseInt((data["wanted"] - data["timer"]) / 1000)
  if (wantedTimers > 0){
    wantedText = "<i class='fa-solid fa-user-police'></i><text>&nbsp;PROCURADO "+ minimalTimers(wantedTimers) +"</text>"
  }

  var reposeText = ""
  var reposeTimers = parseInt((data["repose"] - data["timer"]) / 1000)
  if (reposeTimers > 0){
    reposeText = "<i class='fa-solid fa-clipboard-medical'></i><text>&nbsp;REPOUSO "+ minimalTimers(reposeTimers) +"</text>"
  }

  $(".wantedRepose").html(reposeText + wantedText);
  if (reposeTimers > 0 || wantedTimers > 0) {
    $(".wantedRepose").fadeIn()
  } else {
    $(".wantedRepose").fadeOut()
  }

  if (data.progressShow) {
    var timeSlamp = data.progressTimer;
    let tickPerc = 100;
    let tickTimer = timeSlamp / 100;

    setProgress(100);
    clearInterval(interval);
    $(".progress-container").css("display", "flex");

    interval = setInterval(tickFrame, tickTimer);

    function tickFrame() {
      tickPerc--;

      if (tickPerc <= 0) {
        $(".progress-container").css("display", "none");
        setProgress(100);
        clearInterval(interval);
        interval = undefined;
      } else {
        timeSlamp = timeSlamp - timeSlamp / tickPerc;
      }
      setProgress(tickPerc);
    }

    return;
  }

  function setProgress(tickPerc) {
    progress.style.strokeDashoffset = (tickPerc / 100) * cirfProgress;
  }

  // ------------------------
  if (data.mumble !== undefined) {
    if (data.mumble == true) {
      $("#Mumble").css("display", "flex");
    } else {
      $("#Mumble").css("display", "none");
    }
    return
  }

  if (data.hud == true) {
    $('body').css("display", "flex").hide().fadeIn();
  } else if (data.hud == false) {
    $('body').css("display", "none").fadeOut();
  }

  if (data.hood !== undefined){
    if (data.hood == true){
      $("#hoodDisplay").fadeIn(500);
    } else {
      $("#hoodDisplay").fadeOut(500);
    }
  }

  var micStatus1 = $('.micStatus:nth-child(1)');
  var micStatus2 = $('.micStatus:nth-child(2)');
  var micStatus3 = $('.micStatus:nth-child(3)');
  if (data.voice == '1') {
    remove_voices_bars()
    micStatus1.addClass('active');
    micStatus1.css('background', '#fff');
  } else if (data.voice == '2') {
    remove_voices_bars()
    micStatus1.addClass('active');
    micStatus2.addClass('active');
    micStatus1.css('background', '#fff');
    micStatus2.css('background', '#fff');
  } else if (data.voice == '3') {
    micStatus1.addClass('active');
    micStatus2.addClass('active');
    micStatus3.addClass('active');
    micStatus1.css('background', '#fff');
    micStatus2.css('background', '#fff');
    micStatus3.css('background', '#fff');
  } else {
    $('.micStatus:nth-child(n+1)').addClass('active');
    $('.micStatus').css('background', '#fff');
  }

  if (data.talking) {talking_voice()} else {microfone.removeClass('activeMic')}

  if (data.health <= 1) {
    setCircle("0", 'lifeFill')
  } else {
    setCircle(100 - data.health, 'lifeFill')
  }

  setCircle(data.armour, 'shieldFill')
  setCircle(data.stress, 'stressFill')
  setCircle(data.thirst, 'waterFill')
  setCircle(data.hunger, 'foodFill')

  let radio = document.querySelector('.radio')
  if (data.radio > 0 && data.radio != undefined) {
    $('.radio').fadeIn();
    radio.innerHTML = `
    <div class="icon">
    <i class="fa-solid fa-signal-stream"></i>
    </div>
    <span>${data.radio}.00 MHz</span>`
  } else {
    $('.radio').fadeOut();
    radio.innerHTML = ''
  }

  if (data.street && data.direction) {
    let hour = document.querySelector('.hour')
    hour.textContent = `${data.time}`

    let location = document.querySelector('.location')
    location.innerHTML = `${data.street} | ${data.direction}`
  }


  if (data.vehicle !== undefined) {
    if (data.vehicle) {

      let velo = document.querySelector('.velo');
      velo.textContent = data.speed

      if (Number(data.speed) <= 9) { velo.innerHTML = `00<b>${data.speed.toFixed(0)}</b>` }
      else if (Number(data.speed) <= 99) { velo.innerHTML = `0<b>${data.speed.toFixed(0)}</b>` }
      else { velo.innerHTML = `<b>${data.speed.toFixed(0)}</b>` }
      setProgressSpeed((parseFloat(data.rpm) * 100).toFixed(2), '.progress-speed');
      setProgressFuel(data.fuel.toFixed(0), '.progress-fuel');
      setCircle((data.nitro.toFixed(0) / 20), 'nitroFill')
      setCircle((100 - data.vehicleEngine.toFixed(0)) / 9, 'engineFill')

      let gas_element = document.querySelector('.gasAmount')
      gas_element.innerHTML = `${data.fuel.toFixed(0)}<b>L</b>`
      let seatbelt = document.querySelector('.seatbelt')
      $('.lightCar').removeClass('activeLight');

      if (data.gear == 8 && data.speed > 0) data.gear = -1
      let prevGear = gears[data.gear]
      let gear = gears[data.gear + 1]
      let nextGear = gears[data.gear + 2]

      $('.carMarch').html(`
            <small>${prevGear != null ? prevGear : ''}</small>
            <div>${gear}</div>
            <small>${nextGear != null ? nextGear : ''}</small>
            `)
      if (data.lightState === 'up') {
        $('.lightCar').addClass('activeLight');
      }
      if (data.lightState === 'left') $('#lightLeft').addClass('activeLight');
      if (data.lightState === 'right') $('#lightRight').addClass('activeLight');
      if (data.lightState === 'off') {
        $('.lightCar').addClass('desativateLight');
      }
      if (data.seatbelt == '1') {
        seatbelt.classList.remove('desativateBelt')
        seatbelt.classList.add('activeBelt');
      }
      else {
        seatbelt.classList.remove('activeBelt');
        seatbelt.classList.add('desativateBelt');
      }
      let lockcar = document.querySelector('.lockcar')
      if (data.locked == 2) {
        lockcar.classList.add('activeLockcar');
      } else {
        lockcar.classList.remove('activeLockcar')
      }
      $('.velocimeterHud').fadeIn('slow')
    } else {
      $('.velocimeterHud').fadeOut();
    }
  }
});

function setProgressSpeed(value, element) {
  var circle = document.querySelector(element);
  (value > 92) ? circle.classList.add('progress-speed-red') : circle.classList.remove('progress-speed-red');
  var radius = circle.r.baseVal.value;
  var circumference = radius * 2 * Math.PI;
  var percent = value * 100 / 220;

  circle.style.strokeDasharray = `${circumference} ${circumference}`;
  circle.style.strokeDashoffset = `${circumference}`;
  const offset = circumference - ((-percent * 90) / 100) / 100 * circumference;
  circle.style.strokeDashoffset = -offset;
}

function setProgressFuel(percent, element) {
  var circle = document.querySelector(element);
  var radius = circle.r.baseVal.value;

  var circumference = radius * 2 * Math.PI;
  var percent = percent * 100 / 178;

  circle.style.strokeDasharray = `${circumference} ${circumference}`;
  circle.style.strokeDashoffset = `${circumference}`;

  const offset = circumference - ((-percent * 73) / 100) / 100 * circumference;
  circle.style.strokeDashoffset = -offset;
}

function setCircle(percentage, fillClass) {
  let circle = document.querySelector(`.${fillClass}`)
  let calc = (113 * (100 - percentage)) / 100
  circle.style.strokeDashoffset = calc
}

function minimalTimers(Seconds){
	var Days = Math.floor(Seconds / 86400)
	Seconds = Seconds - Days * 86400
	var Hours = Math.floor(Seconds / 3600)
	Seconds = Seconds - Hours * 3600
	var Minutes = Math.floor(Seconds / 60)
	Seconds = Seconds - Minutes * 60

	const [D,H,M,S] = [Days,Hours,Minutes,Seconds].map(s => s.toString().padStart(2,0))

    if (Days > 0){
        return D + ":" + H
    } else if (Hours > 0){
        return H + ":" + M
    } else if (Minutes > 0){
        return M + ":" + S
    } else if (Seconds > 0){
        return "00:" + S
    }
}