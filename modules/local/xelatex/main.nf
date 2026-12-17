process XELATEX {
    tag { tex }

    container 'registry.gitlab.com/islandoftex/images/texlive:TL2026-2026-12-13-full'

    input:
    path tex
    path biblio
    path pictures
    path github_avatar, stageAs: 'github_avatar.jpeg'

    output:
    path "*.pdf", emit: pdf

    script:
    """
    xelatex -shell-escape ${tex}

    if [[ -f ${biblio} ]]; then
        biber ${tex.baseName}.bcf
        xelatex -shell-escape ${tex}
    fi

    xelatex -shell-escape ${tex}
    """
}
