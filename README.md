# ET FORSVAR FOR *VELDIG* SKARPE ØKSER

Abraham Lincon skal ha sagt "hvis du gir meg seks timer til å hogge et tre, vil jeg bruke de første fire kvesse øksa mi". Han sa det aldri, men her er vi likevel. Denne samlingen med verktøy er for å jobbe raskt og effektivt med tekst.

I bunn og grunn handler det om Neovim (som er et program for å skrive og redigere tekst) og Quarto, som er et program for å ta teksten du skriver her, og lage dokumentene, presentasjonene og bøkene man trenger av dem (som nettsider i `.html` eller utskrevne dokumenter i `.pdf`).

De kalles 'dotfiles' fordi nesten alle navnene på filene med innstillinger starter med `.`. Programmene kjører i terminalen, som du kan bruke gjennom Windows terminal.

Først så åpner du Windows terminal og kjører kommandoen:

```ps
wsl 
```

Da installerer du Windows Subsystem for Linux (`wsl`) på systemet ditt. For å installere selve Linux kjører du kommandoen:

```ps
wsl ~
```

Da installerer du `wsl` sin standard-Linux, som er Ubuntu. Og når du har gjort det så kan du kjøre:

```sh
./install.sh
```

Da skjer det mye, men det viktigste er at man installerer Homebrew, som igjen laster ned alle programmene jeg har bedt om. Etter det kjører Stow, som kobler sammen innstillingene i denne mappa med systemet du kjører på.
