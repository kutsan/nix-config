{
  flake.modules.homeManager.zed = {
    programs.zed-editor.userKeymaps = [
      # Project Panel
      {
        context = "vim_mode == normal || ProjectPanel || EmptyPane";
        bindings = {
          "space f" = "project_panel::ToggleFocus";
        };
      }

      # Pickers
      {
        context = "vim_mode == normal && !menu";
        bindings = {
          ctrl-b = "tab_switcher::OpenInActivePane";
          "space d" = "diagnostics::Deploy";
          "space k" = "zed::OpenKeymap";
          "space space" = "workspace::ReopenLastPicker";
        };
      }

      # Completions
      {
        context = "Editor && showing_completions";
        bindings = {
          tab = "editor::ContextMenuNext";
          shift-tab = "editor::ContextMenuPrevious";
          ctrl-e = "editor::Cancel";
        };
      }

      # Code Actions
      {
        context = "Editor && showing_code_actions";
        bindings = {
          tab = "editor::ContextMenuNext";
          shift-tab = "editor::ContextMenuPrevious";
        };
      }

      # Edit Predictions
      {
        context = "Editor && edit_prediction";
        unbind = {
          tab = "editor::AcceptEditPrediction";
          alt-tab = "editor::AcceptEditPrediction";
          alt-l = "editor::AcceptEditPrediction";
        };
        bindings = {
          ctrl-f = [
            "workspace::SendKeystrokes"
            "ctrl-shift-f"
          ];
          ctrl-shift-f = "editor::AcceptEditPrediction";
          ctrl-alt-f = "editor::AcceptNextWordEditPrediction";
        };
      }

      # Pane Navigation
      {
        context = "VimControl && !menu || !Editor && !Terminal";
        bindings = {
          ctrl-h = "workspace::ActivatePaneLeft";
          ctrl-l = "workspace::ActivatePaneRight";
          ctrl-k = "workspace::ActivatePaneUp";
          ctrl-j = "workspace::ActivatePaneDown";
        };
      }

      # Save
      {
        context = "Workspace";
        bindings = {
          "\\ w" = "workspace::Save";
        };
      }

      # Format
      {
        context = "Editor";
        bindings = {
          "\\ f" = "editor::Format";
        };
      }

      # Vim Surrounds
      {
        context = "vim_mode == normal && !menu";
        bindings = {
          "s a" = "vim::PushAddSurrounds";
          "s d" = "vim::PushDeleteSurrounds";
          "s r" = "vim::PushChangeSurrounds";
          "y s" = null;
          "c s" = null;
          "d s" = null;
        };
      }

      # Folds
      {
        context = "vim_mode == normal && !menu";
        bindings = {
          tab = "editor::ToggleFold";
        };
      }
    ];
  };
}
