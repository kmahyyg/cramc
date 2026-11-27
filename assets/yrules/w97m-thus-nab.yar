rule W97M_Thus_NAB {
  meta:
    author      = "kmahyyg@Github"
    license     = "CC BY-NC-SA 4.0 Intl"
    confidence  = "high"
    description = "Detects macro virus, ESET: W97M/Thus.NAB"
    reference   = "https://www.virustotal.com/gui/file/3fa995b53c494e2f823500cb20c6c4644bfddb13bba3ba5dd44d2782cbba15ba"
    reference_2 = "https://bbs.kafan.cn/thread-2085829-1-1.html"

  strings:
    $infection_marker          = "'APMP"
    $infection_marker_2        = "'KILL"
    $self_copy                 = "MyCode = ThisDocument.VBProject.VBComponents(1).CodeModule.Lines(1, 20)"
    $prevent_repeat_copy_check = "If .Lines(1, 1) = \"APMP\" & .Lines(1, 2) <> \"KILL\" Then"

  condition:
    all of them
}
