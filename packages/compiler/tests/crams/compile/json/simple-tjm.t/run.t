Correctly handle types:

  $ publicodes compile . -t json -o -
  {
    "charges": {
      "type": "number",
      "unit": "€",
      "id": "945dd5d0d25598a3b3a1ae69ccb57d9d",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 0, "line": 1, "column": 1 },
        "end": { "index": 6, "line": 1, "column": 7 }
      },
      "value_mechanism": {
        "kind": "not_defined",
        "type": "number",
        "unit": "€",
        "id": "32ab3bf83f2f984416bf205eb14ec2e8",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 11, "line": 2, "column": 3 },
          "end": { "index": 116, "line": 5, "column": 18 }
        }
      },
      "chained_mechanisms": [
        {
          "kind": "not_applicable_if",
          "type": "number",
          "unit": "€",
          "id": "7a8257422bc1a9193d695bb5429dca0f",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 11, "line": 2, "column": 3 },
            "end": { "index": 27, "line": 2, "column": 19 }
          },
          "parameters": {
            "value_mechanism": {
              "kind": "expr",
              "type": "boolean",
              "id": "8302f2e86a2104e397d6e4823ba3b94b",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 30, "line": 2, "column": 22 },
                "end": { "index": 46, "line": 2, "column": 38 }
              },
              "parameters": {
                "kind": "ref",
                "type": "boolean",
                "parameters": { "rule": "auto-entrepreneur" },
                "id": "4b9bdf5bb6ea3b7b9af4cf02797ba5ac",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 30, "line": 2, "column": 22 },
                  "end": { "index": 47, "line": 2, "column": 39 }
                }
              }
            },
            "chained_mechanisms": []
          }
        },
        {
          "kind": "default",
          "type": "number",
          "unit": "€",
          "id": "5e1ddb62a295df8c3c3e8bc0047ffa11",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 50, "line": 3, "column": 3 },
            "end": { "index": 59, "line": 3, "column": 12 }
          },
          "parameters": {
            "value_mechanism": {
              "kind": "value",
              "type": "number",
              "unit": "€",
              "id": "2f0044d929ffd43b13781fd19eda7d45",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 66, "line": 4, "column": 5 },
                "end": { "index": 71, "line": 4, "column": 10 }
              },
              "parameters": {
                "value_mechanism": {
                  "kind": "expr",
                  "type": "number",
                  "unit": "€",
                  "id": "318dbd2a53f9655b86867deada394506",
                  "position": {
                    "file": "./rules.publicodes",
                    "start": { "index": 74, "line": 4, "column": 13 },
                    "end": { "index": 97, "line": 4, "column": 36 }
                  },
                  "parameters": {
                    "kind": "mul",
                    "type": "number",
                    "unit": "€",
                    "parameters": {
                      "left": {
                        "kind": "constant",
                        "type": "number",
                        "unit": "%",
                        "parameters": {
                          "kind": "const_number",
                          "value": 10.0,
                          "unit": "%"
                        },
                        "id": "4df65b0afc3bbe0d6e80570c5f49db1a",
                        "position": {
                          "file": "./rules.publicodes",
                          "start": { "index": 74, "line": 4, "column": 13 },
                          "end": { "index": 77, "line": 4, "column": 16 }
                        }
                      },
                      "right": {
                        "kind": "ref",
                        "type": "number",
                        "unit": "€",
                        "parameters": { "rule": "chiffre d'affaires" },
                        "id": "84f52880f6772d49fb3a8e8e7e247a07",
                        "position": {
                          "file": "./rules.publicodes",
                          "start": { "index": 80, "line": 4, "column": 19 },
                          "end": { "index": 98, "line": 4, "column": 37 }
                        }
                      }
                    },
                    "id": "ae69b98213f58d40bf6d5fe73989976f",
                    "position": {
                      "file": "./rules.publicodes",
                      "start": { "index": 74, "line": 4, "column": 13 },
                      "end": { "index": 98, "line": 4, "column": 37 }
                    }
                  }
                },
                "chained_mechanisms": []
              }
            },
            "chained_mechanisms": [
              {
                "kind": "floor",
                "type": "number",
                "unit": "€",
                "id": "6019616f50f3f7b0dd930241c3649181",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 103, "line": 5, "column": 5 },
                  "end": { "index": 110, "line": 5, "column": 12 }
                },
                "parameters": {
                  "value_mechanism": {
                    "kind": "expr",
                    "type": "number",
                    "unit": "€",
                    "id": "58085e5a21f2b75d4a980c107270175c",
                    "position": {
                      "file": "./rules.publicodes",
                      "start": { "index": 113, "line": 5, "column": 15 },
                      "end": { "index": 116, "line": 5, "column": 18 }
                    },
                    "parameters": {
                      "kind": "constant",
                      "type": "number",
                      "unit": "€",
                      "parameters": {
                        "kind": "const_number",
                        "value": 100.0,
                        "unit": "€"
                      },
                      "id": "59d1f55bb391ebec202dd9796a529630",
                      "position": {
                        "file": "./rules.publicodes",
                        "start": { "index": 113, "line": 5, "column": 15 },
                        "end": { "index": 117, "line": 5, "column": 19 }
                      }
                    }
                  },
                  "chained_mechanisms": []
                }
              }
            ]
          }
        }
      ]
    },
    "auto-entrepreneur": {
      "type": "boolean",
      "id": "5ff8e18608e8eb7cbc8dcbf677eea055",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 119, "line": 7, "column": 1 },
        "end": { "index": 135, "line": 7, "column": 17 }
      },
      "value_mechanism": {
        "kind": "not_defined",
        "type": "boolean",
        "id": "c2d2ad6d3bd18c8a7d61b876b830377b",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 140, "line": 8, "column": 3 },
          "end": { "index": 154, "line": 8, "column": 17 }
        }
      },
      "chained_mechanisms": [
        {
          "kind": "default",
          "type": "boolean",
          "id": "a5c1d0edd72dee5882ee407065b70239",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 140, "line": 8, "column": 3 },
            "end": { "index": 149, "line": 8, "column": 12 }
          },
          "parameters": {
            "value_mechanism": {
              "kind": "expr",
              "type": "boolean",
              "id": "b7e4ac299efe8a1b1438fcbfe8da7a1e",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 152, "line": 8, "column": 15 },
                "end": { "index": 154, "line": 8, "column": 17 }
              },
              "parameters": {
                "kind": "constant",
                "type": "boolean",
                "parameters": { "kind": "const_boolean", "value": false },
                "id": "59fd21950c289c677035d01c2bf5301a",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 152, "line": 8, "column": 15 },
                  "end": { "index": 155, "line": 8, "column": 18 }
                }
              }
            },
            "chained_mechanisms": []
          }
        }
      ]
    },
    "chiffre d'affaires": {
      "type": "number",
      "unit": "€",
      "id": "fdaad699ea97e0b12972464755003cb1",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 157, "line": 10, "column": 1 },
        "end": { "index": 174, "line": 10, "column": 18 }
      },
      "value_mechanism": {
        "kind": "value",
        "type": "number",
        "unit": "€",
        "id": "2c24cba616ec55b926c42c2065f0cb4c",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 179, "line": 11, "column": 3 },
          "end": { "index": 184, "line": 11, "column": 8 }
        },
        "parameters": {
          "value_mechanism": {
            "kind": "expr",
            "type": "number",
            "unit": "€",
            "id": "e282f16536cd4d2e04d2d15b30e19871",
            "position": {
              "file": "./rules.publicodes",
              "start": { "index": 187, "line": 11, "column": 11 },
              "end": { "index": 188, "line": 11, "column": 12 }
            },
            "parameters": {
              "kind": "constant",
              "type": "number",
              "unit": "€",
              "parameters": { "kind": "const_number", "value": 10.0 },
              "id": "dc3cb5b648ba8291a99f727fe9fb3395",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 187, "line": 11, "column": 11 },
                "end": { "index": 189, "line": 11, "column": 13 }
              }
            }
          },
          "chained_mechanisms": []
        }
      },
      "chained_mechanisms": [
        {
          "kind": "type_def",
          "type": "number",
          "unit": "€",
          "id": "6ec2c4163172bfabbd26094413859e59",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 192, "line": 12, "column": 3 },
            "end": { "index": 196, "line": 12, "column": 7 }
          },
          "parameters": { "type": "number", "unit": "€" }
        }
      ]
    }
  }
