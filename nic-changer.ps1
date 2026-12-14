Get-NetAdapter | Format-Table Name, Status, MacAddress -AutoSize
$adapteris = Read-Host "Iveskite adapterio pavadinima (pvz. Ethernet)"

Write-Host "1 - Nustatyti statini IP"
Write-Host "2 - Ijungti DHCP"
Write-Host "3 - Pakeisti DNS"
Write-Host "4 - Rodyti dabartinius nustatymus"
$pasirinkimas = Read-Host "Pasirinkite"

if ($pasirinkimas -eq "1") {
    $ip = Read-Host "IP adresas (pvz. 192.168.1.50)"
    $kauke = Read-Host "Kaukes ilgis (pvz. 24)"
    $vartai = Read-Host "Vartai (pvz. 192.168.1.1)"
    Remove-NetIPAddress -InterfaceAlias $adapteris -AddressFamily IPv4 -Confirm:$false -ErrorAction SilentlyContinue
    Remove-NetRoute -InterfaceAlias $adapteris -AddressFamily IPv4 -Confirm:$false -ErrorAction SilentlyContinue
    New-NetIPAddress -InterfaceAlias $adapteris -IPAddress $ip -PrefixLength $kauke -DefaultGateway $vartai
    Write-Host "Statinis IP nustatytas"
}
elseif ($pasirinkimas -eq "2") {
    Remove-NetRoute -InterfaceAlias $adapteris -AddressFamily IPv4 -Confirm:$false -ErrorAction SilentlyContinue
    Set-NetIPInterface -InterfaceAlias $adapteris -Dhcp Enabled
    Set-DnsClientServerAddress -InterfaceAlias $adapteris -ResetServerAddresses
    Write-Host "DHCP ijungtas"
}
elseif ($pasirinkimas -eq "3") {
    $dns = Read-Host "DNS serveriai per kableli (pvz. 8.8.8.8,1.1.1.1)"
    Set-DnsClientServerAddress -InterfaceAlias $adapteris -ServerAddresses ($dns -split ",")
    Write-Host "DNS pakeistas"
}

Get-NetIPConfiguration -InterfaceAlias $adapteris
