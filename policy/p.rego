package main

import rego.v1

deny contains msg if {
  some r in input.resource_changes
  r.type == "forbidden"
  msg := "forbidden"
}
