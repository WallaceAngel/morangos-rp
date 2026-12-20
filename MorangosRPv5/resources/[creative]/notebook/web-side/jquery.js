$(document).ready(() => {
    updateSlider();

    $("#defaultbtn").click(function () {
        $.post("http://notebook/reset", JSON.stringify(getSliderValues()));
    });

    $("#savebtn").click(function () {
        $.post("http://notebook/save", JSON.stringify(getSliderValues()));
    });

    window.addEventListener("message", function (event) {
        if (event.data.type == "togglemenu") {
            menuToggle(event.data.state, false);
            if (event.data.data != null) {
                setSliderValues(event.data.data);
            }
        }
    });

    $('input').on('input', function () {
        $(this).parent().find('.text').find('.value').text($(this).val());
    });

    function menuToggle(bool, send = false) {
        if (bool) {
            $(".display-limiter").fadeIn(300).css('display', 'flex');
        } else {
            $(".display-limiter").fadeOut(300).css('display', 'none');
        }

        if (send) {
            $.post("http://notebook/togglemenu", JSON.stringify({ state: false }));
        }
    }

    function setSliderValues(values) {
        $("#boost").attr({ min: (parseFloat(values.ori_boost.toFixed(2)))-0.2, max: (parseFloat(values.ori_boost.toFixed(2)))+0.1, step: 0.01 }).val(parseFloat(values.cust_boost.toFixed(2)));
        if (values.cust_turbo >= 10) {
            $("#turbo").attr({ min: 10, max: 40, step: 1 }).val(values.cust_turbo);
        } else {
            $("#turbo").attr({ min: 0, max: 0, step: 0 }).val(0);
        }
        $("#fuelMix").attr({ min: 0.3, max: 2.00, step: 0.01 }).val(parseFloat(values.cust_fuelMix.toFixed(4)));
        $("#topSpeed").attr({ min: 0, max: 20, step: 1 }).val(parseFloat(values.cust_topSpeed.toFixed(2)));
        $("#clutchUp").attr({ min: 1.00, max: 8.00, step: 0.25 }).val(parseFloat(values.cust_clutchUp.toFixed(2)));
        $("#clutchDown").attr({ min: 0.50, max: 8.00, step: 0.25 }).val(parseFloat(values.cust_clutchDown.toFixed(2)));
        $("#controlTraction").attr({ min: (parseFloat(values.ori_controlTraction.toFixed(2)))-0.5, max: (parseFloat(values.ori_controlTraction.toFixed(2)))+2.0, step: 0.05 }).val(parseFloat(values.cust_controlTraction.toFixed(2)));
        $("#tractionFront").attr({ min: (parseFloat(values.ori_tractionFront.toFixed(2)))-0.3, max: (parseFloat(values.ori_tractionFront.toFixed(2)))+0.5, step: 0.005 }).val(parseFloat(values.cust_tractionFront.toFixed(2)));
        $("#tractionLateral").attr({ min: (parseFloat(values.ori_tractionLateral.toFixed(2)))-8.00, max: (parseFloat(values.ori_tractionLateral.toFixed(2)))+6.00, step: 0.5 }).val(parseFloat(values.cust_tractionLateral.toFixed(2)));
        $("#biasBrake").attr({ min: 0.10, max: 1.00, step: 0.025 }).val(parseFloat(values.cust_biasBrake.toFixed(2)));
        $("#suspensionForce").attr({ min: 0.5, max: 5.00, step: 0.001 }).val(parseFloat(values.cust_suspensionForce.toFixed(2)));
        $("#steeringLock").attr({ min: 10.0, max: 50.0, step: 1 }).val(parseFloat(values.cust_steeringLock.toFixed(2)));
        $("#popsandbangs").attr({ min: 0, max: 1, step: 1 }).val(values.cust_popsandbangs);
        updateSlider();
    }

    function getSliderValues() {
        return {
            boost: $("#boost").val(),
            fuelMix: $("#fuelMix").val(),
            topSpeed: $("#topSpeed").val(),
            clutchUp: $("#clutchUp").val(),
            clutchDown: $("#clutchDown").val(),
            controlTraction: $("#controlTraction").val(),
            tractionFront: $("#tractionFront").val(),
            tractionLateral: $("#tractionLateral").val(),
            biasBrake: $("#biasBrake").val(),
            suspensionForce: $("#suspensionForce").val(),
            steeringLock: $("#steeringLock").val(),
            popsandbangs: $("#popsandbangs").val(),
            turbo: $("#turbo").val(),
        };
    }

    function updateSlider() {
        for (let e of document.querySelectorAll('input[type="range"].slider-progress')) {
            e.style.setProperty('--value', e.value);
            e.style.setProperty('--min', e.min == '' ? '0' : e.min);
            e.style.setProperty('--max', e.max == '' ? '100' : e.max);
            e.addEventListener('input', () => e.style.setProperty('--value', e.value));
            $(e).parent().find('.text').find('.value').text($(e).val())
        }
    }

    document.onkeyup = function (data) {
        if (data.which == 27) {
            menuToggle(false, true);
        }
    };
})