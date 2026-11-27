;; -*- lexical-binding: t; -*-
(setq warning-minimum-level :emergency
      eldoc-box-max-pixel-height 256)
(with-eval-after-load 'base16-theme
  (add-to-list 'custom-theme-load-path
               (file-name-directory
                (locate-library "base16-material-palenight-theme"))))
(global-display-fill-column-indicator-mode 0)
(setopt display-fill-column-indicator-column 80)

(setq org-roam-capture-templates
      '(("n" "Note" plain (file "~/notes/templates/note.org")
        :target
        (file+head
         "notes/%<%Y%m%d%H%M%S>-note-${slug}.org"
         ":PROPERTIES:\n:CREATED: %T\n:LAST_MODIFIED: %T\n:END:")
        :unnarrowed t
        :empty-lines-before 1)

        ("p" "Project" plain ;; (file "~/notes/templates/project.org")
         :target
         (file+head
          "%<%Y%m%d%H%M%S>-${slug}.org"
          ":PROPERTIES:\n:CREATED: %T\n:LAST_MODIFIED: %T\n:END:")
         :unnarrowed t)

        ("i" "Index Node" plain ;; (file "~/notes/templates/index.org")
         :target
         (file+head
          "%<%Y%m%d%H%M%S>-index-${slug}.org"
          ":PROPERTIES:\n:CREATED: %T\n:LAST_MODIFIED: %T\n:END:"))

        ("d" "default" entry
         "* %?"
         :target (file+head "%<%Y-%m-%d>.org"
                            "#+title: %<%Y-%m-%d>\n"))

        ("a" "Article" plain (file "~/notes/templates/article.org")
         :target
         (file+head
          "articles/%<%Y%m%d%H%M%S>-${slug}.org"
          ":PROPERTIES:\n:CREATED: %T\n:LAST_MODIFIED: %T\n:END:")
         :unnarrowed t)

        ("r" "Reference Note" plain ;; (file "~/notes/templates/ref.org")
         :target
         (file+head
          "refs/%<%Y%m%d%H%M%S>-${slug}.org"
          ":PROPERTIES:\n:CREATED: %T\n:LAST_MODIFIED: %T\n:END:")
         :unnarrowed t
         :append t
         :empty-lines-before 1)))

(setq org-roam-dailies-capture-templates
      '(("d" "default" entry
         "* %?" :target (file+head "%<%Y-%m-%d>.org"
                                   "#+title: %<%Y-%m-%d>\n"))))

(put 'upcase-region 'disabled nil)
