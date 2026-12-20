# 🔑 Random_Password - Générateur de mots de passe PowerShell

![PowerShell](https://img.shields.io/badge/PowerShell-5.1%2B-blue?style=for-the-badge)
![Windows](https://img.shields.io/badge/Windows-10%2F11-0078D6?style=for-the-badge)
![Licence](https://img.shields.io/badge/Licence-MIT-green?style=for-the-badge)

Module PowerShell de génération de mots de passe aléatoires sécurisés. Le mot de passe généré est automatiquement copié dans le presse-papiers pour une utilisation immédiate. Inclut un raccourci Windows pour un accès rapide.

---

## Fonctionnalités

- Tirage cryptographique (`RandomNumberGenerator`) et caractères mélangés
- Nombre exact de majuscules, chiffres et caractères spéciaux
- Copie automatique dans le presse-papiers
- Aucun module externe

---

## Prérequis

- Windows 10 / 11
- PowerShell 5.1 ou supérieur

---

## Installation

Lancer `RandomPasswordModule.bat`. Il demande les droits administrateur, puis installe le module dans `C:\Program Files\WindowsPowerShell\Modules\`. Si la politique d'exécution bloque les modules, il la passe à `RemoteSigned`.

> **Depuis la version 1 :** la ligne `Import-Module RandomPasswordModule` ajoutée au profil PowerShell et le module `ClipboardText` ne servent plus.

---

## Utilisation

```powershell
New-RandomPassword
New-RandomPassword -Length 20 -SpecialCharacters 0
```

| Paramètre | Défaut | Description |
|-----------|--------|-------------|
| `-Length` | 16 | Longueur totale, complétée par des minuscules |
| `-Uppercase` | 3 | Nombre de majuscules |
| `-Digits` | 3 | Nombre de chiffres |
| `-SpecialCharacters` | 2 | Nombre de caractères spéciaux |

Une valeur à `0` exclut ce type de caractère.

---

## Fichiers du projet

| Fichier | Description |
|---------|-------------|
| `RandomPasswordModule.bat` | Script d'installation du module |
| `RandomPasswordModule.psd1` | Manifeste du module PowerShell |
| `RandomPasswordModule.psm1` | Code source du module |
| `Mot de passe aléatoire.lnk` | Raccourci Windows pour lancement rapide |

---

## Licence

[MIT](LICENSE) © Axolotty
