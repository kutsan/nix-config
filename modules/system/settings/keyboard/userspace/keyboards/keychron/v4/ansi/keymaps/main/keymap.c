#include QMK_KEYBOARD_H

// clang-format off

enum layers {
	BASE,
	_FN1,
	_FN2,
	_MOUSE,
	_SYSTEM,
};

bool dip_switch_update_user(uint8_t index, bool active) {
	return false;
}

layer_state_t layer_state_set_user(layer_state_t state) {
	return update_tri_layer_state(state, _FN1, _FN2, _SYSTEM);
}

const key_override_t delete_key_override = ko_make_basic(MOD_MASK_SHIFT, KC_BSPC, KC_DEL);

const key_override_t *key_overrides[] = {
	&delete_key_override,
};

// editorconfig-checker-disable
const uint16_t PROGMEM keymaps[][MATRIX_ROWS][MATRIX_COLS] = {
[BASE] = LAYOUT_60_ansi(
  KC_GRAVE  , KC_1    , KC_2    , KC_3 , KC_4 , KC_5 , KC_6 , KC_7 , KC_8 , KC_9    , KC_0    , KC_MINS  , KC_EQL   , KC_BSPC,
  KC_TAB    , KC_Q    , KC_W    , KC_E , KC_R , KC_T , KC_Y , KC_U , KC_I , KC_O    , KC_P    , KC_LBRC  , KC_RBRC  , KC_BSLS,
  KC_ESCAPE , KC_A    , KC_S    , KC_D , KC_F , KC_G , KC_H , KC_J , KC_K , KC_L    , KC_SCLN , KC_QUOT  ,       KC_ENT      ,
        KC_LSFT       , KC_Z    , KC_X , KC_C , KC_V , KC_B , KC_N , KC_M , KC_COMM , KC_DOT  , KC_SLSH  ,      KC_RSFT      ,
  KC_LCTL   , KC_LOPT , KC_LCMD ,                     KC_SPC       ,                  KC_RCMD , MO(_FN1) , MO(_FN2) , KC_RCTL
),

[_FN1] = LAYOUT_60_ansi(
  _______ , KC_BRIGHTNESS_DOWN , KC_BRIGHTNESS_UP , KC_NO   , KC_NO   , KC_NO   , KC_NO   , KC_MPRV , KC_MPLY , KC_MNXT  , KC_MUTE , KC_VOLD , KC_VOLU , _______,
  _______ , _______            , _______          , _______ , _______ , _______ , _______ , _______ , _______ , _______  , KC_INS  , KC_PGUP , KC_HOME , _______,
  _______ , _______            , _______          , _______ , _______ , _______ , KC_LEFT , KC_DOWN , KC_UP   , KC_RIGHT , KC_PGDN , KC_END  ,      _______     ,
            _______            , _______          , _______ , _______ , _______ , _______ , _______ , _______ , _______  , _______ , KC_DEL  ,      _______     ,
  _______ , _______            , _______          ,                               _______           ,                      _______ , _______ , _______ , _______
),

[_FN2] = LAYOUT_60_ansi(
  _______ , KC_F1   , KC_F2   , KC_F3   , KC_F4   , KC_F5   , KC_F6   , KC_F7   , KC_F8      , KC_F9   , KC_F10  , KC_F11  , KC_F12  , _______,
  _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______    , _______ , _______ , _______ , _______ , _______,
  _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______    , _______ , _______ , _______ ,      _______     ,
       _______      , _______ , _______ , _______ , _______ , _______ , _______ , TG(_MOUSE) , _______ , _______ , _______ ,      _______     ,
  _______ , _______ , _______ ,                               _______           ,                        _______ , _______ , _______ , _______
),

[_MOUSE] = LAYOUT_60_ansi(
  _______    , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______,
  _______    , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______,
  TG(_MOUSE) , _______ , _______ , _______ , _______ , _______ , MS_LEFT , MS_DOWN , MS_UP   , MS_RGHT , _______ , _______ ,      _______     ,
        _______        , _______ , _______ , MS_BTN3 , MS_BTN2 , _______ , MS_WHLL , MS_WHLD , MS_WHLU , MS_WHLR , _______ ,      _______     ,
  _______    , _______ , _______ ,                               MS_BTN1           ,                     _______ , _______ , _______ , _______
),

[_SYSTEM] = LAYOUT_60_ansi(
  _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______,
  _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______,
  _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ , _______ ,      _______     ,
       _______      , _______ , _______ , _______ , _______ , QK_BOOT , _______ , _______ , _______ , _______ , _______ ,      _______     ,
  _______ , _______ , _______ ,                               _______           ,                     _______ , _______ , _______ , _______
)
};
// editorconfig-checker-enable
