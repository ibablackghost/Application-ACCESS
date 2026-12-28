$ErrorActionPreference = 'Stop'

Write-Host 'Construction de CGF Access pour le Web...'
flutter pub get
flutter build web --release --no-web-resources-cdn --base-href '/'

if (-not (Test-Path 'build/web/index.html')) {
    throw 'Le build Flutter Web est incomplet : build/web/index.html est introuvable.'
}

# Le déploiement cible build/web. La configuration Vercel doit donc être
# présente dans ce dossier (et non uniquement à la racine du projet Flutter).
Copy-Item 'vercel.json' 'build/web/vercel.json' -Force

Write-Host 'Publication sur Vercel...'
vercel deploy build/web --prod
