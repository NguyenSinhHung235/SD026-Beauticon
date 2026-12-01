'use strict';
document.addEventListener('DOMContentLoaded', () => {
  const main = document.getElementById('detailMainPhoto');
  if (main) {
    document.querySelectorAll('.detail-gallery button[data-img-src]').forEach(button => {
      button.addEventListener('click', () => {
        main.src = button.dataset.imgSrc;
        main.alt = button.dataset.imgAlt || main.alt;
        document.querySelectorAll('.detail-gallery button').forEach(b => b.classList.remove('selected'));
        button.classList.add('selected');
      });
    });
  }
<<<<<<< HEAD

=======
  // GD9: only offer sizing methods backed by actual sellable product variants.
>>>>>>> origin/main
  const sizeForm = document.querySelector('.bracelet-sizing-form');
  if (sizeForm) {
    const radios = Array.from(sizeForm.querySelectorAll('input[name="kieuKichThuoc"]'));
    const variantSelect = sizeForm.querySelector('#buy-variant');
    const sizeOptions = Array.from(variantSelect.options).filter(o => o.value !== '');
    const status = sizeForm.querySelector('#size-choice-message');
    const custom = sizeForm.querySelector('#custom-size-fields');
    const adjustable = sizeForm.querySelector('#free-range-panel');
    const button = sizeForm.querySelector('#buy-submit');
<<<<<<< HEAD
    const wristInput = sizeForm.querySelector('#wrist-cm');
    const fitSelect = sizeForm.querySelector('#fit-preference');
    const calcGramEl = sizeForm.querySelector('#calc-cm-gram');
    const calcPriceEl = sizeForm.querySelector('#calc-cm-price');
    const livePriceEl = document.getElementById('detailLivePrice');

                    const freeReady = Boolean(sizeForm.dataset.freeMin && sizeForm.dataset.freeMax);
    const fmtMoney = (n) => Math.round(n).toLocaleString('vi-VN') + ' \u20ab';

    const fitDeltaCm = (fit) => {
      switch ((fit || '').toUpperCase()) {
        case 'OM_SAT':
        case 'SAT':
          return -0.5;
        case 'THOAI_MAI':
        case 'RONG':
          return 1.0;
        default:
          return 0.0;
      }
    };

    const updateCmPrice = (mode) => {
      const chosen = variantSelect.selectedOptions[0];
      const rawPrice = Number(chosen?.dataset?.rawPrice || 250000) || 250000;
      const surcharge = Number(chosen?.dataset?.surcharge || 0) || 0;
      const unitPrice = Math.max(0, Math.round(rawPrice + surcharge));

      if (chosen && chosen.value && livePriceEl) {
        livePriceEl.textContent = fmtMoney(unitPrice);
      }
      if (mode === 'THEO_YEU_CAU') {
        if (calcGramEl) calcGramEl.textContent = wristInput?.value ? (wristInput.value + ' cm') : 'Theo số đo';
        if (calcPriceEl) calcPriceEl.textContent = fmtMoney(unitPrice);
      }
    };

    const hasAnyStockVariant = sizeOptions.length > 0;
    const isAvailable = mode => {
      if (!hasAnyStockVariant) return false;
      if (mode === 'THEO_YEU_CAU') return true;
      if (mode === 'FREESIZE') return freeReady && sizeOptions.some(o => o.dataset.sizeMode === 'FREESIZE');
      return sizeOptions.some(o => o.dataset.sizeMode === mode);
    };
=======
    const freeReady = Boolean(sizeForm.dataset.freeMin && sizeForm.dataset.freeMax);
    const isAvailable = mode => sizeOptions.some(o => o.dataset.sizeMode === mode)
      && (mode !== 'FREESIZE' || freeReady);
>>>>>>> origin/main

    radios.forEach(r => { r.disabled = !isAvailable(r.value); });
    const refresh = () => {
      const current = radios.find(r => r.checked && !r.disabled);
      const mode = current ? current.value : '';
      sizeOptions.forEach(option => {
<<<<<<< HEAD
        const visible = (mode === 'THEO_YEU_CAU') ? true : (option.dataset.sizeMode === mode);
=======
        const visible = option.dataset.sizeMode === mode;
>>>>>>> origin/main
        option.hidden = !visible;
        option.disabled = !visible;
      });
      const chosen = variantSelect.selectedOptions[0];
<<<<<<< HEAD
      if (!chosen || chosen.disabled || (chosen.value !== '' && mode !== 'THEO_YEU_CAU' && chosen.dataset.sizeMode !== mode))
=======
      if (!chosen || chosen.disabled || (chosen.value !== '' && chosen.dataset.sizeMode !== mode))
>>>>>>> origin/main
        variantSelect.value = '';
      custom.hidden = mode !== 'THEO_YEU_CAU';
      adjustable.hidden = mode !== 'FREESIZE';
      custom.querySelectorAll('input,select,textarea').forEach(el => {
<<<<<<< HEAD
        const isCustom = mode === 'THEO_YEU_CAU';
        el.disabled = !isCustom;
        if (el.id === 'wrist-cm' || el.id === 'fit-preference') {
          el.required = isCustom;
        } else {
          el.required = false;
        }
      });
      if (button) button.disabled = !mode || !hasAnyStockVariant;
      if (!mode) status.textContent = 'Sản phẩm chưa có phiên bản kích thước sẵn sàng để bán.';
      else if (mode === 'THEO_YEU_CAU') status.textContent = 'Chọn màu/mẫu nền và nhập số đo cổ tay (cm) để tính gram & giá.';
      else if (mode === 'FREESIZE') status.textContent = `Phạm vi điều chỉnh: ${sizeForm.dataset.freeMin}–${sizeForm.dataset.freeMax} cm.`;
      else status.textContent = 'Chọn phiên bản màu sắc và size có sẵn phù hợp.';
      updateCmPrice(mode);
    };

=======
        el.disabled = mode !== 'THEO_YEU_CAU';
        if (el.id === 'wrist-cm' || el.id === 'fit-preference')
          el.required = mode === 'THEO_YEU_CAU';
      });
      if (button) button.disabled = !mode || sizeOptions.every(o => o.disabled);
      if (!mode) status.textContent = 'Sản phẩm chưa có phiên bản kích thước sẵn sàng để bán.';
      else if (mode === 'THEO_YEU_CAU') status.textContent = 'Nhập số đo cổ tay và độ rộng đeo. Shop sẽ xác nhận trước khi làm.';
      else if (mode === 'FREESIZE') status.textContent = `Phạm vi điều chỉnh: ${sizeForm.dataset.freeMin}–${sizeForm.dataset.freeMax} cm.`;
      else status.textContent = 'Chọn phiên bản màu sắc và size có sẵn phù hợp.';
    };
