rule W97M_Marker_T {
  meta:
    author      = "kmahyyg@GitHub"
    license     = "CC BY-NC-SA 4.0 International"
    confidence  = "high"
    description = "Detects the Marker.T VBA source"
    reference   = "https://www.microsoft.com/en-us/wdsi/threats/malware-encyclopedia-description?Name=Virus:W97M/Marker.T"

  strings:
    $infection_marker  = "<- this is a marker!"
    $registry_log_flag = "HKEY_CURRENT_USER\\Software\\Microsoft\\MS Setup (ACME)\\User Info\", \"LogFile\""
    $ftp_script_path   = "\"c:\\netldx.vxd\""
    $ftp_destination   = "\"o 209.201.88.110\""
    $ftp_passwd        = "\"pass itsme@\""

  condition:
    all of them
}
