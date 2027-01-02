import os
import shutil

ROUTES = {
    "expertises": {
        "title": "Expertises AMOA & Architecture Flutter — Emryck Doré (Godzyken)",
        "description": "Découvrez les expertises en assistance à maîtrise d'ouvrage, architecture technique, développement Flutter et intégration IA.",
        "heading": "Expertises AMOA & Solutions Numériques",
        "content": "Démarche d'accompagnement de bout en bout : cadrage fonctionnel, architecture Clean Architecture, ingénierie Flutter et intégration IA."
    },
    "offres": {
        "title": "Catalogue des 7 Offres d'Accompagnement — Emryck Doré (Godzyken)",
        "description": "Catalogue des 7 offres sur devis : diagnostic, AMOA, architecture logicielle, développement Flutter, intégration IA, pilotage et modernisation.",
        "heading": "Catalogue des 7 Offres d'Accompagnement (Sur devis)",
        "content": "Offres d'accompagnement sur mesure adaptées aux besoins de cadrage, conception, réalisation et gouvernance de vos projets digitaux."
    },
    "methodologie": {
        "title": "Méthodologie en 7 Phases de Mission — Emryck Doré (Godzyken)",
        "description": "Processus rigoureux en 7 phases : Découverte, Diagnostic, Cadrage, Conception, Réalisation, Validation et Livraison.",
        "heading": "Méthodologie & Démarche Projets",
        "content": "Cadre méthodologique clair définissant chaque phase de mission, les livrables associés et l'implication indispensable du client."
    },
    "realisations": {
        "title": "Réalisations & Études de Cas — Emryck Doré (Godzyken)",
        "description": "Projets en production, études de cas détaillées et prototypes d'applications web & mobiles développés par Emryck Doré.",
        "heading": "Projets & Études de Cas",
        "content": "Découvrez les réalisations concrètes : EMAP Services, portfolios interactifs, solutions métier et architectures cross-platform."
    },
    "a-propos": {
        "title": "À Propos — Emryck Doré (Godzyken)",
        "description": "Parcours professionnel, 7 compétences transversales et posture d'assistant à maîtrise d'ouvrage et d'architecte Flutter.",
        "heading": "À Propos d'Emryck Doré",
        "content": "Plus de 15 ans d'expérience dans les métiers du digital, de la formation initiale AFPA (2009) jusqu'à la maîtrise des architectures Flutter et IA."
    },
    "contact": {
        "title": "Contact B2B & Diagnostic — Emryck Doré (Godzyken)",
        "description": "Contactez Emryck Doré pour qualifier votre projet digital, obtenir un devis sur mesure ou échanger sur vos besoins AMOA et Flutter.",
        "heading": "Prendre Contact",
        "content": "Formulaire de qualification B2B sécurisé (Turnstile + RGPD) et prise de contact pour vos projets digitaux."
    },
    "diagnostic": {
        "title": "Diagnostic Technique & UX — Emryck Doré (Godzyken)",
        "description": "Module d'évaluation et de diagnostic rapide de votre projet digital, application mobile ou architecture existante.",
        "heading": "Diagnostic Technique & UX",
        "content": "Outil interactif d'analyse préalable de maturité technique, ergonomique et fonctionnelle."
    },
    "experiences": {
        "title": "Parcours & Expériences — Emryck Doré (Godzyken)",
        "description": "Historique des missions et expériences professionnelles d'Emryck Doré.",
        "heading": "Expériences & Parcours Professionnel",
        "content": "Découvrez le détail des projets, missions AMOA, développements et gouvernance menés par Emryck Doré."
    },
    "avatar": {
        "title": "Avatar 3D & Agent IA — Emryck Doré (Godzyken)",
        "description": "Assistant conversationnel et avatar 3D interactif du portfolio d'Emryck Doré.",
        "heading": "Avatar 3D & RAG IA",
        "content": "Expérience interactive 3D et agent conversationnel basé sur le parcours professionnel d'Emryck Doré."
    },
    "legal": {
        "title": "Mentions Légales & RGPD — Emryck Doré (Godzyken)",
        "description": "Mentions légales, politique de confidentialité RGPD et hébergement du portfolio d'Emryck Doré.",
        "heading": "Mentions Légales & RGPD",
        "content": "Informations réglementaires, sous-traitants techniques et droits d'accès aux données personnelles."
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
        if "<title>" in html and "</title>" in html:
            start_t = html.find("<title>")
            end_t = html.find("</title>") + len("</title>")
            html = html[:start_t] + f"<title>{title}</title>" + html[end_t:]

        noscript_block = f"""<noscript>
  <div style="max-width: 800px; margin: 40px auto; padding: 20px; font-family: system-ui, sans-serif; line-height: 1.6;">
    <h1>{heading}</h1>
    <p>{content}</p>
    <p><a href="/">Retour à l'accueil du portfolio d'Emryck Doré</a></p>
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