>>>>>>> origin/main
    if (!radios.some(r => r.checked && !r.disabled)) {
      const first = radios.find(r => !r.disabled);
      if (first) first.checked = true;
    }
    radios.forEach(r => r.addEventListener('change', refresh));
    variantSelect.addEventListener('change', () => {
<<<<<<< HEAD
      const currentMode = radios.find(r => r.checked && !r.disabled)?.value;
      const chosen = variantSelect.selectedOptions[0];
      if (currentMode !== 'THEO_YEU_CAU' && chosen && chosen.value && chosen.dataset.sizeMode) {
        const radio = radios.find(r => r.value === chosen.dataset.sizeMode && !r.disabled);
        if (radio && !radio.checked) { radio.checked = true; }
      }
      refresh();
    });
    if (wristInput) {
      wristInput.addEventListener('input', () => {
        const current = radios.find(r => r.checked && !r.disabled);
        updateCmPrice(current ? current.value : '');
      });
      wristInput.addEventListener('change', () => {
        const current = radios.find(r => r.checked && !r.disabled);
        updateCmPrice(current ? current.value : '');
      });
    }
    if (fitSelect) {
      fitSelect.addEventListener('change', () => {
        const current = radios.find(r => r.checked && !r.disabled);
        updateCmPrice(current ? current.value : '');
      });
    }
=======
      const chosen = variantSelect.selectedOptions[0];
      if (chosen && chosen.value && chosen.dataset.sizeMode) {
        const radio = radios.find(r => r.value === chosen.dataset.sizeMode && !r.disabled);
        if (radio && !radio.checked) { radio.checked = true; refresh(); }
      }
    });
>>>>>>> origin/main
    refresh();
  }

  const year = document.getElementById('footer-year');
  if (year) year.textContent = String(new Date().getFullYear());
<<<<<<< HEAD
=======
  // Keep optional delivery fields out of the way when a saved address is selected.
>>>>>>> origin/main
  const addressOptions = document.querySelectorAll('input[name="idDiaChi"]');
  const newAddress = document.querySelector('.new-address-fields');
  if (addressOptions.length && newAddress) {
    const refreshAddress = () => {
      const selected = document.querySelector('input[name="idDiaChi"]:checked');
      const useNew = !selected || selected.value === '';
      newAddress.hidden = !useNew;
      newAddress.querySelectorAll('input,textarea').forEach(field => {
        field.required = useNew;
        field.disabled = !useNew;
      });
    };
    addressOptions.forEach(option => option.addEventListener('change', refreshAddress));
    refreshAddress();
  }
<<<<<<< HEAD
=======
  // Double-click guard is UX only; the server uses a unique checkout token.
>>>>>>> origin/main
  const checkout = document.getElementById('shop-checkout-form');
  if (checkout) checkout.addEventListener('submit', () => {
    const button = document.getElementById('shop-submit-order');
    if (button) {
      button.disabled = true;
      button.textContent = '\u0110ang g\u1eedi \u0111\u01a1n h\u00e0ng...';
    }
  });
<<<<<<< HEAD
});
=======
});
>>>>>>> origin/main
