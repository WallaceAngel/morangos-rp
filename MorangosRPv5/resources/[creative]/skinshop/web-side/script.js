let groupsUser = {};
let selectedCam = null;
let clothingCategorys;
let currentMaxValues;
let changingCat;
let currentSex;
let currentColorSelected;

const skinData = {
	pants: { defaultItem: 0, defaultTexture: 0 },
	arms: { defaultItem: 0, defaultTexture: 0 },
	tshirt: { defaultItem: 1, defaultTexture: 0 },
	torso: { defaultItem: 0, defaultTexture: 0 },
	vest: { defaultItem: 0, defaultTexture: 0 },
	backpack: { defaultItem: 0, defaultTexture: 0 },
	shoes: { defaultItem: 1, defaultTexture: 0 },
	mask: { defaultItem: 0, defaultTexture: 0 },
	hat: { defaultItem: -1, defaultTexture: 0 },
	glass: { defaultItem: 0, defaultTexture: 0 },
	ear: { defaultItem: -1, defaultTexture: 0 },
	mochila: { defaultItem: -1, defaultTexture: 0 },
	watch: { defaultItem: -1, defaultTexture: 0 },
	bracelet: { defaultItem: -1, defaultTexture: 0 },
	accessory: { defaultItem: 0, defaultTexture: 0 },
	decals: { defaultItem: 0, defaultTexture: 0 }
}

const idTypesClothes = {
	arms: 3,
	backpack: 5,
	tshirt: 8,
	torso: 11,
	pants: 4,
	vest: 9,
	shoes: 6,
	mask: 1,
	accessory: 7,
	decals: 10,
	hat: 'p0',
	glass: 'p1',
	ear: 'p2',
	watch: 'p6',
	bracelet: 'p7'

}

$(document).on('click', '.set-camera', function (e) {
	e.preventDefault();
	let camValue = parseFloat($(this).data('value'));

	if (selectedCam == null) {
		$(this).addClass("selected-cam");
		$.post('http://skinshop/setupCam', JSON.stringify({
			value: camValue
		}));
		selectedCam = this;
	} else {
		if (selectedCam == this) {
			$(selectedCam).removeClass("selected-cam");
			$.post('http://skinshop/setupCam', JSON.stringify({
				value: 0
			}));

			selectedCam = null;
		} else {
			$(selectedCam).removeClass("selected-cam");
			$(this).addClass("selected-cam");
			$.post('http://skinshop/setupCam', JSON.stringify({
				value: camValue
			}));

			selectedCam = this;
		}
	}
});

$(document).on('keydown', function (e) {
	switch (e.keyCode) {
		case 27: // ESC
			kClothes.Close();
			$.post('http://skinshop/resetOutfit');
			break;
		case 68: // D
			$.post('http://skinshop/rotateRight');
			break;
		case 65: // A
			$.post('http://skinshop/rotateLeft');
			break;
		case 38: // UP
			ChangeUp();
			break;
		case 40: // DOWN
			ChangeDown();
			break;
	}
});

$(document).ready(function () {
	window.addEventListener('message', function (e) {
		switch (e.data.action) {
			case "open":
				groupsUser = e.data.groupsUser;
				currentSex = e.data.currentGender;
				$("body").show('slow');
				clothingCategorys = e.data.currentClothing;
				$('#firstClick').click();
				kClothes.SetCurrentValues(clothingCategorys);
				break;

			case "close":
				$("body").hide();
				kClothes.Close();
				break;

			case "updateMax":
				$('.colors-content').html('');
				currentMaxValues = e.data.maxValues;
				clothingCategorys = e.data.currentClothing;
				kClothes.SetMaxValues();
				break;
		}
	})
});

$(document).on('click', "#save-menu", function (e) {
	e.preventDefault();
	kClothes.Close();
	$.post('http://skinshop/saveClothing');
});

$(document).on('click', "#cancel-menu", function (e) {
	e.preventDefault();
	kClothes.Close();
	$.post('http://skinshop/resetOutfit');
});

