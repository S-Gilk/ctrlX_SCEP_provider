{
  "subject": {{ toJson .Subject }},
  "issuer": {{ toJson .Subject }},
  "keyUsage": ["certSign", "crlSign","keyEncipherment","dataEncipherment"],
  "basicConstraints": {
    "isCA": true,
    "maxPathLen": 0
  }
}
