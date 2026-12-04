Valid json doc :

  $ publicodes compile . -t json -o -
  {
    "a": {
      "type": "number",
      "unit": "€",
      "id": "e0fd5968c881c53d4daaa1da678cfa09",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 0, "line": 1, "column": 1 },
        "end": { "index": 1, "line": 1, "column": 2 }
      },
      "title": "A",
      "description": "la valeur A",
      "value_mechanism": {
        "kind": "not_defined",
        "type": "number",
        "unit": "€",
        "id": "e0fd5968c881c53d4daaa1da678cfa09",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 0, "line": 1, "column": 1 },
          "end": { "index": 1, "line": 1, "column": 2 }
        }
      },
      "chained_mechanisms": [
        {
          "kind": "default",
          "type": "number",
          "unit": "€",
          "id": "31b1658831ae4e457d7f0e3a4428bcf3",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 5, "line": 2, "column": 3 },
            "end": { "index": 15, "line": 2, "column": 13 }
          },
          "parameters": {
            "value_mechanism": {
              "kind": "expr",
              "type": "number",
              "unit": "€",
              "id": "249d0f77edcc1135b4247a6f15709d9a",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 17, "line": 2, "column": 15 },
                "end": { "index": 21, "line": 2, "column": 19 }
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
                "id": "249d0f77edcc1135b4247a6f15709d9a",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 17, "line": 2, "column": 15 },
                  "end": { "index": 21, "line": 2, "column": 19 }
                }
              }
            },
            "chained_mechanisms": []
          }
        }
      ]
    },
    "b": {
      "type": "number",
      "unit": "€",
      "id": "4e03d83d3ee73c1200e36b377004d02f",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 60, "line": 5, "column": 1 },
        "end": { "index": 61, "line": 5, "column": 2 }
      },
      "value_mechanism": {
        "kind": "sum",
        "type": "number",
        "unit": "€",
        "id": "a7129440a5a93fa5167fbcba9547e8c9",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 65, "line": 6, "column": 3 },
          "end": { "index": 70, "line": 6, "column": 8 }
        },
        "parameters": [
          {
            "value_mechanism": {
              "kind": "value",
              "type": "number",
              "unit": "€",
              "id": "b1901278dc103c16a5749ed06a0248ba",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 84, "line": 8, "column": 7 },
                "end": { "index": 90, "line": 8, "column": 13 }
              },
              "parameters": {
                "value_mechanism": {
                  "kind": "expr",
                  "type": "number",
                  "unit": "€",
                  "id": "269e177782c689b758af8ba10f4ede2b",
                  "position": {
                    "file": "./rules.publicodes",
                    "start": { "index": 92, "line": 8, "column": 15 },
                    "end": { "index": 93, "line": 8, "column": 16 }
                  },
                  "parameters": {
                    "kind": "ref",
                    "type": "number",
                    "unit": "€",
                    "parameters": { "rule": "a" },
                    "id": "269e177782c689b758af8ba10f4ede2b",
                    "position": {
                      "file": "./rules.publicodes",
                      "start": { "index": 92, "line": 8, "column": 15 },
                      "end": { "index": 93, "line": 8, "column": 16 }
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
                "id": "11acfabc49e402d7add30040237376e1",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 100, "line": 9, "column": 7 },
                  "end": { "index": 108, "line": 9, "column": 15 }
                },
                "parameters": {
                  "a": {
                    "value_mechanism": {
                      "kind": "expr",
                      "type": "number",
                      "unit": "€",
                      "id": "53108913da26fa2eec99e0483d46b9f1",
                      "position": {
                        "file": "./rules.publicodes",
                        "start": { "index": 121, "line": 10, "column": 12 },
                        "end": { "index": 123, "line": 10, "column": 14 }
                      },
                      "parameters": {
                        "kind": "constant",
                        "type": "number",
                        "unit": "€",
                        "parameters": { "kind": "const_number", "value": 30.0 },
                        "id": "53108913da26fa2eec99e0483d46b9f1",
                        "position": {
                          "file": "./rules.publicodes",
                          "start": { "index": 121, "line": 10, "column": 12 },
                          "end": { "index": 123, "line": 10, "column": 14 }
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
              "id": "b3db001b0d2cfbc77f852ef67ce616fe",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 130, "line": 11, "column": 7 },
                "end": { "index": 131, "line": 11, "column": 8 }
              },
              "parameters": {
                "kind": "ref",
                "type": "number",
                "unit": "€",
                "parameters": { "rule": "a" },
                "id": "b3db001b0d2cfbc77f852ef67ce616fe",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 130, "line": 11, "column": 7 },
                  "end": { "index": 131, "line": 11, "column": 8 }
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
              "id": "1720e5f30d06527643de7f68c66cf693",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 138, "line": 12, "column": 7 },
                "end": { "index": 139, "line": 12, "column": 8 }
              },
              "parameters": {
                "kind": "ref",
                "type": "number",
                "unit": "€",
                "parameters": { "rule": "b . c" },
                "id": "1720e5f30d06527643de7f68c66cf693",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 138, "line": 12, "column": 7 },
                  "end": { "index": 139, "line": 12, "column": 8 }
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
      "id": "24d31f7cadef9b8cdb022db17b6982bd",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 152, "line": 14, "column": 5 },
        "end": { "index": 153, "line": 14, "column": 6 }
      },
      "value_mechanism": {
        "kind": "not_defined",
        "type": "number",
        "unit": "€",
        "id": "24d31f7cadef9b8cdb022db17b6982bd",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 152, "line": 14, "column": 5 },
          "end": { "index": 153, "line": 14, "column": 6 }
        }
      },
      "chained_mechanisms": [
        {
          "kind": "default",
          "type": "number",
          "unit": "€",
          "id": "3678296326d19f0e84f7c2bdb432abd8",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 161, "line": 15, "column": 7 },
            "end": { "index": 171, "line": 15, "column": 17 }
          },
          "parameters": {
            "value_mechanism": {
              "kind": "expr",
              "type": "number",
              "unit": "€",
              "id": "c0297871c1e2772a14576e9bc034f874",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 173, "line": 15, "column": 19 },
                "end": { "index": 175, "line": 15, "column": 21 }
              },
              "parameters": {
                "kind": "constant",
                "type": "number",
                "unit": "€",
                "parameters": { "kind": "const_number", "value": 55.0 },
                "id": "c0297871c1e2772a14576e9bc034f874",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 173, "line": 15, "column": 19 },
                  "end": { "index": 175, "line": 15, "column": 21 }
                }
              }
            },
            "chained_mechanisms": []
          }
        }
      ]
    },
    "d": {
      "type": "number",
      "unit": "€",
      "id": "d4bcfd9e9580d8457b93dd1aeb4a3336",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 176, "line": 16, "column": 1 },
        "end": { "index": 177, "line": 16, "column": 2 }
      },
      "value_mechanism": {
        "kind": "variations",
        "type": "enum",
        "id": "c72e396310039d929ff95360b68cd555",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 196, "line": 18, "column": 3 },
          "end": { "index": 206, "line": 18, "column": 13 }
        },
        "parameters": {
          "conditions": [
            {
              "if": {
                "value_mechanism": {
                  "kind": "expr",
                  "type": "boolean",
                  "id": "a6963627b00d7a5f8aaf182619a36ead",
                  "position": {
                    "file": "./rules.publicodes",
                    "start": { "index": 218, "line": 19, "column": 11 },
                    "end": { "index": 224, "line": 19, "column": 17 }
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
                        "id": "dc5b3b667c6ddd41e5d4ddf2259a18c9",
                        "position": {
                          "file": "./rules.publicodes",
                          "start": { "index": 218, "line": 19, "column": 11 },
                          "end": { "index": 219, "line": 19, "column": 12 }
                        }
                      },
                      "right": {
                        "kind": "constant",
                        "type": "number",
                        "unit": "€",
                        "parameters": { "kind": "const_number", "value": 20.0 },
                        "id": "63813a3894a080845eaa333240c8f1b9",
                        "position": {
                          "file": "./rules.publicodes",
                          "start": { "index": 222, "line": 19, "column": 15 },
                          "end": { "index": 224, "line": 19, "column": 17 }
                        }
                      }
                    },
                    "id": "a6963627b00d7a5f8aaf182619a36ead",
                    "position": {
                      "file": "./rules.publicodes",
                      "start": { "index": 218, "line": 19, "column": 11 },
                      "end": { "index": 224, "line": 19, "column": 17 }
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
                  "id": "6fa517be08430e11055d8c4725211757",
                  "position": {
                    "file": "./rules.publicodes",
                    "start": { "index": 238, "line": 20, "column": 14 },
                    "end": { "index": 242, "line": 20, "column": 18 }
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
                    "id": "6fa517be08430e11055d8c4725211757",
                    "position": {
                      "file": "./rules.publicodes",
                      "start": { "index": 238, "line": 20, "column": 14 },
                      "end": { "index": 242, "line": 20, "column": 18 }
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
                  "id": "2db2be8c30731622ad0f14d0e0d2f780",
                  "position": {
                    "file": "./rules.publicodes",
                    "start": { "index": 253, "line": 21, "column": 11 },
                    "end": { "index": 258, "line": 21, "column": 16 }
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
                        "id": "d957ad8940333c477092f7f0c63f9f6f",
                        "position": {
                          "file": "./rules.publicodes",
                          "start": { "index": 253, "line": 21, "column": 11 },
                          "end": { "index": 254, "line": 21, "column": 12 }
                        }
                      },
                      "right": {
                        "kind": "constant",
                        "type": "number",
                        "unit": "€",
                        "parameters": { "kind": "const_number", "value": 5.0 },
                        "id": "5f936e0893ec265319b40150b092835f",
                        "position": {
                          "file": "./rules.publicodes",
                          "start": { "index": 257, "line": 21, "column": 15 },
                          "end": { "index": 258, "line": 21, "column": 16 }
                        }
                      }
                    },
                    "id": "2db2be8c30731622ad0f14d0e0d2f780",
                    "position": {
                      "file": "./rules.publicodes",
                      "start": { "index": 253, "line": 21, "column": 11 },
                      "end": { "index": 258, "line": 21, "column": 16 }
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
                  "id": "352ff8c6144b47edcf95b1eeb95d4c53",
                  "position": {
                    "file": "./rules.publicodes",
                    "start": { "index": 272, "line": 22, "column": 14 },
                    "end": { "index": 275, "line": 22, "column": 17 }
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
                    "id": "352ff8c6144b47edcf95b1eeb95d4c53",
                    "position": {
                      "file": "./rules.publicodes",
                      "start": { "index": 272, "line": 22, "column": 14 },
                      "end": { "index": 275, "line": 22, "column": 17 }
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
              "id": "082f04b38cef68779da7a73344368f55",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 289, "line": 23, "column": 14 },
                "end": { "index": 290, "line": 23, "column": 15 }
              },
              "parameters": {
                "kind": "constant",
                "type": "number",
                "unit": "€",
                "parameters": { "kind": "const_number", "value": 0.0 },
                "id": "082f04b38cef68779da7a73344368f55",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 289, "line": 23, "column": 14 },
                  "end": { "index": 290, "line": 23, "column": 15 }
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
          "id": "63af7e9329474b60df7c93730a2f88ee",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 181, "line": 17, "column": 3 },
            "end": { "index": 185, "line": 17, "column": 7 }
          },
          "parameters": { "type": "number" }
        }
      ]
    },
    "e": {
      "type": "number",
      "unit": "€",
      "id": "037c6b522687b5c1b90dbc2004372a58",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 291, "line": 24, "column": 1 },
        "end": { "index": 292, "line": 24, "column": 2 }
      },
      "public": true,
      "meta": { "une meta": "23", "une autre meta": "42" },
      "value_mechanism": {
        "kind": "value",
        "type": "number",
        "unit": "€",
        "id": "e85e7d072647bd95d374e43372d94117",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 358, "line": 29, "column": 3 },
          "end": { "index": 364, "line": 29, "column": 9 }
        },
        "parameters": {
          "value_mechanism": {
            "kind": "expr",
            "type": "number",
            "unit": "€",
            "id": "ada354307f4b948935889b8902257357",
            "position": {
              "file": "./rules.publicodes",
              "start": { "index": 366, "line": 29, "column": 11 },
              "end": { "index": 371, "line": 29, "column": 16 }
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
                  "id": "360308b1aae0fb9d9208985dc9f06100",
                  "position": {
                    "file": "./rules.publicodes",
                    "start": { "index": 366, "line": 29, "column": 11 },
                    "end": { "index": 367, "line": 29, "column": 12 }
                  }
                },
                "right": {
                  "kind": "ref",
                  "type": "number",
                  "unit": "€",
                  "parameters": { "rule": "b" },
                  "id": "e1e7145a3acd0e3ed9363d80342cb071",
                  "position": {
                    "file": "./rules.publicodes",
                    "start": { "index": 370, "line": 29, "column": 15 },
                    "end": { "index": 371, "line": 29, "column": 16 }
                  }
                }
              },
              "id": "ada354307f4b948935889b8902257357",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 366, "line": 29, "column": 11 },
                "end": { "index": 371, "line": 29, "column": 16 }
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
      "id": "575b2b629d927cefcf1a7c88326153c9",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 372, "line": 30, "column": 1 },
        "end": { "index": 373, "line": 30, "column": 2 }
      },
      "value_mechanism": {
        "kind": "expr",
        "type": "number",
        "unit": "€",
        "id": "aad150b93d446ea29719bc50c09de8c6",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 375, "line": 30, "column": 4 },
          "end": { "index": 377, "line": 30, "column": 6 }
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
            "id": "1cbc75ef51240e19bf0d897f0b9411bc",
            "position": {
              "file": "./rules.publicodes",
              "start": { "index": 376, "line": 30, "column": 5 },
              "end": { "index": 377, "line": 30, "column": 6 }
            }
          },
          "id": "aad150b93d446ea29719bc50c09de8c6",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 375, "line": 30, "column": 4 },
            "end": { "index": 377, "line": 30, "column": 6 }
          }
        }
      },
      "chained_mechanisms": []
    },
    "g": {
      "type": "number",
      "unit": "€",
      "id": "aa6d5a09a1f940da9ff410ec5a86084c",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 378, "line": 31, "column": 1 },
        "end": { "index": 379, "line": 31, "column": 2 }
      },
      "value_mechanism": {
        "kind": "value",
        "type": "number",
        "unit": "€",
        "id": "168bd732e062a0696d7d8ca946496a67",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 383, "line": 32, "column": 3 },
          "end": { "index": 389, "line": 32, "column": 9 }
        },
        "parameters": {
          "value_mechanism": {
            "kind": "expr",
            "type": "number",
            "unit": "€",
            "id": "feb84c3bd1290be5f14b3fc69e709615",
            "position": {
              "file": "./rules.publicodes",
              "start": { "index": 391, "line": 32, "column": 11 },
              "end": { "index": 399, "line": 32, "column": 19 }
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
                  "id": "fbc753f812b119abe120245c3b608fe4",
                  "position": {
                    "file": "./rules.publicodes",
                    "start": { "index": 391, "line": 32, "column": 11 },
                    "end": { "index": 392, "line": 32, "column": 12 }
                  }
                },
                "right": {
                  "kind": "ref",
                  "type": "number",
                  "unit": "€",
                  "parameters": { "rule": "g . here" },
                  "id": "9e30fee2f8d487ad15dff7b418cb0a13",
                  "position": {
                    "file": "./rules.publicodes",
                    "start": { "index": 395, "line": 32, "column": 15 },
                    "end": { "index": 399, "line": 32, "column": 19 }
                  }
                }
              },
              "id": "feb84c3bd1290be5f14b3fc69e709615",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 391, "line": 32, "column": 11 },
                "end": { "index": 399, "line": 32, "column": 19 }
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
          "id": "aef3492dd2860e3e33ef839a74aef59a",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 440, "line": 36, "column": 3 },
            "end": { "index": 448, "line": 36, "column": 11 }
          },
          "parameters": {
            "a": {
              "value_mechanism": {
                "kind": "expr",
                "type": "number",
                "unit": "€",
                "id": "464343971d617fd220eb233d9db2da5f",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 457, "line": 37, "column": 8 },
                  "end": { "index": 458, "line": 37, "column": 9 }
                },
                "parameters": {
                  "kind": "constant",
                  "type": "number",
                  "unit": "€",
                  "parameters": { "kind": "const_number", "value": 2.0 },
                  "id": "464343971d617fd220eb233d9db2da5f",
                  "position": {
                    "file": "./rules.publicodes",
                    "start": { "index": 457, "line": 37, "column": 8 },
                    "end": { "index": 458, "line": 37, "column": 9 }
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
                "id": "9921af9b3a3b3538c4605086e528bb9a",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 470, "line": 38, "column": 12 },
                  "end": { "index": 471, "line": 38, "column": 13 }
                },
                "parameters": {
                  "kind": "constant",
                  "type": "number",
                  "unit": "€",
                  "parameters": { "kind": "const_number", "value": 3.0 },
                  "id": "9921af9b3a3b3538c4605086e528bb9a",
                  "position": {
                    "file": "./rules.publicodes",
                    "start": { "index": 470, "line": 38, "column": 12 },
                    "end": { "index": 471, "line": 38, "column": 13 }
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
                "id": "2857cadff2085b73454f07f9ddda1ec3",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 482, "line": 39, "column": 11 },
                  "end": { "index": 483, "line": 39, "column": 12 }
                },
                "parameters": {
                  "kind": "constant",
                  "type": "number",
                  "unit": "€",
                  "parameters": { "kind": "const_number", "value": 9.0 },
                  "id": "2857cadff2085b73454f07f9ddda1ec3",
                  "position": {
                    "file": "./rules.publicodes",
                    "start": { "index": 482, "line": 39, "column": 11 },
                    "end": { "index": 483, "line": 39, "column": 12 }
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
      "id": "0d99bdb78de0ad8ca35e67f85f6fb28e",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 412, "line": 34, "column": 5 },
        "end": { "index": 416, "line": 34, "column": 9 }
      },
      "value_mechanism": {
        "kind": "not_defined",
        "type": "number",
        "unit": "€",
        "id": "0d99bdb78de0ad8ca35e67f85f6fb28e",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 412, "line": 34, "column": 5 },
          "end": { "index": 416, "line": 34, "column": 9 }
        }
      },
      "chained_mechanisms": [
        {
          "kind": "default",
          "type": "number",
          "unit": "€",
          "id": "dcadf9b044d9f59ee06ac141e2808cdf",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 424, "line": 35, "column": 7 },
            "end": { "index": 434, "line": 35, "column": 17 }
          },
          "parameters": {
            "value_mechanism": {
              "kind": "expr",
              "type": "number",
              "unit": "€",
              "id": "625c5f7a3c3377bf569d99dedcc12f76",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 436, "line": 35, "column": 19 },
                "end": { "index": 437, "line": 35, "column": 20 }
              },
              "parameters": {
                "kind": "constant",
                "type": "number",
                "unit": "€",
                "parameters": { "kind": "const_number", "value": 5.0 },
                "id": "625c5f7a3c3377bf569d99dedcc12f76",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 436, "line": 35, "column": 19 },
                  "end": { "index": 437, "line": 35, "column": 20 }
                }
              }
            },
            "chained_mechanisms": []
          }
        }
      ]
    },
    "h": {
      "type": "number",
      "unit": "aucune",
      "id": "621a01358288160abaf69fe97102f2e4",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 484, "line": 40, "column": 1 },
        "end": { "index": 485, "line": 40, "column": 2 }
      },
      "value_mechanism": {
        "kind": "value",
        "type": "number",
        "unit": "aucune",
        "id": "d3a6d1a1e0bfe1a1db326b3c6b2febf6",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 489, "line": 41, "column": 3 },
          "end": { "index": 495, "line": 41, "column": 9 }
        },
        "parameters": {
          "value_mechanism": {
            "kind": "expr",
            "type": "number",
            "unit": "aucune",
            "id": "99eef54843e8dcf6d14d0d0f305aac1b",
            "position": {
              "file": "./rules.publicodes",
              "start": { "index": 497, "line": 41, "column": 11 },
              "end": { "index": 499, "line": 41, "column": 13 }
            },
            "parameters": {
              "kind": "constant",
              "type": "number",
              "unit": "aucune",
              "parameters": { "kind": "const_number", "value": 30.0 },
              "id": "99eef54843e8dcf6d14d0d0f305aac1b",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 497, "line": 41, "column": 11 },
                "end": { "index": 499, "line": 41, "column": 13 }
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
          "id": "12dd29e11faced1758c9a909d1f745e5",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 502, "line": 42, "column": 3 },
            "end": { "index": 515, "line": 42, "column": 16 }
          },
          "parameters": {
            "value_mechanism": {
              "kind": "expr",
              "type": "boolean",
              "id": "170557d466b6507b8dc627313ca20ed8",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 517, "line": 42, "column": 18 },
                "end": { "index": 523, "line": 42, "column": 24 }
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
                    "id": "7b1a8f40f6933551aa3f2f542ad339e8",
                    "position": {
                      "file": "./rules.publicodes",
                      "start": { "index": 517, "line": 42, "column": 18 },
                      "end": { "index": 518, "line": 42, "column": 19 }
                    }
                  },
                  "right": {
                    "kind": "constant",
                    "type": "number",
                    "unit": "€",
                    "parameters": { "kind": "const_number", "value": 20.0 },
                    "id": "fad778a09725253606553c72d5c68b0b",
                    "position": {
                      "file": "./rules.publicodes",
                      "start": { "index": 521, "line": 42, "column": 22 },
                      "end": { "index": 523, "line": 42, "column": 24 }
                    }
                  }
                },
                "id": "170557d466b6507b8dc627313ca20ed8",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 517, "line": 42, "column": 18 },
                  "end": { "index": 523, "line": 42, "column": 24 }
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
      "id": "77520836569d8bfc92f0957d323d81f6",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 524, "line": 43, "column": 1 },
        "end": { "index": 525, "line": 43, "column": 2 }
      },
      "value_mechanism": {
        "kind": "value",
        "type": "number",
        "unit": "aucune",
        "id": "00d18923de49ccb2d94d980b874639b7",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 529, "line": 44, "column": 3 },
          "end": { "index": 535, "line": 44, "column": 9 }
        },
        "parameters": {
          "value_mechanism": {
            "kind": "expr",
            "type": "number",
            "unit": "aucune",
            "id": "df38e70694681fe427b9d1088666198b",
            "position": {
              "file": "./rules.publicodes",
              "start": { "index": 537, "line": 44, "column": 11 },
              "end": { "index": 539, "line": 44, "column": 13 }
            },
            "parameters": {
              "kind": "constant",
              "type": "number",
              "unit": "aucune",
              "parameters": { "kind": "const_number", "value": 30.0 },
              "id": "df38e70694681fe427b9d1088666198b",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 537, "line": 44, "column": 11 },
                "end": { "index": 539, "line": 44, "column": 13 }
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
          "id": "29434d5c0481a3976a087d9bc8c39102",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 542, "line": 45, "column": 3 },
            "end": { "index": 559, "line": 45, "column": 20 }
          },
          "parameters": {
            "value_mechanism": {
              "kind": "expr",
              "type": "boolean",
              "id": "226e6fcfd27118c10eb94165fd6db62e",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 561, "line": 45, "column": 22 },
                "end": { "index": 567, "line": 45, "column": 28 }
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
                    "id": "784e9ec38c70cf2ddda2430e7fb498fe",
                    "position": {
                      "file": "./rules.publicodes",
                      "start": { "index": 561, "line": 45, "column": 22 },
                      "end": { "index": 562, "line": 45, "column": 23 }
                    }
                  },
                  "right": {
                    "kind": "constant",
                    "type": "number",
                    "unit": "€",
                    "parameters": { "kind": "const_number", "value": 20.0 },
                    "id": "69a3799f657d82f38fe301b904a9e48b",
                    "position": {
                      "file": "./rules.publicodes",
                      "start": { "index": 565, "line": 45, "column": 26 },
                      "end": { "index": 567, "line": 45, "column": 28 }
                    }
                  }
                },
                "id": "226e6fcfd27118c10eb94165fd6db62e",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 561, "line": 45, "column": 22 },
                  "end": { "index": 567, "line": 45, "column": 28 }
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
      "id": "c9e0509287f125f7289046e6aaa1bbe8",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 568, "line": 46, "column": 1 },
        "end": { "index": 569, "line": 46, "column": 2 }
      },
      "value_mechanism": {
        "kind": "not_defined",
        "type": "number",
        "unit": "aucune",
        "id": "c9e0509287f125f7289046e6aaa1bbe8",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 568, "line": 46, "column": 1 },
          "end": { "index": 569, "line": 46, "column": 2 }
        }
      },
      "chained_mechanisms": [
        {
          "kind": "type_def",
          "type": "number",
          "unit": "aucune",
          "id": "6f63125b3518c5a5fc2a03fe12fce433",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 573, "line": 47, "column": 3 },
            "end": { "index": 577, "line": 47, "column": 7 }
          },
          "parameters": { "type": "number" }
        },
        {
          "kind": "default",
          "type": "number",
          "unit": "aucune",
          "id": "46e1a4ac75abae722d9114c556e0bc6d",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 588, "line": 48, "column": 3 },
            "end": { "index": 598, "line": 48, "column": 13 }
          },
          "parameters": {
            "value_mechanism": {
              "kind": "expr",
              "type": "number",
              "unit": "aucune",
              "id": "b0bc9a146cfd4659c5c1ba0ad3c65134",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 600, "line": 48, "column": 15 },
                "end": { "index": 602, "line": 48, "column": 17 }
              },
              "parameters": {
                "kind": "constant",
                "type": "number",
                "unit": "aucune",
                "parameters": { "kind": "const_number", "value": 20.0 },
                "id": "b0bc9a146cfd4659c5c1ba0ad3c65134",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 600, "line": 48, "column": 15 },
                  "end": { "index": 602, "line": 48, "column": 17 }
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
      "id": "7e6d4561cb7ce65aa8cb1dfecdb81833",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 603, "line": 49, "column": 1 },
        "end": { "index": 604, "line": 49, "column": 2 }
      },
      "value_mechanism": {
        "kind": "value",
        "type": "number",
        "unit": "aucune",
        "id": "4d5b2ab1494194f2fad0af559021fa38",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 608, "line": 50, "column": 3 },
          "end": { "index": 614, "line": 50, "column": 9 }
        },
        "parameters": {
          "value_mechanism": {
            "kind": "expr",
            "type": "number",
            "unit": "aucune",
            "id": "a69557f2994b4306505737b57b9927c8",
            "position": {
              "file": "./rules.publicodes",
              "start": { "index": 616, "line": 50, "column": 11 },
              "end": { "index": 617, "line": 50, "column": 12 }
            },
            "parameters": {
              "kind": "constant",
              "type": "number",
              "unit": "aucune",
              "parameters": { "kind": "const_number", "value": 4.0 },
              "id": "a69557f2994b4306505737b57b9927c8",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 616, "line": 50, "column": 11 },
                "end": { "index": 617, "line": 50, "column": 12 }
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
          "id": "c5adcbb20b409c1a062bb05da9dadd5a",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 620, "line": 51, "column": 3 },
            "end": { "index": 627, "line": 51, "column": 10 }
          },
          "parameters": {
            "value_mechanism": {
              "kind": "expr",
              "type": "number",
              "unit": "aucune",
              "id": "350534a8b0c4e6c36d94352eba97efef",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 629, "line": 51, "column": 12 },
                "end": { "index": 632, "line": 51, "column": 15 }
              },
              "parameters": {
                "kind": "constant",
                "type": "number",
                "unit": "aucune",
                "parameters": { "kind": "const_number", "value": 2.3 },
                "id": "350534a8b0c4e6c36d94352eba97efef",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 629, "line": 51, "column": 12 },
                  "end": { "index": 632, "line": 51, "column": 15 }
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
      "id": "59a591ed515c8382e34d931f6751e378",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 633, "line": 52, "column": 1 },
        "end": { "index": 634, "line": 52, "column": 2 }
      },
      "value_mechanism": {
        "kind": "value",
        "type": "number",
        "unit": "aucune",
        "id": "56eeb7b5cc0dede85ee9132a9c9ca897",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 638, "line": 53, "column": 3 },
          "end": { "index": 644, "line": 53, "column": 9 }
        },
        "parameters": {
          "value_mechanism": {
            "kind": "expr",
            "type": "number",
            "unit": "aucune",
            "id": "47e1f85d9ec3f4f8882526c4caf8eefb",
            "position": {
              "file": "./rules.publicodes",
              "start": { "index": 646, "line": 53, "column": 11 },
              "end": { "index": 647, "line": 53, "column": 12 }
            },
            "parameters": {
              "kind": "constant",
              "type": "number",
              "unit": "aucune",
              "parameters": { "kind": "const_number", "value": 2.0 },
              "id": "47e1f85d9ec3f4f8882526c4caf8eefb",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 646, "line": 53, "column": 11 },
                "end": { "index": 647, "line": 53, "column": 12 }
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
          "id": "b52de99f4633bdd1c829ca2ab1d4e3c8",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 650, "line": 54, "column": 3 },
            "end": { "index": 658, "line": 54, "column": 11 }
          },
          "parameters": {
            "value_mechanism": {
              "kind": "expr",
              "type": "number",
              "unit": "aucune",
              "id": "8cdaf7df01908998a9f8bdd4c1cc494b",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 660, "line": 54, "column": 13 },
                "end": { "index": 661, "line": 54, "column": 14 }
              },
              "parameters": {
                "kind": "constant",
                "type": "number",
                "unit": "aucune",
                "parameters": { "kind": "const_number", "value": 3.0 },
                "id": "8cdaf7df01908998a9f8bdd4c1cc494b",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 660, "line": 54, "column": 13 },
                  "end": { "index": 661, "line": 54, "column": 14 }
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
      "id": "07923d849cb5b4aa1d2e70a434afe727",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 662, "line": 55, "column": 1 },
        "end": { "index": 663, "line": 55, "column": 2 }
      },
      "value_mechanism": {
        "kind": "not_defined",
        "type": "number",
        "unit": "aucune",
        "id": "07923d849cb5b4aa1d2e70a434afe727",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 662, "line": 55, "column": 1 },
          "end": { "index": 663, "line": 55, "column": 2 }
        }
      },
      "chained_mechanisms": [
        {
          "kind": "round_nearest",
          "type": "number",
          "unit": "aucune",
          "id": "c8f39705033f68b52c9d373a5b191449",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 667, "line": 56, "column": 3 },
            "end": { "index": 674, "line": 56, "column": 10 }
          },
          "parameters": {
            "value_mechanism": {
              "kind": "expr",
              "type": "number",
              "unit": "aucune",
              "id": "0d97164b265ab7f7f0a1b55bb638068a",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 676, "line": 56, "column": 12 },
                "end": { "index": 679, "line": 56, "column": 15 }
              },
              "parameters": {
                "kind": "constant",
                "type": "number",
                "unit": "aucune",
                "parameters": { "kind": "const_number", "value": 2.3 },
                "id": "0d97164b265ab7f7f0a1b55bb638068a",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 676, "line": 56, "column": 12 },
                  "end": { "index": 679, "line": 56, "column": 15 }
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
      "id": "0927b2206a34fe62bf89d95c099754ac",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 680, "line": 57, "column": 1 },
        "end": { "index": 681, "line": 57, "column": 2 }
      },
      "value_mechanism": {
        "kind": "not_defined",
        "type": "number",
        "unit": "aucune",
        "id": "0927b2206a34fe62bf89d95c099754ac",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 680, "line": 57, "column": 1 },
          "end": { "index": 681, "line": 57, "column": 2 }
        }
      },
      "chained_mechanisms": [
        {
          "kind": "round_down",
          "type": "number",
          "unit": "aucune",
          "id": "0e1917f3c575b5b2f4acdc8ea232cfc0",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 685, "line": 58, "column": 3 },
            "end": { "index": 706, "line": 58, "column": 24 }
          },
          "parameters": {
            "value_mechanism": {
              "kind": "expr",
              "type": "number",
              "unit": "aucune",
              "id": "e3535b4eda3a1d9c210abc41025eca02",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 708, "line": 58, "column": 26 },
                "end": { "index": 711, "line": 58, "column": 29 }
              },
              "parameters": {
                "kind": "constant",
                "type": "number",
                "unit": "aucune",
                "parameters": { "kind": "const_number", "value": 2.3 },
                "id": "e3535b4eda3a1d9c210abc41025eca02",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 708, "line": 58, "column": 26 },
                  "end": { "index": 711, "line": 58, "column": 29 }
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
      "id": "327285dbddde707fa648a1b6b19c16f9",
      "position": {
        "file": "./rules.publicodes",
        "start": { "index": 712, "line": 59, "column": 1 },
        "end": { "index": 713, "line": 59, "column": 2 }
      },
      "value_mechanism": {
        "kind": "not_defined",
        "type": "number",
        "unit": "aucune",
        "id": "327285dbddde707fa648a1b6b19c16f9",
        "position": {
          "file": "./rules.publicodes",
          "start": { "index": 712, "line": 59, "column": 1 },
          "end": { "index": 713, "line": 59, "column": 2 }
        }
      },
      "chained_mechanisms": [
        {
          "kind": "round_up",
          "type": "number",
          "unit": "aucune",
          "id": "3b71150ee49b55c223144a1429307e06",
          "position": {
            "file": "./rules.publicodes",
            "start": { "index": 717, "line": 60, "column": 3 },
            "end": { "index": 737, "line": 60, "column": 23 }
          },
          "parameters": {
            "value_mechanism": {
              "kind": "expr",
              "type": "number",
              "unit": "aucune",
              "id": "0c9894acc6b45b8cfd40e5904d603f47",
              "position": {
                "file": "./rules.publicodes",
                "start": { "index": 739, "line": 60, "column": 25 },
                "end": { "index": 742, "line": 60, "column": 28 }
              },
              "parameters": {
                "kind": "constant",
                "type": "number",
                "unit": "aucune",
                "parameters": { "kind": "const_number", "value": 2.3 },
                "id": "0c9894acc6b45b8cfd40e5904d603f47",
                "position": {
                  "file": "./rules.publicodes",
                  "start": { "index": 739, "line": 60, "column": 25 },
                  "end": { "index": 742, "line": 60, "column": 28 }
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
    return /** @type {10.000000} */ (
      $ret("9526a21169b2d1d5d4ecc80c55cd523b", ctx, $cond(
        $ret("9526a21169b2d1d5d4ecc80c55cd523b", ctx, (isNotDefined($ret("9526a21169b2d1d5d4ecc80c55cd523b", ctx, ctxValue)))), () => $ret("9526a21169b2d1d5d4ecc80c55cd523b", ctx, $ref("e", _e, ctx, params)), () => $ret("9526a21169b2d1d5d4ecc80c55cd523b", ctx, ctxValue)))
    )
  
  function _a(ctx, params, ctxValue) {
    return /** @type {10.000000} */ (
      $ret("31b1658831ae4e457d7f0e3a4428bcf3", ctx, $cond(
        $ret("31b1658831ae4e457d7f0e3a4428bcf3", ctx, (isNotDefined($ret("e0fd5968c881c53d4daaa1da678cfa09", ctx, $cond(
          $ret("e0fd5968c881c53d4daaa1da678cfa09", ctx, (isNotDefined($ret("e0fd5968c881c53d4daaa1da678cfa09", ctx, ctxValue)))), () => $ret("e0fd5968c881c53d4daaa1da678cfa09", ctx, $get("a", ctx, params)), () => $ret("e0fd5968c881c53d4daaa1da678cfa09", ctx, ctxValue)))))), () => $ret("249d0f77edcc1135b4247a6f15709d9a", ctx, 10.), () => $ret("e0fd5968c881c53d4daaa1da678cfa09", ctx, $cond(
          $ret("e0fd5968c881c53d4daaa1da678cfa09", ctx, (isNotDefined($ret("e0fd5968c881c53d4daaa1da678cfa09", ctx, ctxValue)))), () => $ret("e0fd5968c881c53d4daaa1da678cfa09", ctx, $get("a", ctx, params)), () => $ret("e0fd5968c881c53d4daaa1da678cfa09", ctx, ctxValue)))))
    )
  
  function _b(ctx, params, ctxValue) {
    return /** @type {number} */ (
      $ret("a7129440a5a93fa5167fbcba9547e8c9", ctx, $cond(
        $ret("a7129440a5a93fa5167fbcba9547e8c9", ctx, (isNotDefined($ret("a7129440a5a93fa5167fbcba9547e8c9", ctx, ctxValue)))), () => $ret("a7129440a5a93fa5167fbcba9547e8c9", ctx, $add(
          $ret("a7129440a5a93fa5167fbcba9547e8c9", ctx, $add(
            $ret("11acfabc49e402d7add30040237376e1", ctx, ((ctx) => $ret("269e177782c689b758af8ba10f4ede2b", ctx, $ref("a", _a, ctx, params)))(
            			{
            				...ctx,
            				_context_stack: ctx._context_stack + "-11acfabc49e402d7add30040237376e1",
            					"a": $ret("53108913da26fa2eec99e0483d46b9f1", ctx, 30.),
            			}
            		)),
            $ret("b3db001b0d2cfbc77f852ef67ce616fe", ctx, $ref("a", _a, ctx, params)))),
          $ret("1720e5f30d06527643de7f68c66cf693", ctx, $ref("b . c", _b_·_c, ctx, params)))), () => $ret("a7129440a5a93fa5167fbcba9547e8c9", ctx, ctxValue)))
    )
  
  function _b_·_c(ctx, params, ctxValue) {
    return /** @type {55.000000} */ (
      $ret("3678296326d19f0e84f7c2bdb432abd8", ctx, $cond(
        $ret("3678296326d19f0e84f7c2bdb432abd8", ctx, (isNotDefined($ret("24d31f7cadef9b8cdb022db17b6982bd", ctx, $cond(
          $ret("24d31f7cadef9b8cdb022db17b6982bd", ctx, (isNotDefined($ret("24d31f7cadef9b8cdb022db17b6982bd", ctx, ctxValue)))), () => $ret("24d31f7cadef9b8cdb022db17b6982bd", ctx, $get("b . c", ctx, params)), () => $ret("24d31f7cadef9b8cdb022db17b6982bd", ctx, ctxValue)))))), () => $ret("c0297871c1e2772a14576e9bc034f874", ctx, 55.), () => $ret("24d31f7cadef9b8cdb022db17b6982bd", ctx, $cond(
          $ret("24d31f7cadef9b8cdb022db17b6982bd", ctx, (isNotDefined($ret("24d31f7cadef9b8cdb022db17b6982bd", ctx, ctxValue)))), () => $ret("24d31f7cadef9b8cdb022db17b6982bd", ctx, $get("b . c", ctx, params)), () => $ret("24d31f7cadef9b8cdb022db17b6982bd", ctx, ctxValue)))))
    )
  
  function _d(ctx, params, ctxValue) {
    return /** @type {number} */ (
      $ret("c72e396310039d929ff95360b68cd555", ctx, $cond(
        $ret("c72e396310039d929ff95360b68cd555", ctx, (isNotDefined($ret("c72e396310039d929ff95360b68cd555", ctx, ctxValue)))), () => $ret("c72e396310039d929ff95360b68cd555", ctx, $cond(
          $ret("c72e396310039d929ff95360b68cd555", ctx, $eq(
            $ret("a6963627b00d7a5f8aaf182619a36ead", ctx, $gt(
              $ret("dc5b3b667c6ddd41e5d4ddf2259a18c9", ctx, $ref("a", _a, ctx, params)),
              () => $ret("63813a3894a080845eaa333240c8f1b9", ctx, 20.))),
            $ret("c72e396310039d929ff95360b68cd555", ctx, true))), () => $ret("6fa517be08430e11055d8c4725211757", ctx, 20.), () => $ret("c72e396310039d929ff95360b68cd555", ctx, $cond(
            $ret("c72e396310039d929ff95360b68cd555", ctx, $eq(
              $ret("2db2be8c30731622ad0f14d0e0d2f780", ctx, $gt(
                $ret("d957ad8940333c477092f7f0c63f9f6f", ctx, $ref("a", _a, ctx, params)),
                () => $ret("5f936e0893ec265319b40150b092835f", ctx, 5.))),
              $ret("c72e396310039d929ff95360b68cd555", ctx, true))), () => $ret("352ff8c6144b47edcf95b1eeb95d4c53", ctx, 5.), () => $ret("082f04b38cef68779da7a73344368f55", ctx, 0.))))), () => $ret("c72e396310039d929ff95360b68cd555", ctx, ctxValue)))
    )
  
  function _e(ctx, params, ctxValue) {
    return /** @type {10.000000} */ (
      $ret("e85e7d072647bd95d374e43372d94117", ctx, $cond(
        $ret("e85e7d072647bd95d374e43372d94117", ctx, (isNotDefined($ret("e85e7d072647bd95d374e43372d94117", ctx, ctxValue)))), () => $ret("ada354307f4b948935889b8902257357", ctx, $add(
          $ret("360308b1aae0fb9d9208985dc9f06100", ctx, $ref("a", _a, ctx, params)),
          $ret("e1e7145a3acd0e3ed9363d80342cb071", ctx, $ref("b", _b, ctx, params)))), () => $ret("e85e7d072647bd95d374e43372d94117", ctx, ctxValue)))
    )
  
  function _f(ctx, params, ctxValue) {
    return /** @type {number} */ (
      $ret("aad150b93d446ea29719bc50c09de8c6", ctx, $cond(
        $ret("aad150b93d446ea29719bc50c09de8c6", ctx, (isNotDefined($ret("aad150b93d446ea29719bc50c09de8c6", ctx, ctxValue)))), () => $ret("aad150b93d446ea29719bc50c09de8c6", ctx, $neg($ret("1cbc75ef51240e19bf0d897f0b9411bc", ctx, $ref("e", _e, ctx, params)))), () => $ret("aad150b93d446ea29719bc50c09de8c6", ctx, ctxValue)))
    )
  
  function _g(ctx, params, ctxValue) {
    return /** @type {number} */ (
      $ret("aef3492dd2860e3e33ef839a74aef59a", ctx, ((ctx) => $ret("168bd732e062a0696d7d8ca946496a67", ctx, $cond(
        $ret("168bd732e062a0696d7d8ca946496a67", ctx, (isNotDefined($ret("168bd732e062a0696d7d8ca946496a67", ctx, ctxValue)))), () => $ret("feb84c3bd1290be5f14b3fc69e709615", ctx, $add(
          $ret("fbc753f812b119abe120245c3b608fe4", ctx, $ref("b", _b, ctx, params)),
          $ret("9e30fee2f8d487ad15dff7b418cb0a13", ctx, $ref("g . here", _g_·_here, ctx, params)))), () => $ret("168bd732e062a0696d7d8ca946496a67", ctx, ctxValue))))(
      			{
      				...ctx,
      				_context_stack: ctx._context_stack + "-aef3492dd2860e3e33ef839a74aef59a",
      					"a": $ret("464343971d617fd220eb233d9db2da5f", ctx, 2.),
      					"b . c": $ret("9921af9b3a3b3538c4605086e528bb9a", ctx, 3.),
      					"g . here": $ret("2857cadff2085b73454f07f9ddda1ec3", ctx, 9.),
      			}
      		))
    )
  
  function _g_·_here(ctx, params, ctxValue) {
    return /** @type {5.000000} */ (
      $ret("dcadf9b044d9f59ee06ac141e2808cdf", ctx, $cond(
        $ret("dcadf9b044d9f59ee06ac141e2808cdf", ctx, (isNotDefined($ret("0d99bdb78de0ad8ca35e67f85f6fb28e", ctx, $cond(
          $ret("0d99bdb78de0ad8ca35e67f85f6fb28e", ctx, (isNotDefined($ret("0d99bdb78de0ad8ca35e67f85f6fb28e", ctx, ctxValue)))), () => $ret("0d99bdb78de0ad8ca35e67f85f6fb28e", ctx, $get("g . here", ctx, params)), () => $ret("0d99bdb78de0ad8ca35e67f85f6fb28e", ctx, ctxValue)))))), () => $ret("625c5f7a3c3377bf569d99dedcc12f76", ctx, 5.), () => $ret("0d99bdb78de0ad8ca35e67f85f6fb28e", ctx, $cond(
          $ret("0d99bdb78de0ad8ca35e67f85f6fb28e", ctx, (isNotDefined($ret("0d99bdb78de0ad8ca35e67f85f6fb28e", ctx, ctxValue)))), () => $ret("0d99bdb78de0ad8ca35e67f85f6fb28e", ctx, $get("g . here", ctx, params)), () => $ret("0d99bdb78de0ad8ca35e67f85f6fb28e", ctx, ctxValue)))))
    )
  
  function _h(ctx, params, ctxValue) {
    return /** @type {30.000000} */ (
      $ret("12dd29e11faced1758c9a909d1f745e5", ctx, $cond(
        $ret("12dd29e11faced1758c9a909d1f745e5", ctx, $or(
          $ret("12dd29e11faced1758c9a909d1f745e5", ctx, (isNotDefined($ret("170557d466b6507b8dc627313ca20ed8", ctx, $gt(
            $ret("7b1a8f40f6933551aa3f2f542ad339e8", ctx, $ref("g", _g, ctx, params)),
            () => $ret("fad778a09725253606553c72d5c68b0b", ctx, 20.)))))),
          () => $ret("12dd29e11faced1758c9a909d1f745e5", ctx, $or(
            $ret("12dd29e11faced1758c9a909d1f745e5", ctx, $eq(
              $ret("170557d466b6507b8dc627313ca20ed8", ctx, $gt(
                $ret("7b1a8f40f6933551aa3f2f542ad339e8", ctx, $ref("g", _g, ctx, params)),
                () => $ret("fad778a09725253606553c72d5c68b0b", ctx, 20.))),
              $ret("12dd29e11faced1758c9a909d1f745e5", ctx, false))),
            () => $ret("12dd29e11faced1758c9a909d1f745e5", ctx, $eq(
              $ret("170557d466b6507b8dc627313ca20ed8", ctx, $gt(
                $ret("7b1a8f40f6933551aa3f2f542ad339e8", ctx, $ref("g", _g, ctx, params)),
                () => $ret("fad778a09725253606553c72d5c68b0b", ctx, 20.))),
              $ret("12dd29e11faced1758c9a909d1f745e5", ctx, NotApplicable))))))), () => $ret("12dd29e11faced1758c9a909d1f745e5", ctx, NotApplicable), () => $ret("d3a6d1a1e0bfe1a1db326b3c6b2febf6", ctx, $cond(
          $ret("d3a6d1a1e0bfe1a1db326b3c6b2febf6", ctx, (isNotDefined($ret("d3a6d1a1e0bfe1a1db326b3c6b2febf6", ctx, ctxValue)))), () => $ret("99eef54843e8dcf6d14d0d0f305aac1b", ctx, 30.), () => $ret("d3a6d1a1e0bfe1a1db326b3c6b2febf6", ctx, ctxValue)))))
    )
  
  function _i(ctx, params, ctxValue) {
    return /** @type {30.000000} */ (
      $ret("29434d5c0481a3976a087d9bc8c39102", ctx, $cond(
        $ret("29434d5c0481a3976a087d9bc8c39102", ctx, $or(
          $ret("29434d5c0481a3976a087d9bc8c39102", ctx, (isNotDefined($ret("226e6fcfd27118c10eb94165fd6db62e", ctx, $gt(
            $ret("784e9ec38c70cf2ddda2430e7fb498fe", ctx, $ref("g", _g, ctx, params)),
            () => $ret("69a3799f657d82f38fe301b904a9e48b", ctx, 20.)))))),
          () => $ret("29434d5c0481a3976a087d9bc8c39102", ctx, $or(
            $ret("29434d5c0481a3976a087d9bc8c39102", ctx, $eq(
              $ret("226e6fcfd27118c10eb94165fd6db62e", ctx, $gt(
                $ret("784e9ec38c70cf2ddda2430e7fb498fe", ctx, $ref("g", _g, ctx, params)),
                () => $ret("69a3799f657d82f38fe301b904a9e48b", ctx, 20.))),
              $ret("29434d5c0481a3976a087d9bc8c39102", ctx, false))),
            () => $ret("29434d5c0481a3976a087d9bc8c39102", ctx, $eq(
              $ret("226e6fcfd27118c10eb94165fd6db62e", ctx, $gt(
                $ret("784e9ec38c70cf2ddda2430e7fb498fe", ctx, $ref("g", _g, ctx, params)),
                () => $ret("69a3799f657d82f38fe301b904a9e48b", ctx, 20.))),
              $ret("29434d5c0481a3976a087d9bc8c39102", ctx, NotApplicable))))))), () => $ret("00d18923de49ccb2d94d980b874639b7", ctx, $cond(
          $ret("00d18923de49ccb2d94d980b874639b7", ctx, (isNotDefined($ret("00d18923de49ccb2d94d980b874639b7", ctx, ctxValue)))), () => $ret("df38e70694681fe427b9d1088666198b", ctx, 30.), () => $ret("00d18923de49ccb2d94d980b874639b7", ctx, ctxValue))), () => $ret("29434d5c0481a3976a087d9bc8c39102", ctx, NotApplicable)))
    )
  
  function _j(ctx, params, ctxValue) {
    return /** @type {number} */ (
      $ret("46e1a4ac75abae722d9114c556e0bc6d", ctx, $cond(
        $ret("46e1a4ac75abae722d9114c556e0bc6d", ctx, (isNotDefined($ret("c9e0509287f125f7289046e6aaa1bbe8", ctx, $cond(
          $ret("c9e0509287f125f7289046e6aaa1bbe8", ctx, (isNotDefined($ret("c9e0509287f125f7289046e6aaa1bbe8", ctx, ctxValue)))), () => $ret("c9e0509287f125f7289046e6aaa1bbe8", ctx, $get("j", ctx, params)), () => $ret("c9e0509287f125f7289046e6aaa1bbe8", ctx, ctxValue)))))), () => $ret("b0bc9a146cfd4659c5c1ba0ad3c65134", ctx, 20.), () => $ret("c9e0509287f125f7289046e6aaa1bbe8", ctx, $cond(
          $ret("c9e0509287f125f7289046e6aaa1bbe8", ctx, (isNotDefined($ret("c9e0509287f125f7289046e6aaa1bbe8", ctx, ctxValue)))), () => $ret("c9e0509287f125f7289046e6aaa1bbe8", ctx, $get("j", ctx, params)), () => $ret("c9e0509287f125f7289046e6aaa1bbe8", ctx, ctxValue)))))
    )
  
  function _k(ctx, params, ctxValue) {
    return /** @type {2.300000} */ (
      $ret("c5adcbb20b409c1a062bb05da9dadd5a", ctx, $cond(
        $ret("c5adcbb20b409c1a062bb05da9dadd5a", ctx, $and(
          $ret("c5adcbb20b409c1a062bb05da9dadd5a", ctx, $neq(
            $ret("350534a8b0c4e6c36d94352eba97efef", ctx, 2.3),
            $ret("c5adcbb20b409c1a062bb05da9dadd5a", ctx, NotApplicable))),
          () => $ret("c5adcbb20b409c1a062bb05da9dadd5a", ctx, $gt(
            $ret("4d5b2ab1494194f2fad0af559021fa38", ctx, $cond(
              $ret("4d5b2ab1494194f2fad0af559021fa38", ctx, (isNotDefined($ret("4d5b2ab1494194f2fad0af559021fa38", ctx, ctxValue)))), () => $ret("a69557f2994b4306505737b57b9927c8", ctx, 4.), () => $ret("4d5b2ab1494194f2fad0af559021fa38", ctx, ctxValue))),
            () => $ret("350534a8b0c4e6c36d94352eba97efef", ctx, 2.3))))), () => $ret("350534a8b0c4e6c36d94352eba97efef", ctx, 2.3), () => $ret("4d5b2ab1494194f2fad0af559021fa38", ctx, $cond(
          $ret("4d5b2ab1494194f2fad0af559021fa38", ctx, (isNotDefined($ret("4d5b2ab1494194f2fad0af559021fa38", ctx, ctxValue)))), () => $ret("a69557f2994b4306505737b57b9927c8", ctx, 4.), () => $ret("4d5b2ab1494194f2fad0af559021fa38", ctx, ctxValue)))))
    )
  
  function _l(ctx, params, ctxValue) {
    return /** @type {3.000000} */ (
      $ret("b52de99f4633bdd1c829ca2ab1d4e3c8", ctx, $cond(
        $ret("b52de99f4633bdd1c829ca2ab1d4e3c8", ctx, $and(
          $ret("b52de99f4633bdd1c829ca2ab1d4e3c8", ctx, $neq(
            $ret("8cdaf7df01908998a9f8bdd4c1cc494b", ctx, 3.),
            $ret("b52de99f4633bdd1c829ca2ab1d4e3c8", ctx, NotApplicable))),
          () => $ret("b52de99f4633bdd1c829ca2ab1d4e3c8", ctx, $lt(
            $ret("56eeb7b5cc0dede85ee9132a9c9ca897", ctx, $cond(
              $ret("56eeb7b5cc0dede85ee9132a9c9ca897", ctx, (isNotDefined($ret("56eeb7b5cc0dede85ee9132a9c9ca897", ctx, ctxValue)))), () => $ret("47e1f85d9ec3f4f8882526c4caf8eefb", ctx, 2.), () => $ret("56eeb7b5cc0dede85ee9132a9c9ca897", ctx, ctxValue))),
            () => $ret("8cdaf7df01908998a9f8bdd4c1cc494b", ctx, 3.))))), () => $ret("8cdaf7df01908998a9f8bdd4c1cc494b", ctx, 3.), () => $ret("56eeb7b5cc0dede85ee9132a9c9ca897", ctx, $cond(
          $ret("56eeb7b5cc0dede85ee9132a9c9ca897", ctx, (isNotDefined($ret("56eeb7b5cc0dede85ee9132a9c9ca897", ctx, ctxValue)))), () => $ret("47e1f85d9ec3f4f8882526c4caf8eefb", ctx, 2.), () => $ret("56eeb7b5cc0dede85ee9132a9c9ca897", ctx, ctxValue)))))
    )
  
  function _m(ctx, params, ctxValue) {
    return /** @type {number} */ (
      $ret("c8f39705033f68b52c9d373a5b191449", ctx, $round("nearest", $ret("07923d849cb5b4aa1d2e70a434afe727", ctx, $cond(
        $ret("07923d849cb5b4aa1d2e70a434afe727", ctx, (isNotDefined($ret("07923d849cb5b4aa1d2e70a434afe727", ctx, ctxValue)))), () => $ret("07923d849cb5b4aa1d2e70a434afe727", ctx, $get("m", ctx, params)), () => $ret("07923d849cb5b4aa1d2e70a434afe727", ctx, ctxValue))), () => $ret("0d97164b265ab7f7f0a1b55bb638068a", ctx, 2.3)))
    )
  
  function _n(ctx, params, ctxValue) {
    return /** @type {number} */ (
      $ret("0e1917f3c575b5b2f4acdc8ea232cfc0", ctx, $round("down", $ret("0927b2206a34fe62bf89d95c099754ac", ctx, $cond(
        $ret("0927b2206a34fe62bf89d95c099754ac", ctx, (isNotDefined($ret("0927b2206a34fe62bf89d95c099754ac", ctx, ctxValue)))), () => $ret("0927b2206a34fe62bf89d95c099754ac", ctx, $get("n", ctx, params)), () => $ret("0927b2206a34fe62bf89d95c099754ac", ctx, ctxValue))), () => $ret("e3535b4eda3a1d9c210abc41025eca02", ctx, 2.3)))
    )
  
  function _o(ctx, params, ctxValue) {
    return /** @type {number} */ (
      $ret("3b71150ee49b55c223144a1429307e06", ctx, $round("up", $ret("327285dbddde707fa648a1b6b19c16f9", ctx, $cond(
        $ret("327285dbddde707fa648a1b6b19c16f9", ctx, (isNotDefined($ret("327285dbddde707fa648a1b6b19c16f9", ctx, ctxValue)))), () => $ret("327285dbddde707fa648a1b6b19c16f9", ctx, $get("o", ctx, params)), () => $ret("327285dbddde707fa648a1b6b19c16f9", ctx, ctxValue))), () => $ret("0c9894acc6b45b8cfd40e5904d603f47", ctx, 2.3)))
    )