$(document).on('click', '.item', function (e) {
	let clothingCategory = $(this).data('type');
	currentColorSelected = $(this).data('texture');
	let item = $(this).data('item');
	let texture = $(this).data('texture');
	changingCat = this;

	$('.item').removeClass('active-item');
	$(this).addClass('active-item');

	$.post('http://skinshop/updateSkin', JSON.stringify({
		clothingType: clothingCategory,
		articleNumber: parseInt(item),
		textureInitial: parseInt(texture),
		type: 'item',
	}));
});

$(document).on('click', ".category", function () {
	$('.category').removeClass('active');
	$(this).addClass('active');
	$('section').html('');
	let idColor = 0;

	if ($('color-shop').is(':visible')) { $('color-shop').hide('slow') }
	let typesClothes = $(this).data('type');
	let cont = 1;
	$.each(currentMaxValues[typesClothes], function (i, item) {
		if (kClothes.verifyGroups(item.groups)) {
			idColor = (!Array.isArray(item.lTexture)) ? 0 : item.lTexture[0]
			$('section').append(`
		<div class="item" id="clothe${item.item}" data-type="${typesClothes}" data-id="${idTypesClothes[typesClothes]}" data-item="${item.item}" data-texture="${idColor}"
			style="background-image: url('http://131.196.197.73:8080/clothes/${idTypesClothes[typesClothes]}/${currentSex}/${item.item}_${idColor}.jpg')">
			<div class="circle number">${cont}</div>
		</div>
		`)
		}
		cont++;
	})
	kClothes.SetCurrentValues(clothingCategorys);
});

$(document).on('click', '.color-item', function (e) {
	e.preventDefault();
	currentColorSelected = $(this).data('number');
	let clothingCategory = $(changingCat).data('type');
	$.post('http://skinshop/updateSkin', JSON.stringify({
		clothingType: clothingCategory,
		articleNumber: $(this).data('number'),
		type: 'texture',
	}));
});

$(document).on('click', '.option', function (e) {
	e.preventDefault();
	$('.option').removeClass('active');
	$(this).addClass('active');

	$('.category').hide();
	$('.' + $(this).data('category')).show();
});


kClothes = {
	SetMaxValues: function () {
		let containers = $("section").find('.active-item');
		let lTexture = 0
		let idColor = 0
		if (containers.length > 0) {
			let item = currentMaxValues[containers.data('type')].find(e => e.item == [containers.data('item')])
			lTexture = (!Array.isArray(item.lTexture)) ? item.lTexture : item.lTexture.length-1;
			if (lTexture >= 1) {
				$('color-shop').show('slow');
				$('.colors-content').html('');
				for (let i = 0; i <= lTexture; i++) {
					idColor = (!Array.isArray(item.lTexture)) ? i : item.lTexture[i]
					$('.colors-content').append(`
					<div class="color-item" id="color${idColor}"
						data-number="${idColor}"
						style="background-image: url('http://131.196.197.73:8080/clothes/${containers.data('id')}/${currentSex}/${$('.active-item').data('item')}_${idColor}.jpg')">
					</div>
				`);
				}
				$('#color' + currentColorSelected).addClass('active-item');
			} else {
				$('color-shop').hide('slow')
			}
		}
	},

	SetCurrentValues: function (clothingValues) {
		clothingCategorys = clothingValues
		let typesClothes = $('section .item').data('type');
		let numberClothes = clothingValues[typesClothes].item;

		$('.item').removeClass('active-item');
		$('#clothe' + numberClothes).addClass('active-item');
	},

	verifyGroups: function (groups) {
		let flag = false
		if (groups[0] == "todos") return true;
		$.each(groups, function (i, group) {
			console.log(groupsUser)
			console.log(group)

			if (groupsUser.find(e => e == group) !== undefined) flag = true;
		})
		return flag;
	},

	Close: function () {
		$.post('http://skinshop/close');
		window.location.reload();
	}
}

