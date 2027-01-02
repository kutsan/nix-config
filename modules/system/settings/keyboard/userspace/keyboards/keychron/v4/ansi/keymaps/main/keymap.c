#include QMK_KEYBOARD_H

// clang-format off

enum layers {
	_BASE_MAC,
	_BASE_LINUX,
	_FN1,
	_FN2,
	_SYSTEM,
};

layer_state_t layer_state_set_user(layer_state_t state) {
	return update_tri_layer_state(state, _FN1, _FN2, _SYSTEM);
}

const key_override_t delete_key_override = ko_make_basic(MOD_MASK_SHIFT, KC_BSPC, KC_DEL);

const key_override_t *key_overrides[] = {
	&delete_key_override,
};

// editorconfig-checker-disable
const uint16_t PROGMEM keymaps[][MATRIX_ROWS][MATRIX_COLS] = {
[_BASE_MAC] = LAYOUT_60_ansi(
  KC_GRV  , KC_1    , KC_2    , KC_3    , KC_4    , KC_5    , KC_6    , KC_7    , KC_8    , KC_9    , KC_0    , KC_MINS  , KC_EQL   , KC_BSPC,
  KC_TAB  , KC_Q    , KC_W    , KC_E    , KC_R    , KC_T    , KC_Y    , KC_U    , KC_I    , KC_O    , KC_P    , KC_LBRC  , KC_RBRC  , KC_BSLS,
  KC_ESC  , KC_A    , KC_S    , KC_D    , KC_F    , KC_G    , KC_H    , KC_J    , KC_K    , KC_L    , KC_SCLN , KC_QUOT  ,       KC_ENT      ,
       KC_LSFT      , KC_Z    , KC_X    , KC_C    , KC_V    , KC_B    , KC_N    , KC_M    , KC_COMM , KC_DOT  , KC_SLSH  ,      KC_RSFT      ,
  KC_LCTL , KC_LALT , KC_LGUI ,                                KC_SPC                               , KC_RGUI , MO(_FN1) , MO(_FN2) , KC_RALT
),

[_BASE_LINUX] = LAYOUT_60_ansi(
  KC_GRV  , KC_1    , KC_2    , KC_3    , KC_4    , KC_5    , KC_6    , KC_7    , KC_8    , KC_9    , KC_0    , KC_MINS  , KC_EQL   , KC_BSPC,
  KC_TAB  , KC_Q    , KC_W    , KC_E    , KC_R    , KC_T    , KC_Y    , KC_U    , KC_I    , KC_O    , KC_P    , KC_LBRC  , KC_RBRC  , KC_BSLS,
  KC_ESC  , KC_A    , KC_S    , KC_D    , KC_F    , KC_G    , KC_H    , KC_J    , KC_K    , KC_L    , KC_SCLN , KC_QUOT  ,       KC_ENT      ,
       KC_LSFT      , KC_Z    , KC_X    , KC_C    , KC_V    , KC_B    , KC_N    , KC_M    , KC_COMM , KC_DOT  , KC_SLSH  ,      KC_RSFT      ,
  KC_LCTL , KC_LGUI , KC_LALT ,                                KC_SPC                               , KC_RALT , MO(_FN1) , MO(_FN2) , KC_RGUI
),

[_FN1] = LAYOUT_60_ansi(
  _______ , KC_BRID , KC_BRIU , KC_MCTL , KC_END  , KC_NO   , KC_HOME , KC_MPRV , KC_MPLY , KC_MNXT , KC_MUTE , KC_VOLD  , KC_VOLU  , _______,
  _______ , _______ , _______ , _______ , _______ , _______ , _______ , KC_PGUP , KC_INS  , _______ , KC_PSCR , _______  , _______  , _______,
  _______ , _______ , _______ , KC_PGDN , _______ , _______ , KC_LEFT , KC_DOWN , KC_UP   , KC_RGHT , _______ , _______  ,      _______      ,
       _______      , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______  ,      _______      ,
  _______ , _______ , _______ ,                               _______                               , _______ , _______  , _______  , _______
),

[_FN2] = LAYOUT_60_ansi(
  _______ , KC_F1   , KC_F2   , KC_F3   , KC_F4   , KC_F5   , KC_F6   , KC_F7   , KC_F8   , KC_F9   , KC_F10  , KC_F11   , KC_F12   , _______,
  _______ , _______ , _______ , _______ , _______ , _______ , _______ , MS_WHLD , MS_BTN5 , MS_BTN4 , _______ , _______  , _______  , _______,
  _______ , _______ , _______ , MS_WHLU , _______ , _______ , MS_LEFT , MS_DOWN , MS_UP   , MS_RGHT , _______ , _______  ,      _______      ,
       _______      , _______ , MS_BTN1 , MS_BTN3 , MS_BTN2 , _______ , _______ , _______ , _______ , _______ , _______  ,      _______      ,
  _______ , _______ , _______ ,                               _______                               , _______ , _______  , _______  , _______
),

[_SYSTEM] = LAYOUT_60_ansi(
  _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______  , _______  , _______,
  _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______  , _______  , _______,
  _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______  ,      _______      ,
       _______      , _______ , _______ , _______ , _______ , QK_BOOT , _______ , _______ , _______ , _______ , _______  ,      _______      ,
  _______ , _______ , _______ ,                               _______                               , _______ , _______  , _______  , _______
)
};
// editorconfig-checker-enable
