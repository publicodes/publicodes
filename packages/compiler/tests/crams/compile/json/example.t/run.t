Valid json doc :

  $ publicodes compile . -t json -o -
  {
    "a": {
      "type": "number",
      "unit": "€",
      "id": "806e8704a0d0ba2e9d42cbce9f94159e",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 0, "line": 1, "column": 1 },
        "end": { "index": 0, "line": 1, "column": 1 }
      },
      "title": "A",
      "description": "la valeur A",
      "value_mechanism": {
        "kind": "value",
        "type": "number",
        "unit": "€",
        "id": "5a1502b24d557a20d3b6bf84b1ff8d47",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 5, "line": 2, "column": 3 },
          "end": { "index": 10, "line": 2, "column": 8 }
        },
        "parameters": {
          "value_mechanism": {
            "kind": "expr",
            "type": "number",
            "unit": "€",
            "id": "c74f1471f26b8c1436405c44ff8f74b9",
            "position": {
              "file": "./rules.publicodes",
              "start": { "index": 13, "line": 2, "column": 11 },
              "end": { "index": 16, "line": 2, "column": 14 }
            },
            "parameters": {
              "kind": "constant",
              "type": "number",
              "unit": "€",
              "parameters": {
                "kind": "const_number",
                "value": 10.0,
                "unit": "€"
              },
              "id": "8c53200048a761596ecae3e1e3bf0d41",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 13, "line": 2, "column": 11 },
                "end": { "index": 17, "line": 2, "column": 15 }
              }
            }
          },
          "chained_mechanisms": []
        }
      },
      "chained_mechanisms": []
    },
    "b": {
      "type": "number",
      "unit": "€",
      "id": "7ee8d67be1d3c96f7edb76f02430670e",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 56, "line": 5, "column": 1 },
        "end": { "index": 56, "line": 5, "column": 1 }
      },
      "value_mechanism": {
        "kind": "sum",
        "type": "number",
        "unit": "€",
        "id": "af3b580ee0d0f75e8d716a945dacefe7",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 61, "line": 6, "column": 3 },
          "end": { "index": 65, "line": 6, "column": 7 }
        },
        "parameters": [
          {
            "value_mechanism": {
              "kind": "value",
              "type": "number",
              "unit": "€",
              "id": "d9309f8b9a8162630be21ca13696a915",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 80, "line": 8, "column": 7 },
                "end": { "index": 85, "line": 8, "column": 12 }
              },
              "parameters": {
                "value_mechanism": {
                  "kind": "expr",
                  "type": "number",
                  "unit": "€",
                  "id": "c2bca75f0ee43050cedc4ea629210c43",
                  "position": {
                    "file": "./rules.publicodes",
                    "start": { "index": 88, "line": 8, "column": 15 },
                    "end": { "index": 88, "line": 8, "column": 15 }
                  },
                  "parameters": {
                    "kind": "ref",
                    "type": "number",
                    "unit": "€",
                    "parameters": { "rule": "a" },
                    "id": "607482e8a1a50f7f33a94672c51e4bba",
                    "position": {
                      "file": "./rules.publicodes",
                      "start": { "index": 88, "line": 8, "column": 15 },
                      "end": { "index": 89, "line": 8, "column": 16 }
                    }
                  }
                },
                "chained_mechanisms": []
              }
            },
            "chained_mechanisms": [
              {
                "kind": "context",
                "type": "number",
                "unit": "€",
                "id": "b2d755847a2b0de636071f61f1bb7186",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 96, "line": 9, "column": 7 },
                  "end": { "index": 103, "line": 9, "column": 14 }
                },
                "parameters": {
                  "a": {
                    "value_mechanism": {
                      "kind": "expr",
                      "type": "number",
                      "unit": "€",
                      "id": "d2aca2e012e71c708f697a0a018723ae",
                      "position": {
                        "file": "./rules.publicodes",
                        "start": { "index": 117, "line": 10, "column": 12 },
                        "end": { "index": 118, "line": 10, "column": 13 }
                      },
                      "parameters": {
                        "kind": "constant",
                        "type": "number",
                        "unit": "€",
                        "parameters": { "kind": "const_number", "value": 30.0 },
                        "id": "cbbb38b3c23969c6db449330c9fb3586",
                        "position": {
                          "file": "./rules.publicodes",
                          "start": { "index": 117, "line": 10, "column": 12 },
                          "end": { "index": 119, "line": 10, "column": 14 }
                        }
                      }
                    },
                    "chained_mechanisms": []
                  }
                }
              }
            ]
          },
          {
            "value_mechanism": {
              "kind": "expr",
              "type": "number",
              "unit": "€",
              "id": "e4a719f7ccef4baa14301cb64eff516d",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 126, "line": 11, "column": 7 },
                "end": { "index": 126, "line": 11, "column": 7 }
              },
              "parameters": {
                "kind": "ref",
                "type": "number",
                "unit": "€",
                "parameters": { "rule": "a" },
                "id": "4fd650849b843a93fc12a8a17768e33b",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 126, "line": 11, "column": 7 },
                  "end": { "index": 127, "line": 11, "column": 8 }
                }
              }
            },
            "chained_mechanisms": []
          },
          {
            "value_mechanism": {
              "kind": "expr",
              "type": "number",
              "unit": "€",
              "id": "68d224a62f6a42fcbbcc338a58813208",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 134, "line": 12, "column": 7 },
                "end": { "index": 134, "line": 12, "column": 7 }
              },
              "parameters": {
                "kind": "ref",
                "type": "number",
                "unit": "€",
                "parameters": { "rule": "b . c" },
                "id": "0619c80afde2af8cffee7f4efe428260",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 134, "line": 12, "column": 7 },
                  "end": { "index": 135, "line": 12, "column": 8 }
                }
              }
            },
            "chained_mechanisms": []
          }
        ]
      },
      "chained_mechanisms": []
    },
    "b . c": {
      "type": "number",
      "unit": "€",
      "id": "bfc6908f0e11c856234f2ea540832361",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 148, "line": 14, "column": 5 },
        "end": { "index": 148, "line": 14, "column": 5 }
      },
      "value_mechanism": {
        "kind": "expr",
        "type": "number",
        "unit": "€",
        "id": "fbac6e530e818315772f0f7e78e6f55d",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 151, "line": 14, "column": 8 },
          "end": { "index": 152, "line": 14, "column": 9 }
        },
        "parameters": {
          "kind": "constant",
          "type": "number",
          "unit": "€",
          "parameters": { "kind": "const_number", "value": 55.0 },
          "id": "b11107b71fb9389430e680fcb5514f4e",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 151, "line": 14, "column": 8 },
            "end": { "index": 153, "line": 14, "column": 10 }
          }
        }
      },
      "chained_mechanisms": []
    },
    "d": {
      "type": "number",
      "unit": "€",
      "id": "b805f9550ab4e474099f06905187e1da",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 154, "line": 15, "column": 1 },
        "end": { "index": 154, "line": 15, "column": 1 }
      },
      "value_mechanism": {
        "kind": "variations",
        "type": "enum",
        "id": "31e2f0d5e0309d19ae360969ba642453",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 174, "line": 17, "column": 3 },
          "end": { "index": 183, "line": 17, "column": 12 }
        },
        "parameters": {
          "conditions": [
            {
              "if": {
                "value_mechanism": {
                  "kind": "expr",
                  "type": "boolean",
                  "id": "5c4b1dc7be37c9748d781e32783dfcb5",
                  "position": {
                    "file": "./rules.publicodes",
                    "start": { "index": 196, "line": 18, "column": 11 },
                    "end": { "index": 201, "line": 18, "column": 16 }
                  },
                  "parameters": {
                    "kind": "gt",
                    "type": "boolean",
                    "parameters": {
                      "left": {
                        "kind": "ref",
                        "type": "number",
                        "unit": "€",
                        "parameters": { "rule": "a" },
                        "id": "b3db789b60d2cc2cd3b1fa0033f12c6a",
                        "position": {
                          "file": "./rules.publicodes",
                          "start": { "index": 196, "line": 18, "column": 11 },
                          "end": { "index": 197, "line": 18, "column": 12 }
                        }
                      },
                      "right": {
                        "kind": "constant",
                        "type": "number",
                        "unit": "€",
                        "parameters": { "kind": "const_number", "value": 20.0 },
                        "id": "d7f3aa0c5a448fb5365bad3bdb8d6e7e",
                        "position": {
                          "file": "./rules.publicodes",
                          "start": { "index": 200, "line": 18, "column": 15 },
                          "end": { "index": 202, "line": 18, "column": 17 }
                        }
                      }
                    },
                    "id": "3e9f5aabfb2e4591854a0c92f1ebd7e2",
                    "position": {
                      "file": "./rules.publicodes",
                      "start": { "index": 196, "line": 18, "column": 11 },
                      "end": { "index": 202, "line": 18, "column": 17 }
                    }
                  }
                },
                "chained_mechanisms": []
              },
              "then": {
                "value_mechanism": {
                  "kind": "expr",
                  "type": "number",
                  "unit": "€",
                  "id": "a972860f176784172dc0b6ad7aa764b6",
                  "position": {
                    "file": "./rules.publicodes",
                    "start": { "index": 216, "line": 19, "column": 14 },
                    "end": { "index": 219, "line": 19, "column": 17 }
                  },
                  "parameters": {
                    "kind": "constant",
                    "type": "number",
                    "unit": "€",
                    "parameters": {
                      "kind": "const_number",
                      "value": 20.0,
                      "unit": "€"
                    },
                    "id": "aaa25f4d8aa80b47f775e710e30192cd",
                    "position": {
                      "file": "./rules.publicodes",
                      "start": { "index": 216, "line": 19, "column": 14 },
                      "end": { "index": 220, "line": 19, "column": 18 }
                    }
                  }
                },
                "chained_mechanisms": []
              }
            },
            {
              "if": {
                "value_mechanism": {
                  "kind": "expr",
                  "type": "boolean",
                  "id": "c8f4ec8e1c049435294ca0d09c40bbf9",
                  "position": {
                    "file": "./rules.publicodes",
                    "start": { "index": 231, "line": 20, "column": 11 },
                    "end": { "index": 235, "line": 20, "column": 15 }
                  },
                  "parameters": {
                    "kind": "gt",
                    "type": "boolean",
                    "parameters": {
                      "left": {
                        "kind": "ref",
                        "type": "number",
                        "unit": "€",
                        "parameters": { "rule": "a" },
                        "id": "85ed9e46d68d10be3651ce2d1839fa5c",
                        "position": {
                          "file": "./rules.publicodes",
                          "start": { "index": 231, "line": 20, "column": 11 },
                          "end": { "index": 232, "line": 20, "column": 12 }
                        }
                      },
                      "right": {
                        "kind": "constant",
                        "type": "number",
                        "unit": "€",
                        "parameters": { "kind": "const_number", "value": 5.0 },
                        "id": "2d28879da7cf4680704d99a1424281ed",
                        "position": {
                          "file": "./rules.publicodes",
                          "start": { "index": 235, "line": 20, "column": 15 },
                          "end": { "index": 236, "line": 20, "column": 16 }
                        }
                      }
                    },
                    "id": "78a1c83468d98579acf02c7aed917ddc",
                    "position": {
                      "file": "./rules.publicodes",
                      "start": { "index": 231, "line": 20, "column": 11 },
                      "end": { "index": 236, "line": 20, "column": 16 }
                    }
                  }
                },
                "chained_mechanisms": []
              },
              "then": {
                "value_mechanism": {
                  "kind": "expr",
                  "type": "number",
                  "unit": "€",
                  "id": "8604d22e7441a4aff77601caea11aaea",
                  "position": {
                    "file": "./rules.publicodes",
                    "start": { "index": 250, "line": 21, "column": 14 },
                    "end": { "index": 252, "line": 21, "column": 16 }
                  },
                  "parameters": {
                    "kind": "constant",
                    "type": "number",
                    "unit": "€",
                    "parameters": {
                      "kind": "const_number",
                      "value": 5.0,
                      "unit": "€"
                    },
                    "id": "ba827429653151b7b75a1fa3b9435406",
                    "position": {
                      "file": "./rules.publicodes",
                      "start": { "index": 250, "line": 21, "column": 14 },
                      "end": { "index": 253, "line": 21, "column": 17 }
                    }
                  }
                },
                "chained_mechanisms": []
              }
            }
          ],
          "else": {
            "value_mechanism": {
              "kind": "expr",
              "type": "number",
              "unit": "€",
              "id": "f80c8c8650969677e29bd5f854ae13a0",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 267, "line": 22, "column": 14 },
                "end": { "index": 267, "line": 22, "column": 14 }
              },
              "parameters": {
                "kind": "constant",
                "type": "number",
                "unit": "€",
                "parameters": { "kind": "const_number", "value": 0.0 },
                "id": "d55e2265821f803a64844f20cc15fecd",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 267, "line": 22, "column": 14 },
                  "end": { "index": 268, "line": 22, "column": 15 }
                }
              }
            },
            "chained_mechanisms": []
          }
        }
      },
      "chained_mechanisms": [
        {
          "kind": "type_def",
          "type": "number",
          "unit": "€",
          "id": "529fe9973cc37c5f0101dc785b35ca6d",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 159, "line": 16, "column": 3 },
            "end": { "index": 162, "line": 16, "column": 6 }
          },
          "parameters": { "type": "number" }
        }
      ]
    },
    "e": {
      "type": "number",
      "unit": "€",
      "id": "1edef42122c02acab71bb307fc2e4bb5",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 269, "line": 23, "column": 1 },
        "end": { "index": 269, "line": 23, "column": 1 }
      },
      "public": true,
      "meta": { "une meta": "23", "une autre meta": "42" },
      "value_mechanism": {
        "kind": "value",
        "type": "number",
        "unit": "€",
        "id": "43fa0755913a721f1fc5fba1284c8464",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 336, "line": 28, "column": 3 },
          "end": { "index": 341, "line": 28, "column": 8 }
        },
        "parameters": {
          "value_mechanism": {
            "kind": "expr",
            "type": "number",
            "unit": "€",
            "id": "83b1a78c17acf5760e77143018f4c77c",
            "position": {
              "file": "./rules.publicodes",
              "start": { "index": 344, "line": 28, "column": 11 },
              "end": { "index": 348, "line": 28, "column": 15 }
            },
            "parameters": {
              "kind": "add",
              "type": "number",
              "unit": "€",
              "parameters": {
                "left": {
                  "kind": "ref",
                  "type": "number",
                  "unit": "€",
                  "parameters": { "rule": "a" },
                  "id": "9be2e75819f7db42f75121c6d6433b89",
                  "position": {
                    "file": "./rules.publicodes",
                    "start": { "index": 344, "line": 28, "column": 11 },
                    "end": { "index": 345, "line": 28, "column": 12 }
                  }
                },
                "right": {
                  "kind": "ref",
                  "type": "number",
                  "unit": "€",
                  "parameters": { "rule": "b" },
                  "id": "2ef088a137d75c50707049c690c2f01a",
                  "position": {
                    "file": "./rules.publicodes",
                    "start": { "index": 348, "line": 28, "column": 15 },
                    "end": { "index": 349, "line": 28, "column": 16 }
                  }
                }
              },
              "id": "9a680db42b58c703053d621e7191e015",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 344, "line": 28, "column": 11 },
                "end": { "index": 349, "line": 28, "column": 16 }
              }
            }
          },
          "chained_mechanisms": []
        }
      },
      "chained_mechanisms": []
    },
    "f": {
      "type": "number",
      "unit": "€",
      "id": "0d3fa30306532a0c02f686c7a7739b28",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 350, "line": 29, "column": 1 },
        "end": { "index": 350, "line": 29, "column": 1 }
      },
      "value_mechanism": {
        "kind": "expr",
        "type": "number",
        "unit": "€",
        "id": "e1975e31970fbff8c279438ca97a6140",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 353, "line": 29, "column": 4 },
          "end": { "index": 354, "line": 29, "column": 5 }
        },
        "parameters": {
          "kind": "neg",
          "type": "number",
          "unit": "€",
          "parameters": {
            "kind": "ref",
            "type": "number",
            "unit": "€",
            "parameters": { "rule": "e" },
            "id": "ea02a8ba13e92750eaa1c6daee71a830",
            "position": {
              "file": "./rules.publicodes",
              "start": { "index": 354, "line": 29, "column": 5 },
              "end": { "index": 355, "line": 29, "column": 6 }
            }
          },
          "id": "afebb17f3986bbf956d14603535413a1",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 353, "line": 29, "column": 4 },
            "end": { "index": 355, "line": 29, "column": 6 }
          }
        }
      },
      "chained_mechanisms": []
    },
    "g": {
      "type": "number",
      "unit": "€",
      "id": "952657ce75a502369faefe2950bf913e",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 356, "line": 30, "column": 1 },
        "end": { "index": 356, "line": 30, "column": 1 }
      },
      "value_mechanism": {
        "kind": "value",
        "type": "number",
        "unit": "€",
        "id": "1ca1bbe5826ca4ae9cc280464302835b",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 361, "line": 31, "column": 3 },
          "end": { "index": 366, "line": 31, "column": 8 }
        },
        "parameters": {
          "value_mechanism": {
            "kind": "expr",
            "type": "number",
            "unit": "€",
            "id": "4ad51de937e33d5523c02d03c5f2eb3e",
            "position": {
              "file": "./rules.publicodes",
              "start": { "index": 369, "line": 31, "column": 11 },
              "end": { "index": 376, "line": 31, "column": 18 }
            },
            "parameters": {
              "kind": "add",
              "type": "number",
              "unit": "€",
              "parameters": {
                "left": {
                  "kind": "ref",
                  "type": "number",
                  "unit": "€",
                  "parameters": { "rule": "b" },
                  "id": "ec34c2632f530167d897fdea46c00755",
                  "position": {
                    "file": "./rules.publicodes",
                    "start": { "index": 369, "line": 31, "column": 11 },
                    "end": { "index": 370, "line": 31, "column": 12 }
                  }
                },
                "right": {
                  "kind": "ref",
                  "type": "number",
                  "unit": "€",
                  "parameters": { "rule": "g . here" },
                  "id": "e6d37e231ed7853fc48ebf4549a2d0b5",
                  "position": {
                    "file": "./rules.publicodes",
                    "start": { "index": 373, "line": 31, "column": 15 },
                    "end": { "index": 377, "line": 31, "column": 19 }
                  }
                }
              },
              "id": "08ecce99ccb92d3a0a1ac628f7003c3d",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 369, "line": 31, "column": 11 },
                "end": { "index": 377, "line": 31, "column": 19 }
              }
            }
          },
          "chained_mechanisms": []
        }
      },
      "chained_mechanisms": [
        {
          "kind": "context",
          "type": "number",
          "unit": "€",
          "id": "6aee2f3b60ce4f73f7e4e2fa315eb939",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 400, "line": 34, "column": 3 },
            "end": { "index": 407, "line": 34, "column": 10 }
          },
          "parameters": {
            "a": {
              "value_mechanism": {
                "kind": "expr",
                "type": "number",
                "unit": "€",
                "id": "bad8d12ca7d322a4f9cef52645b3701e",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 417, "line": 35, "column": 8 },
                  "end": { "index": 417, "line": 35, "column": 8 }
                },
                "parameters": {
                  "kind": "constant",
                  "type": "number",
                  "unit": "€",
                  "parameters": { "kind": "const_number", "value": 2.0 },
                  "id": "70bc91a79e650a3de1a13547ecfdb162",
                  "position": {
                    "file": "./rules.publicodes",
                    "start": { "index": 417, "line": 35, "column": 8 },
                    "end": { "index": 418, "line": 35, "column": 9 }
                  }
                }
              },
              "chained_mechanisms": []
            },
            "b . c": {
              "value_mechanism": {
                "kind": "expr",
                "type": "number",
                "unit": "€",
                "id": "51d258b11517e4308afeb72c6a77b336",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 430, "line": 36, "column": 12 },
                  "end": { "index": 430, "line": 36, "column": 12 }
                },
                "parameters": {
                  "kind": "constant",
                  "type": "number",
                  "unit": "€",
                  "parameters": { "kind": "const_number", "value": 3.0 },
                  "id": "d4d008305cadabcdc6037e13a7389c14",
                  "position": {
                    "file": "./rules.publicodes",
                    "start": { "index": 430, "line": 36, "column": 12 },
                    "end": { "index": 431, "line": 36, "column": 13 }
                  }
                }
              },
              "chained_mechanisms": []
            },
            "g . here": {
              "value_mechanism": {
                "kind": "expr",
                "type": "number",
                "unit": "€",
                "id": "a13cb227d0f889bb8e472e97141d2004",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 442, "line": 37, "column": 11 },
                  "end": { "index": 442, "line": 37, "column": 11 }
                },
                "parameters": {
                  "kind": "constant",
                  "type": "number",
                  "unit": "€",
                  "parameters": { "kind": "const_number", "value": 9.0 },
                  "id": "ea172deda873744cd84d66c80ab87331",
                  "position": {
                    "file": "./rules.publicodes",
                    "start": { "index": 442, "line": 37, "column": 11 },
                    "end": { "index": 443, "line": 37, "column": 12 }
                  }
                }
              },
              "chained_mechanisms": []
            }
          }
        }
      ]
    },
    "g . here": {
      "type": "number",
      "unit": "€",
      "id": "04873c914012fe20566b5e403369309b",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 390, "line": 33, "column": 5 },
        "end": { "index": 393, "line": 33, "column": 8 }
      },
      "value_mechanism": {
        "kind": "expr",
        "type": "number",
        "unit": "€",
        "id": "b0efb4ba5df445514831ee15154f7b7a",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 396, "line": 33, "column": 11 },
          "end": { "index": 396, "line": 33, "column": 11 }
        },
        "parameters": {
          "kind": "constant",
          "type": "number",
          "unit": "€",
          "parameters": { "kind": "const_number", "value": 5.0 },
          "id": "7e070350e9f6c4d8c975a188e3fa4d21",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 396, "line": 33, "column": 11 },
            "end": { "index": 397, "line": 33, "column": 12 }
          }
        }
      },
      "chained_mechanisms": []
    },
    "h": {
      "type": "number",
      "unit": "aucune",
      "id": "a873ee6a3f387ed2184e5dc35a93f0a8",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 444, "line": 38, "column": 1 },
        "end": { "index": 444, "line": 38, "column": 1 }
      },
      "value_mechanism": {
        "kind": "value",
        "type": "number",
        "unit": "aucune",
        "id": "35d43e7441c7924cef83732eab21b96c",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 449, "line": 39, "column": 3 },
          "end": { "index": 454, "line": 39, "column": 8 }
        },
        "parameters": {
          "value_mechanism": {
            "kind": "expr",
            "type": "number",
            "unit": "aucune",
            "id": "ba13ad44488e1ac0c88acec92caf8190",
            "position": {
              "file": "./rules.publicodes",
              "start": { "index": 457, "line": 39, "column": 11 },
              "end": { "index": 458, "line": 39, "column": 12 }
            },
            "parameters": {
              "kind": "constant",
              "type": "number",
              "unit": "aucune",
              "parameters": { "kind": "const_number", "value": 30.0 },
              "id": "6160c0395a8f8ab524dcb2b05a96ef2d",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 457, "line": 39, "column": 11 },
                "end": { "index": 459, "line": 39, "column": 13 }
              }
            }
          },
          "chained_mechanisms": []
        }
      },
      "chained_mechanisms": [
        {
          "kind": "applicable_if",
          "type": "number",
          "unit": "aucune",
          "id": "39b29728296e2cc1b4d11e0a4a45e25f",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 462, "line": 40, "column": 3 },
            "end": { "index": 474, "line": 40, "column": 15 }
          },
          "parameters": {
            "value_mechanism": {
              "kind": "expr",
              "type": "boolean",
              "id": "3fdcbafe628a1935ea1543e3e5d1766c",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 477, "line": 40, "column": 18 },
                "end": { "index": 482, "line": 40, "column": 23 }
              },
              "parameters": {
                "kind": "gt",
                "type": "boolean",
                "parameters": {
                  "left": {
                    "kind": "ref",
                    "type": "number",
                    "unit": "€",
                    "parameters": { "rule": "g" },
                    "id": "d352c3c8c35a48e08bc0a2b72baaf34c",
                    "position": {
                      "file": "./rules.publicodes",
                      "start": { "index": 477, "line": 40, "column": 18 },
                      "end": { "index": 478, "line": 40, "column": 19 }
                    }
                  },
                  "right": {
                    "kind": "constant",
                    "type": "number",
                    "unit": "€",
                    "parameters": { "kind": "const_number", "value": 20.0 },
                    "id": "8bf3bcd66982408fdac9409788b5130b",
                    "position": {
                      "file": "./rules.publicodes",
                      "start": { "index": 481, "line": 40, "column": 22 },
                      "end": { "index": 483, "line": 40, "column": 24 }
                    }
                  }
                },
                "id": "4206ec76ab8b78e1e846fceaf1a6d56d",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 477, "line": 40, "column": 18 },
                  "end": { "index": 483, "line": 40, "column": 24 }
                }
              }
            },
            "chained_mechanisms": []
          }
        }
      ]
    },
    "i": {
      "type": "number",
      "unit": "aucune",
      "id": "fc9d09d48ec15f5372b25c2be39b0305",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 484, "line": 41, "column": 1 },
        "end": { "index": 484, "line": 41, "column": 1 }
      },
      "value_mechanism": {
        "kind": "value",
        "type": "number",
        "unit": "aucune",
        "id": "c5e75a6765b3a6acf3ac4b0a3426a3ff",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 489, "line": 42, "column": 3 },
          "end": { "index": 494, "line": 42, "column": 8 }
        },
        "parameters": {
          "value_mechanism": {
            "kind": "expr",
            "type": "number",
            "unit": "aucune",
            "id": "5ce095ead6d17e7566d6c247acef5000",
            "position": {
              "file": "./rules.publicodes",
              "start": { "index": 497, "line": 42, "column": 11 },
              "end": { "index": 498, "line": 42, "column": 12 }
            },
            "parameters": {
              "kind": "constant",
              "type": "number",
              "unit": "aucune",
              "parameters": { "kind": "const_number", "value": 30.0 },
              "id": "0ac14150e7642a3985c11859d84a1a31",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 497, "line": 42, "column": 11 },
                "end": { "index": 499, "line": 42, "column": 13 }
              }
            }
          },
          "chained_mechanisms": []
        }
      },
      "chained_mechanisms": [
        {
          "kind": "not_applicable_if",
          "type": "number",
          "unit": "aucune",
          "id": "1bc64045dbe0fa998ca46b829d93582a",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 502, "line": 43, "column": 3 },
            "end": { "index": 518, "line": 43, "column": 19 }
          },
          "parameters": {
            "value_mechanism": {
              "kind": "expr",
              "type": "boolean",
              "id": "86fbe138e9d965577a65ba6f28eeb7b6",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 521, "line": 43, "column": 22 },
                "end": { "index": 526, "line": 43, "column": 27 }
              },
              "parameters": {
                "kind": "gt",
                "type": "boolean",
                "parameters": {
                  "left": {
                    "kind": "ref",
                    "type": "number",
                    "unit": "€",
                    "parameters": { "rule": "g" },
                    "id": "0a67dc065b57d1803c14b8ab845da1c8",
                    "position": {
                      "file": "./rules.publicodes",
                      "start": { "index": 521, "line": 43, "column": 22 },
                      "end": { "index": 522, "line": 43, "column": 23 }
                    }
                  },
                  "right": {
                    "kind": "constant",
                    "type": "number",
                    "unit": "€",
                    "parameters": { "kind": "const_number", "value": 20.0 },
                    "id": "22d9f8357c2091866956ba7b9efba8c0",
                    "position": {
                      "file": "./rules.publicodes",
                      "start": { "index": 525, "line": 43, "column": 26 },
                      "end": { "index": 527, "line": 43, "column": 28 }
                    }
                  }
                },
                "id": "4e8f3c7e54a41ef1516e23c3de9d3480",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 521, "line": 43, "column": 22 },
                  "end": { "index": 527, "line": 43, "column": 28 }
                }
              }
            },
            "chained_mechanisms": []
          }
        }
      ]
    },
    "j": {
      "type": "number",
      "unit": "aucune",
      "id": "f908b43d24058caa2b466a2dec01dfcf",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 528, "line": 44, "column": 1 },
        "end": { "index": 528, "line": 44, "column": 1 }
      },
      "value_mechanism": {
        "kind": "not_defined",
        "type": "number",
        "unit": "aucune",
        "id": "ed282c7af3158bb37ca9ca3594e174c1",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 533, "line": 45, "column": 3 },
          "end": { "index": 561, "line": 46, "column": 16 }
        }
      },
      "chained_mechanisms": [
        {
          "kind": "type_def",
          "type": "number",
          "unit": "aucune",
          "id": "f0fc44614472f2411212b3b9322355a4",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 533, "line": 45, "column": 3 },
            "end": { "index": 536, "line": 45, "column": 6 }
          },
          "parameters": { "type": "number" }
        },
        {
          "kind": "default",
          "type": "number",
          "unit": "aucune",
          "id": "1f587736b64cef6029098dfc0693bb85",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 548, "line": 46, "column": 3 },
            "end": { "index": 557, "line": 46, "column": 12 }
          },
          "parameters": {
            "value_mechanism": {
              "kind": "expr",
              "type": "number",
              "unit": "aucune",
              "id": "84df7d804a45ff606ee13a96911d8a67",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 560, "line": 46, "column": 15 },
                "end": { "index": 561, "line": 46, "column": 16 }
              },
              "parameters": {
                "kind": "constant",
                "type": "number",
                "unit": "aucune",
                "parameters": { "kind": "const_number", "value": 20.0 },
                "id": "e5d045027455ff26040f109c5564cb35",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 560, "line": 46, "column": 15 },
                  "end": { "index": 562, "line": 46, "column": 17 }
                }
              }
            },
            "chained_mechanisms": []
          }
        }
      ]
    },
    "k": {
      "type": "number",
      "unit": "aucune",
      "id": "1adc3c522e63676241fa9249cb8337a1",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 563, "line": 47, "column": 1 },
        "end": { "index": 563, "line": 47, "column": 1 }
      },
      "value_mechanism": {
        "kind": "value",
        "type": "number",
        "unit": "aucune",
        "id": "c182dadade59473e4513f318d58d359a",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 568, "line": 48, "column": 3 },
          "end": { "index": 573, "line": 48, "column": 8 }
        },
        "parameters": {
          "value_mechanism": {
            "kind": "expr",
            "type": "number",
            "unit": "aucune",
            "id": "cd721d4fcfcc8f9609ec43fc77fca9b4",
            "position": {
              "file": "./rules.publicodes",
              "start": { "index": 576, "line": 48, "column": 11 },
              "end": { "index": 576, "line": 48, "column": 11 }
            },
            "parameters": {
              "kind": "constant",
              "type": "number",
              "unit": "aucune",
              "parameters": { "kind": "const_number", "value": 4.0 },
              "id": "0b466fb90c009cb71c7e069063d77d6a",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 576, "line": 48, "column": 11 },
                "end": { "index": 577, "line": 48, "column": 12 }
              }
            }
          },
          "chained_mechanisms": []
        }
      },
      "chained_mechanisms": [
        {
          "kind": "ceiling",
          "type": "number",
          "unit": "aucune",
          "id": "cbffa577b5ef6590fc331ae722581f52",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 580, "line": 49, "column": 3 },
            "end": { "index": 586, "line": 49, "column": 9 }
          },
          "parameters": {
            "value_mechanism": {
              "kind": "expr",
              "type": "number",
              "unit": "aucune",
              "id": "d5ce8897c6b6a25996543675a152f86b",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 589, "line": 49, "column": 12 },
                "end": { "index": 591, "line": 49, "column": 14 }
              },
              "parameters": {
                "kind": "constant",
                "type": "number",
                "unit": "aucune",
                "parameters": { "kind": "const_number", "value": 2.3 },
                "id": "64bde61212d177b7485e3acc6cd75993",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 589, "line": 49, "column": 12 },
                  "end": { "index": 592, "line": 49, "column": 15 }
                }
              }
            },
            "chained_mechanisms": []
          }
        }
      ]
    },
    "l": {
      "type": "number",
      "unit": "aucune",
      "id": "a5b8a8a1af617f26a9021e657a8817e8",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 593, "line": 50, "column": 1 },
        "end": { "index": 593, "line": 50, "column": 1 }
      },
      "value_mechanism": {
        "kind": "value",
        "type": "number",
        "unit": "aucune",
        "id": "f96c7bd9a4ecf1e36b765ef3216367aa",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 598, "line": 51, "column": 3 },
          "end": { "index": 603, "line": 51, "column": 8 }
        },
        "parameters": {
          "value_mechanism": {
            "kind": "expr",
            "type": "number",
            "unit": "aucune",
            "id": "c796b16d2d083caeb55a7c78b5bc2600",
            "position": {
              "file": "./rules.publicodes",
              "start": { "index": 606, "line": 51, "column": 11 },
              "end": { "index": 606, "line": 51, "column": 11 }
            },
            "parameters": {
              "kind": "constant",
              "type": "number",
              "unit": "aucune",
              "parameters": { "kind": "const_number", "value": 2.0 },
              "id": "7d2d86b774a2e716038399da627aa9cd",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 606, "line": 51, "column": 11 },
                "end": { "index": 607, "line": 51, "column": 12 }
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
          "unit": "aucune",
          "id": "6e269c21a93d755d255f57d7b83b7340",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 610, "line": 52, "column": 3 },
            "end": { "index": 617, "line": 52, "column": 10 }
          },
          "parameters": {
            "value_mechanism": {
              "kind": "expr",
              "type": "number",
              "unit": "aucune",
              "id": "378eb44631c56c19d80e8e0d377e8975",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 620, "line": 52, "column": 13 },
                "end": { "index": 620, "line": 52, "column": 13 }
              },
              "parameters": {
                "kind": "constant",
                "type": "number",
                "unit": "aucune",
                "parameters": { "kind": "const_number", "value": 3.0 },
                "id": "f109c2fe444e06719d9f110fe1cc064c",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 620, "line": 52, "column": 13 },
                  "end": { "index": 621, "line": 52, "column": 14 }
                }
              }
            },
            "chained_mechanisms": []
          }
        }
      ]
    },
    "m": {
      "type": "number",
      "unit": "aucune",
      "id": "feb0419b5ba3943aedd3daad71c8ca70",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 622, "line": 53, "column": 1 },
        "end": { "index": 622, "line": 53, "column": 1 }
      },
      "value_mechanism": {
        "kind": "not_defined",
        "type": "number",
        "unit": "aucune",
        "id": "5406acb47c400416d4bf2a80a64d7c6a",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 627, "line": 54, "column": 3 },
          "end": { "index": 638, "line": 54, "column": 14 }
        }
      },
      "chained_mechanisms": [
        {
          "kind": "round_nearest",
          "type": "number",
          "unit": "aucune",
          "id": "8d5540fd0d1c6d8cf6546ac4daaddb77",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 627, "line": 54, "column": 3 },
            "end": { "index": 633, "line": 54, "column": 9 }
          },
          "parameters": {
            "value_mechanism": {
              "kind": "expr",
              "type": "number",
              "unit": "aucune",
              "id": "19b81eaaaba9da35c16c50dcd0acea17",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 636, "line": 54, "column": 12 },
                "end": { "index": 638, "line": 54, "column": 14 }
              },
              "parameters": {
                "kind": "constant",
                "type": "number",
                "unit": "aucune",
                "parameters": { "kind": "const_number", "value": 2.3 },
                "id": "b4deafa85c38cdc602b0c120fc8d2211",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 636, "line": 54, "column": 12 },
                  "end": { "index": 639, "line": 54, "column": 15 }
                }
              }
            },
            "chained_mechanisms": []
          }
        }
      ]
    },
    "n": {
      "type": "number",
      "unit": "aucune",
      "id": "bc2956781cef1d6b192a53f236957ce4",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 640, "line": 55, "column": 1 },
        "end": { "index": 640, "line": 55, "column": 1 }
      },
      "value_mechanism": {
        "kind": "not_defined",
        "type": "number",
        "unit": "aucune",
        "id": "3845f322834ca830e57c8997bd012476",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 645, "line": 56, "column": 3 },
          "end": { "index": 670, "line": 56, "column": 28 }
        }
      },
      "chained_mechanisms": [
        {
          "kind": "round_down",
          "type": "number",
          "unit": "aucune",
          "id": "678bf07e09565916a3f61acb89de8d54",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 645, "line": 56, "column": 3 },
            "end": { "index": 665, "line": 56, "column": 23 }
          },
          "parameters": {
            "value_mechanism": {
              "kind": "expr",
              "type": "number",
              "unit": "aucune",
              "id": "7dcf7c1e83a5857fada6e7985960794b",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 668, "line": 56, "column": 26 },
                "end": { "index": 670, "line": 56, "column": 28 }
              },
              "parameters": {
                "kind": "constant",
                "type": "number",
                "unit": "aucune",
                "parameters": { "kind": "const_number", "value": 2.3 },
                "id": "dfb36252a0bc10b16ced275825540b0d",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 668, "line": 56, "column": 26 },
                  "end": { "index": 671, "line": 56, "column": 29 }
                }
              }
            },
            "chained_mechanisms": []
          }
        }
      ]
    },
    "o": {
      "type": "number",
      "unit": "aucune",
      "id": "2e34e40ae3e1e5f74ea181ba6d14615a",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 672, "line": 57, "column": 1 },
        "end": { "index": 672, "line": 57, "column": 1 }
      },
      "value_mechanism": {
        "kind": "not_defined",
        "type": "number",
        "unit": "aucune",
        "id": "63e7e5b054395406113171ff8c23acbc",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 677, "line": 58, "column": 3 },
          "end": { "index": 701, "line": 58, "column": 27 }
        }
      },
      "chained_mechanisms": [
        {
          "kind": "round_up",
          "type": "number",
          "unit": "aucune",
          "id": "7349f6b8921332c6222b2649ebba9b69",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 677, "line": 58, "column": 3 },
            "end": { "index": 696, "line": 58, "column": 22 }
          },
          "parameters": {
            "value_mechanism": {
              "kind": "expr",
              "type": "number",
              "unit": "aucune",
              "id": "974a73fb25bfb3b0e5c598b50593ae96",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 699, "line": 58, "column": 25 },
                "end": { "index": 701, "line": 58, "column": 27 }
              },
              "parameters": {
                "kind": "constant",
                "type": "number",
                "unit": "aucune",
                "parameters": { "kind": "const_number", "value": 2.3 },
                "id": "0d24e8b18fc3c30944b34f9a5a2b17d1",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 699, "line": 58, "column": 25 },
                  "end": { "index": 702, "line": 58, "column": 28 }
                }
              }
            },
            "chained_mechanisms": []
          }
        }
      ]
    }
  }

  $ publicodes compile . -o - | ../../../scripts/get_functions.awk
  
  function _______e(ctx, params, ctxValue) {
    return /** @type {number} */ (
      $ret("7f5c473921e0b93ac22b71f77d5d55bd", ctx, $cond(
        $ret("7f5c473921e0b93ac22b71f77d5d55bd", ctx, (isNotDefined($ret("7f5c473921e0b93ac22b71f77d5d55bd", ctx, ctxValue)))), () => $ret("7f5c473921e0b93ac22b71f77d5d55bd", ctx, $ref("e", _e, ctx, params)), () => $ret("7f5c473921e0b93ac22b71f77d5d55bd", ctx, ctxValue)))
    )
  
  function _a(ctx, params, ctxValue) {
    return /** @type {10.000000} */ (
      $ret("5a1502b24d557a20d3b6bf84b1ff8d47", ctx, $cond(
        $ret("5a1502b24d557a20d3b6bf84b1ff8d47", ctx, (isNotDefined($ret("5a1502b24d557a20d3b6bf84b1ff8d47", ctx, ctxValue)))), () => $ret("8c53200048a761596ecae3e1e3bf0d41", ctx, 10.), () => $ret("5a1502b24d557a20d3b6bf84b1ff8d47", ctx, ctxValue)))
    )
  
  function _b(ctx, params, ctxValue) {
    return /** @type {number} */ (
      $ret("af3b580ee0d0f75e8d716a945dacefe7", ctx, $cond(
        $ret("af3b580ee0d0f75e8d716a945dacefe7", ctx, (isNotDefined($ret("af3b580ee0d0f75e8d716a945dacefe7", ctx, ctxValue)))), () => $ret("af3b580ee0d0f75e8d716a945dacefe7", ctx, $add(
          $ret("af3b580ee0d0f75e8d716a945dacefe7", ctx, $add(
            $ret("b2d755847a2b0de636071f61f1bb7186", ctx, ((ctx) => $ret("607482e8a1a50f7f33a94672c51e4bba", ctx, $ref("a", _a, ctx, params)))(
            			{
            				...ctx,
            				_context_stack: ctx._context_stack + "-b2d755847a2b0de636071f61f1bb7186",
            					"a": $ret("cbbb38b3c23969c6db449330c9fb3586", ctx, 30.),
            			}
            		)),
            $ret("4fd650849b843a93fc12a8a17768e33b", ctx, $ref("a", _a, ctx, params)))),
          $ret("0619c80afde2af8cffee7f4efe428260", ctx, $ref("b . c", _b_·_c, ctx, params)))), () => $ret("af3b580ee0d0f75e8d716a945dacefe7", ctx, ctxValue)))
    )
  
  function _b_·_c(ctx, params, ctxValue) {
    return /** @type {55.000000} */ (
      $ret("fbac6e530e818315772f0f7e78e6f55d", ctx, $cond(
        $ret("fbac6e530e818315772f0f7e78e6f55d", ctx, (isNotDefined($ret("fbac6e530e818315772f0f7e78e6f55d", ctx, ctxValue)))), () => $ret("b11107b71fb9389430e680fcb5514f4e", ctx, 55.), () => $ret("fbac6e530e818315772f0f7e78e6f55d", ctx, ctxValue)))
    )
  
  function _d(ctx, params, ctxValue) {
    return /** @type {number} */ (
      $ret("31e2f0d5e0309d19ae360969ba642453", ctx, $cond(
        $ret("31e2f0d5e0309d19ae360969ba642453", ctx, (isNotDefined($ret("31e2f0d5e0309d19ae360969ba642453", ctx, ctxValue)))), () => $ret("31e2f0d5e0309d19ae360969ba642453", ctx, $cond(
          $ret("31e2f0d5e0309d19ae360969ba642453", ctx, $eq(
            $ret("3e9f5aabfb2e4591854a0c92f1ebd7e2", ctx, $gt(
              $ret("b3db789b60d2cc2cd3b1fa0033f12c6a", ctx, $ref("a", _a, ctx, params)),
              () => $ret("d7f3aa0c5a448fb5365bad3bdb8d6e7e", ctx, 20.))),
            $ret("31e2f0d5e0309d19ae360969ba642453", ctx, true))), () => $ret("aaa25f4d8aa80b47f775e710e30192cd", ctx, 20.), () => $ret("31e2f0d5e0309d19ae360969ba642453", ctx, $cond(
            $ret("31e2f0d5e0309d19ae360969ba642453", ctx, $eq(
              $ret("78a1c83468d98579acf02c7aed917ddc", ctx, $gt(
                $ret("85ed9e46d68d10be3651ce2d1839fa5c", ctx, $ref("a", _a, ctx, params)),
                () => $ret("2d28879da7cf4680704d99a1424281ed", ctx, 5.))),
              $ret("31e2f0d5e0309d19ae360969ba642453", ctx, true))), () => $ret("ba827429653151b7b75a1fa3b9435406", ctx, 5.), () => $ret("d55e2265821f803a64844f20cc15fecd", ctx, 0.))))), () => $ret("31e2f0d5e0309d19ae360969ba642453", ctx, ctxValue)))
    )
  
  function _e(ctx, params, ctxValue) {
    return /** @type {number} */ (
      $ret("43fa0755913a721f1fc5fba1284c8464", ctx, $cond(
        $ret("43fa0755913a721f1fc5fba1284c8464", ctx, (isNotDefined($ret("43fa0755913a721f1fc5fba1284c8464", ctx, ctxValue)))), () => $ret("9a680db42b58c703053d621e7191e015", ctx, $add(
          $ret("9be2e75819f7db42f75121c6d6433b89", ctx, $ref("a", _a, ctx, params)),
          $ret("2ef088a137d75c50707049c690c2f01a", ctx, $ref("b", _b, ctx, params)))), () => $ret("43fa0755913a721f1fc5fba1284c8464", ctx, ctxValue)))
    )
  
  function _f(ctx, params, ctxValue) {
    return /** @type {number} */ (
      $ret("e1975e31970fbff8c279438ca97a6140", ctx, $cond(
        $ret("e1975e31970fbff8c279438ca97a6140", ctx, (isNotDefined($ret("e1975e31970fbff8c279438ca97a6140", ctx, ctxValue)))), () => $ret("afebb17f3986bbf956d14603535413a1", ctx, $neg($ret("ea02a8ba13e92750eaa1c6daee71a830", ctx, $ref("e", _e, ctx, params)))), () => $ret("e1975e31970fbff8c279438ca97a6140", ctx, ctxValue)))
    )
  
  function _g(ctx, params, ctxValue) {
    return /** @type {number} */ (
      $ret("6aee2f3b60ce4f73f7e4e2fa315eb939", ctx, ((ctx) => $ret("1ca1bbe5826ca4ae9cc280464302835b", ctx, $cond(
        $ret("1ca1bbe5826ca4ae9cc280464302835b", ctx, (isNotDefined($ret("1ca1bbe5826ca4ae9cc280464302835b", ctx, ctxValue)))), () => $ret("08ecce99ccb92d3a0a1ac628f7003c3d", ctx, $add(
          $ret("ec34c2632f530167d897fdea46c00755", ctx, $ref("b", _b, ctx, params)),
          $ret("e6d37e231ed7853fc48ebf4549a2d0b5", ctx, $ref("g . here", _g_·_here, ctx, params)))), () => $ret("1ca1bbe5826ca4ae9cc280464302835b", ctx, ctxValue))))(
      			{
      				...ctx,
      				_context_stack: ctx._context_stack + "-6aee2f3b60ce4f73f7e4e2fa315eb939",
      					"a": $ret("70bc91a79e650a3de1a13547ecfdb162", ctx, 2.),
      					"b . c": $ret("d4d008305cadabcdc6037e13a7389c14", ctx, 3.),
      					"g . here": $ret("ea172deda873744cd84d66c80ab87331", ctx, 9.),
      			}
      		))
    )
  
  function _g_·_here(ctx, params, ctxValue) {
    return /** @type {5.000000} */ (
      $ret("b0efb4ba5df445514831ee15154f7b7a", ctx, $cond(
        $ret("b0efb4ba5df445514831ee15154f7b7a", ctx, (isNotDefined($ret("b0efb4ba5df445514831ee15154f7b7a", ctx, ctxValue)))), () => $ret("7e070350e9f6c4d8c975a188e3fa4d21", ctx, 5.), () => $ret("b0efb4ba5df445514831ee15154f7b7a", ctx, ctxValue)))
    )
  
  function _h(ctx, params, ctxValue) {
    return /** @type {30.000000} */ (
      $ret("39b29728296e2cc1b4d11e0a4a45e25f", ctx, $cond(
        $ret("39b29728296e2cc1b4d11e0a4a45e25f", ctx, $or(
          $ret("39b29728296e2cc1b4d11e0a4a45e25f", ctx, (isNotDefined($ret("4206ec76ab8b78e1e846fceaf1a6d56d", ctx, $gt(
            $ret("d352c3c8c35a48e08bc0a2b72baaf34c", ctx, $ref("g", _g, ctx, params)),
            () => $ret("8bf3bcd66982408fdac9409788b5130b", ctx, 20.)))))),
          () => $ret("39b29728296e2cc1b4d11e0a4a45e25f", ctx, $or(
            $ret("39b29728296e2cc1b4d11e0a4a45e25f", ctx, $eq(
              $ret("4206ec76ab8b78e1e846fceaf1a6d56d", ctx, $gt(
                $ret("d352c3c8c35a48e08bc0a2b72baaf34c", ctx, $ref("g", _g, ctx, params)),
                () => $ret("8bf3bcd66982408fdac9409788b5130b", ctx, 20.))),
              $ret("39b29728296e2cc1b4d11e0a4a45e25f", ctx, false))),
            () => $ret("39b29728296e2cc1b4d11e0a4a45e25f", ctx, $eq(
              $ret("4206ec76ab8b78e1e846fceaf1a6d56d", ctx, $gt(
                $ret("d352c3c8c35a48e08bc0a2b72baaf34c", ctx, $ref("g", _g, ctx, params)),
                () => $ret("8bf3bcd66982408fdac9409788b5130b", ctx, 20.))),
              $ret("39b29728296e2cc1b4d11e0a4a45e25f", ctx, NotApplicable))))))), () => $ret("39b29728296e2cc1b4d11e0a4a45e25f", ctx, NotApplicable), () => $ret("35d43e7441c7924cef83732eab21b96c", ctx, $cond(
          $ret("35d43e7441c7924cef83732eab21b96c", ctx, (isNotDefined($ret("35d43e7441c7924cef83732eab21b96c", ctx, ctxValue)))), () => $ret("6160c0395a8f8ab524dcb2b05a96ef2d", ctx, 30.), () => $ret("35d43e7441c7924cef83732eab21b96c", ctx, ctxValue)))))
    )
  
  function _i(ctx, params, ctxValue) {
    return /** @type {30.000000} */ (
      $ret("1bc64045dbe0fa998ca46b829d93582a", ctx, $cond(
        $ret("1bc64045dbe0fa998ca46b829d93582a", ctx, $or(
          $ret("1bc64045dbe0fa998ca46b829d93582a", ctx, (isNotDefined($ret("4e8f3c7e54a41ef1516e23c3de9d3480", ctx, $gt(
            $ret("0a67dc065b57d1803c14b8ab845da1c8", ctx, $ref("g", _g, ctx, params)),
            () => $ret("22d9f8357c2091866956ba7b9efba8c0", ctx, 20.)))))),
          () => $ret("1bc64045dbe0fa998ca46b829d93582a", ctx, $or(
            $ret("1bc64045dbe0fa998ca46b829d93582a", ctx, $eq(
              $ret("4e8f3c7e54a41ef1516e23c3de9d3480", ctx, $gt(
                $ret("0a67dc065b57d1803c14b8ab845da1c8", ctx, $ref("g", _g, ctx, params)),
                () => $ret("22d9f8357c2091866956ba7b9efba8c0", ctx, 20.))),
              $ret("1bc64045dbe0fa998ca46b829d93582a", ctx, false))),
            () => $ret("1bc64045dbe0fa998ca46b829d93582a", ctx, $eq(
              $ret("4e8f3c7e54a41ef1516e23c3de9d3480", ctx, $gt(
                $ret("0a67dc065b57d1803c14b8ab845da1c8", ctx, $ref("g", _g, ctx, params)),
                () => $ret("22d9f8357c2091866956ba7b9efba8c0", ctx, 20.))),
              $ret("1bc64045dbe0fa998ca46b829d93582a", ctx, NotApplicable))))))), () => $ret("c5e75a6765b3a6acf3ac4b0a3426a3ff", ctx, $cond(
          $ret("c5e75a6765b3a6acf3ac4b0a3426a3ff", ctx, (isNotDefined($ret("c5e75a6765b3a6acf3ac4b0a3426a3ff", ctx, ctxValue)))), () => $ret("0ac14150e7642a3985c11859d84a1a31", ctx, 30.), () => $ret("c5e75a6765b3a6acf3ac4b0a3426a3ff", ctx, ctxValue))), () => $ret("1bc64045dbe0fa998ca46b829d93582a", ctx, NotApplicable)))
    )
  
  function _j(ctx, params, ctxValue) {
    return /** @type {number} */ (
      $ret("1f587736b64cef6029098dfc0693bb85", ctx, $cond(
        $ret("1f587736b64cef6029098dfc0693bb85", ctx, (isNotDefined($ret("ed282c7af3158bb37ca9ca3594e174c1", ctx, $cond(
          $ret("ed282c7af3158bb37ca9ca3594e174c1", ctx, (isNotDefined($ret("ed282c7af3158bb37ca9ca3594e174c1", ctx, ctxValue)))), () => $ret("ed282c7af3158bb37ca9ca3594e174c1", ctx, $get("j", ctx, params)), () => $ret("ed282c7af3158bb37ca9ca3594e174c1", ctx, ctxValue)))))), () => $ret("e5d045027455ff26040f109c5564cb35", ctx, 20.), () => $ret("ed282c7af3158bb37ca9ca3594e174c1", ctx, $cond(
          $ret("ed282c7af3158bb37ca9ca3594e174c1", ctx, (isNotDefined($ret("ed282c7af3158bb37ca9ca3594e174c1", ctx, ctxValue)))), () => $ret("ed282c7af3158bb37ca9ca3594e174c1", ctx, $get("j", ctx, params)), () => $ret("ed282c7af3158bb37ca9ca3594e174c1", ctx, ctxValue)))))
    )
  
  function _k(ctx, params, ctxValue) {
    return /** @type {2.300000} */ (
      $ret("cbffa577b5ef6590fc331ae722581f52", ctx, $cond(
        $ret("cbffa577b5ef6590fc331ae722581f52", ctx, $and(
          $ret("cbffa577b5ef6590fc331ae722581f52", ctx, $neq(
            $ret("64bde61212d177b7485e3acc6cd75993", ctx, 2.3),
            $ret("cbffa577b5ef6590fc331ae722581f52", ctx, NotApplicable))),
          () => $ret("cbffa577b5ef6590fc331ae722581f52", ctx, $gt(
            $ret("c182dadade59473e4513f318d58d359a", ctx, $cond(
              $ret("c182dadade59473e4513f318d58d359a", ctx, (isNotDefined($ret("c182dadade59473e4513f318d58d359a", ctx, ctxValue)))), () => $ret("0b466fb90c009cb71c7e069063d77d6a", ctx, 4.), () => $ret("c182dadade59473e4513f318d58d359a", ctx, ctxValue))),
            () => $ret("64bde61212d177b7485e3acc6cd75993", ctx, 2.3))))), () => $ret("64bde61212d177b7485e3acc6cd75993", ctx, 2.3), () => $ret("c182dadade59473e4513f318d58d359a", ctx, $cond(
          $ret("c182dadade59473e4513f318d58d359a", ctx, (isNotDefined($ret("c182dadade59473e4513f318d58d359a", ctx, ctxValue)))), () => $ret("0b466fb90c009cb71c7e069063d77d6a", ctx, 4.), () => $ret("c182dadade59473e4513f318d58d359a", ctx, ctxValue)))))
    )
  
  function _l(ctx, params, ctxValue) {
    return /** @type {3.000000} */ (
      $ret("6e269c21a93d755d255f57d7b83b7340", ctx, $cond(
        $ret("6e269c21a93d755d255f57d7b83b7340", ctx, $and(
          $ret("6e269c21a93d755d255f57d7b83b7340", ctx, $neq(
            $ret("f109c2fe444e06719d9f110fe1cc064c", ctx, 3.),
            $ret("6e269c21a93d755d255f57d7b83b7340", ctx, NotApplicable))),
          () => $ret("6e269c21a93d755d255f57d7b83b7340", ctx, $lt(
            $ret("f96c7bd9a4ecf1e36b765ef3216367aa", ctx, $cond(
              $ret("f96c7bd9a4ecf1e36b765ef3216367aa", ctx, (isNotDefined($ret("f96c7bd9a4ecf1e36b765ef3216367aa", ctx, ctxValue)))), () => $ret("7d2d86b774a2e716038399da627aa9cd", ctx, 2.), () => $ret("f96c7bd9a4ecf1e36b765ef3216367aa", ctx, ctxValue))),
            () => $ret("f109c2fe444e06719d9f110fe1cc064c", ctx, 3.))))), () => $ret("f109c2fe444e06719d9f110fe1cc064c", ctx, 3.), () => $ret("f96c7bd9a4ecf1e36b765ef3216367aa", ctx, $cond(
          $ret("f96c7bd9a4ecf1e36b765ef3216367aa", ctx, (isNotDefined($ret("f96c7bd9a4ecf1e36b765ef3216367aa", ctx, ctxValue)))), () => $ret("7d2d86b774a2e716038399da627aa9cd", ctx, 2.), () => $ret("f96c7bd9a4ecf1e36b765ef3216367aa", ctx, ctxValue)))))
    )
  
  function _m(ctx, params, ctxValue) {
    return /** @type {number} */ (
      $ret("8d5540fd0d1c6d8cf6546ac4daaddb77", ctx, $round("nearest", $ret("5406acb47c400416d4bf2a80a64d7c6a", ctx, $cond(
        $ret("5406acb47c400416d4bf2a80a64d7c6a", ctx, (isNotDefined($ret("5406acb47c400416d4bf2a80a64d7c6a", ctx, ctxValue)))), () => $ret("5406acb47c400416d4bf2a80a64d7c6a", ctx, $get("m", ctx, params)), () => $ret("5406acb47c400416d4bf2a80a64d7c6a", ctx, ctxValue))), () => $ret("b4deafa85c38cdc602b0c120fc8d2211", ctx, 2.3)))
    )
  
  function _n(ctx, params, ctxValue) {
    return /** @type {number} */ (
      $ret("678bf07e09565916a3f61acb89de8d54", ctx, $round("down", $ret("3845f322834ca830e57c8997bd012476", ctx, $cond(
        $ret("3845f322834ca830e57c8997bd012476", ctx, (isNotDefined($ret("3845f322834ca830e57c8997bd012476", ctx, ctxValue)))), () => $ret("3845f322834ca830e57c8997bd012476", ctx, $get("n", ctx, params)), () => $ret("3845f322834ca830e57c8997bd012476", ctx, ctxValue))), () => $ret("dfb36252a0bc10b16ced275825540b0d", ctx, 2.3)))
    )
  
  function _o(ctx, params, ctxValue) {
    return /** @type {number} */ (
      $ret("7349f6b8921332c6222b2649ebba9b69", ctx, $round("up", $ret("63e7e5b054395406113171ff8c23acbc", ctx, $cond(
        $ret("63e7e5b054395406113171ff8c23acbc", ctx, (isNotDefined($ret("63e7e5b054395406113171ff8c23acbc", ctx, ctxValue)))), () => $ret("63e7e5b054395406113171ff8c23acbc", ctx, $get("o", ctx, params)), () => $ret("63e7e5b054395406113171ff8c23acbc", ctx, ctxValue))), () => $ret("0d24e8b18fc3c30944b34f9a5a2b17d1", ctx, 2.3)))
    )
