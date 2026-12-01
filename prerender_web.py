import os
import shutil

ROUTES = {
    "projets": {
        "title": "Projets Flutter & Réalisations — Emryck Doré",
        "description": "Découvrez les applications mobiles et web développées par Emryck Doré en Flutter, Clean Architecture et Supabase.",
        "heading": "Mes Projets Flutter & Réalisations",
        "content": "Explorez les applications professionnelles et projets personnels développés par Emryck Doré : EMAP Services, portfolios interactifs, applications métier et solutions cross-platform."
    },
    "experiences": {
        "title": "Expériences Professionnelles — Emryck Doré",
        "description": "Parcours professionnel d'Emryck Doré en tant que Développeur Flutter Senior et Chef de projet digital.",
        "heading": "Expériences & Parcours Professionnel",
        "content": "Découvrez le parcours d'Emryck Doré, son expertise en développement mobile cross-platform, gestion de projets digitaux et architecture logicielle."
    },
    "contact": {
        "title": "Contactez Emryck Doré — Développeur Flutter",
        "description": "Contactez Emryck Doré pour vos projets d'applications mobiles, web ou missions de développement Flutter et chef de projet digital.",
        "heading": "Me Contacter",
        "content": "Prenez contact avec Emryck Doré via LinkedIn, GitHub ou le formulaire du portfolio pour toute opportunité ou collaboration."
    },
    "about": {
        "title": "À propos — Emryck Doré",
        "description": "En savoir plus sur Emryck Doré, développeur Flutter passionné et chef de projet digital formé à la WIS.",
        "heading": "À propos d'Emryck Doré",
        "content": "Développeur Flutter et chef de projet digital basé en France, combinant expertise technique mobile et vision produit UX/UI."
    }
}

def prerender():
    build_dir = "build/web"
    index_path = os.path.join(build_dir, "index.html")

    if not os.path.exists(index_path):
        print(f"❌ {index_path} not found. Build web first.")
        return

    with open(index_path, "r", encoding="utf-8") as f:
        template = f.read()

    for route, data in ROUTES.items():
        route_dir = os.path.join(build_dir, route)
        os.makedirs(route_dir, exist_ok=True)

        html = template
        title = data['title']
        desc = data['description']
        heading = data['heading']
        content = data['content']

        # Replace title
        html = html.replace(
            "<title>Emryck Doré | Développeur Flutter & Chef de projet digital</title>",
            f"<title>{title}</title>"
        )
        # Replace description meta
        html = html.replace(
            '<meta name="description" content="Portfolio d\'Emryck Doré, développeur Flutter senior et chef de projet digital. Spécialisé applications mobiles, web et expériences digitales. Basé en France.">',
            f'<meta name="description" content="{desc}">'
        )

        noscript_block = f"""<noscript>
  <div style="max-width: 800px; margin: 40px auto; padding: 20px; font-family: system-ui, sans-serif; line-height: 1.6;">
    <h1>{heading}</h1>
    <p>{content}</p>
    <p><a href="/portefolio/">Retour à l'accueil du portfolio d'Emryck Doré</a></p>
  </div>
</noscript>"""

        if "<noscript>" in html and "</noscript>" in html:
            start = html.find("<noscript>")
            end = html.find("</noscript>") + len("</noscript>")
            html = html[:start] + noscript_block + html[end:]

        out_path = os.path.join(route_dir, "index.html")
        with open(out_path, "w", encoding="utf-8") as f:
            f.write(html)
        print(f"✅ Prerendered route /{route} -> {out_path}")

if __name__ == "__main__":
    prerender()
