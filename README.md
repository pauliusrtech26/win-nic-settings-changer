# win-nic-settings-changer

PowerShell skriptas, kuriuo galima keisti Windows tinklo nustatymus:

- nustatyti statinį IP adresą, kaukę ir vartus (gateway)
- įjungti DHCP
- pakeisti DNS serverius
- pamatyti dabartinius nustatymus

## Kaip naudoti

1. Atsisiųsk failą `nic-changer.ps1`.
2. Atsidaryk PowerShell **kaip administratorius**.
3. Paleisk:

```powershell
powershell -ExecutionPolicy Bypass -File .\nic-changer.ps1
```

4. Įvesk adapterio pavadinimą (pvz. `Ethernet` arba `Wi-Fi`) ir pasirink veiksmą iš meniu.
