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

  const sizeForm = document.querySelector('.bracelet-sizing-form');
  if (sizeForm) {
    const radios = Array.from(sizeForm.querySelectorAll('input[name="kieuKichThuoc"]'));
    const variantField = sizeForm.querySelector('#buy-variant');
    const selectOptions = variantField && variantField.options
        ? Array.from(variantField.options).filter(o => o.value !== '')
        : [];
    const status = sizeForm.querySelector('#size-choice-message');
    const adjustable = sizeForm.querySelector('#free-range-panel');
    const button = sizeForm.querySelector('#buy-submit');
    const livePriceEl = document.getElementById('detailLivePrice');

    const colorList = sizeForm.querySelector('#colorSwatchList');
    const sizeList = sizeForm.querySelector('#sizeChipList');
    const colorLabel = sizeForm.querySelector('#selectedColorLabel');
    const sizeLabel = sizeForm.querySelector('#selectedSizeLabel');
    const stockHint = sizeForm.querySelector('#variantStockHint');

    // Gộp các nút màu trùng tên khi một màu có nhiều kích thước
    if (colorList) {
      const seenColors = new Set();
      Array.from(colorList.querySelectorAll('.swatch-btn')).forEach(btn => {
        const c = (btn.dataset.color || '').trim();
        if (seenColors.has(c)) {
          btn.remove();
        } else {
          seenColors.add(c);
        }
      });
    }

    const colorBtns = colorList ? Array.from(colorList.querySelectorAll('.swatch-btn')) : [];
    const sizeBtns = sizeList ? Array.from(sizeList.querySelectorAll('.size-chip-btn')) : [];

    let pickedColor = '';
    let pickedVariantId = '';

    const freeReady = Boolean(sizeForm.dataset.freeMin && sizeForm.dataset.freeMax);

    const updateLivePrice = (activeBtn) => {
      if (!livePriceEl) return;
      const priceText = activeBtn?.dataset?.priceText;
      if (priceText) {
        livePriceEl.textContent = priceText;
      }
    };

    const syncButtons = () => {
      const current = radios.find(r => r.checked && !r.disabled);
      const mode = current ? current.value : '';

      const validColorsForMode = new Set(
          sizeBtns
              .filter(btn => !mode || btn.dataset.sizeMode === mode)
              .map(btn => btn.dataset.color || '')
      );
      if (!pickedColor || !validColorsForMode.has(pickedColor)) {
        pickedColor = validColorsForMode.values().next().value || '';
      }

      colorBtns.forEach(btn => {
        const c = btn.dataset.color || '';
        const enabled = validColorsForMode.has(c);
        btn.disabled = !enabled;
        btn.classList.toggle('active', Boolean(pickedColor) && c === pickedColor && enabled);
      });

      sizeBtns.forEach(btn => {
        const matchesColor = !pickedColor || btn.dataset.color === pickedColor;
        const matchesMode = !mode || btn.dataset.sizeMode === mode;
        const enabled = matchesColor && matchesMode;
        btn.disabled = !enabled;
        btn.classList.toggle('active', Boolean(pickedVariantId) && btn.dataset.variantId === pickedVariantId && enabled);
      });

      let activeSizeBtn = sizeBtns.find(b => b.classList.contains('active') && !b.disabled);
      if (!activeSizeBtn) {
        activeSizeBtn = sizeBtns.find(b => !b.disabled);
        if (activeSizeBtn) {
          pickedVariantId = activeSizeBtn.dataset.variantId || '';
          activeSizeBtn.classList.add('active');
        } else {
          pickedVariantId = '';
        }
      }

      if (variantField) {
        variantField.value = pickedVariantId;
      }

      if (colorLabel) colorLabel.textContent = pickedColor || 'Chưa chọn';
      if (sizeLabel) sizeLabel.textContent = activeSizeBtn ? (activeSizeBtn.dataset.size || 'Chưa chọn') : 'Chưa chọn';
      if (stockHint) {
        stockHint.textContent = activeSizeBtn
            ? `Phiên bản này còn ${activeSizeBtn.dataset.stock} sản phẩm`
            : '';
      }
      updateLivePrice(activeSizeBtn);
    };

    const hasAnyStockVariant = sizeBtns.length > 0 || selectOptions.length > 0;
    const isAvailable = mode => {
      if (!hasAnyStockVariant) return false;
      if (mode === 'FREESIZE') return freeReady && sizeBtns.some(b => b.dataset.sizeMode === 'FREESIZE');
      return sizeBtns.some(b => b.dataset.sizeMode === mode);
    };

    radios.forEach(r => { r.disabled = !isAvailable(r.value); });

    const refresh = () => {
      const current = radios.find(r => r.checked && !r.disabled);
      const mode = current ? current.value : '';

      if (selectOptions.length) {
        selectOptions.forEach(option => {
          const visible = option.dataset.sizeMode === mode;
          option.hidden = !visible;
          option.disabled = !visible;
        });
      }

      if (pickedVariantId) {
        const matchedBtn = sizeBtns.find(b => b.dataset.variantId === pickedVariantId);
        if (!matchedBtn || (mode && matchedBtn.dataset.sizeMode !== mode)) {
          pickedVariantId = '';
          if (variantField) variantField.value = '';
        }
      }

      syncButtons();

      if (adjustable) adjustable.hidden = mode !== 'FREESIZE';
      if (button) button.disabled = !mode || !hasAnyStockVariant;

      if (status) {
        if (!mode) status.textContent = 'Sản phẩm chưa có phiên bản kích thước sẵn sàng để bán.';
        else if (mode === 'FREESIZE') status.textContent = `Phạm vi điều chỉnh: ${sizeForm.dataset.freeMin}–${sizeForm.dataset.freeMax} cm.`;
        else status.textContent = 'Chọn phiên bản màu sắc và size có sẵn phù hợp.';
      }
    };

    colorBtns.forEach(btn => {
      btn.addEventListener('click', () => {
        if (btn.disabled) return;
        pickedColor = btn.dataset.color || '';
        const matchingSize = sizeBtns.find(s => !s.disabled && s.dataset.color === pickedColor)
            || sizeBtns.find(s => !s.disabled);
        pickedVariantId = matchingSize ? (matchingSize.dataset.variantId || '') : '';
        if (variantField) variantField.value = pickedVariantId;
        syncButtons();
      });
    });

    sizeBtns.forEach(btn => {
      btn.addEventListener('click', () => {
        if (btn.disabled) return;
        pickedColor = btn.dataset.color || pickedColor;
        pickedVariantId = btn.dataset.variantId || '';
        if (variantField) variantField.value = pickedVariantId;
        syncButtons();
      });
    });

    if (!radios.some(r => r.checked && !r.disabled)) {
      const first = radios.find(r => !r.disabled);
      if (first) first.checked = true;
    }

    radios.forEach(r => r.addEventListener('change', refresh));

    if (variantField && variantField.tagName === 'SELECT') {
      variantField.addEventListener('change', () => {
        const chosen = variantField.selectedOptions[0];
        if (chosen && chosen.value && chosen.dataset.sizeMode) {
          const radio = radios.find(r => r.value === chosen.dataset.sizeMode && !r.disabled);
          if (radio && !radio.checked) { radio.checked = true; }
        }
        pickedVariantId = variantField.value || '';
        refresh();
      });
    }

    sizeForm.addEventListener('submit', (e) => {
      const activeSizeBtn = sizeBtns.find(b => b.classList.contains('active') && !b.disabled);
      if (activeSizeBtn && activeSizeBtn.dataset.variantId) {
        pickedVariantId = activeSizeBtn.dataset.variantId;
        if (variantField) variantField.value = pickedVariantId;
      }
      if (!variantField || !variantField.value) {
        e.preventDefault();
        if (status) status.textContent = 'Vui lòng chọn màu sắc và kích thước trước khi thêm vào giỏ.';
      }
    });

    refresh();
  }

  const year = document.getElementById('footer-year');
  if (year) year.textContent = String(new Date().getFullYear());

  // Keep optional delivery fields out of the way when a saved address is selected.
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

  // Double-click guard is UX only; the server uses a unique checkout token.
  const checkout = document.getElementById('shop-checkout-form');
  if (checkout) checkout.addEventListener('submit', () => {
    const button = document.getElementById('shop-submit-order');
    if (button) {
      button.disabled = true;
      button.textContent = '\u0110ang g\u1eedi \u0111\u01a1n h\u00e0ng...';
    }
  });
});