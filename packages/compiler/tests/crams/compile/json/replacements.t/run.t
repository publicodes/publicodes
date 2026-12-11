Replacements — exception chain :

  $ publicodes compile ./chain/ -t json -o -
  {
    "base": {
      "type": "unknown",
      "id": "0c489c2a71eebb8bf7a5b82ca3363f64",
      "position": {
        "file": "./chain/rules.publicodes",
        "start": { "index": 0, "line": 1, "column": 1 },
        "end": { "index": 3, "line": 1, "column": 4 }
      },
      "value_mechanism": {
        "kind": "not_defined",
        "type": "unknown",
        "id": "bd2f0747428d8ee6d0ef604b70c0da0d",
        "position": {
          "file": "./chain/rules.publicodes",
          "start": { "index": 5, "line": 1, "column": 6 },
          "end": { "index": 4, "line": 1, "column": 5 }
        }
      },
      "chained_mechanisms": []
    },
    "e1": {
      "type": "number",
      "unit": "€",
      "id": "15b2a37f3a76f6fe72b7440231f39b92",
      "position": {
        "file": "./chain/rules.publicodes",
        "start": { "index": 6, "line": 2, "column": 1 },
        "end": { "index": 7, "line": 2, "column": 2 }
      },
      "replaces": [
        {
          "reference": "base",
          "only_in": [],
          "except_in": [],
          "exclusive": false,
          "position": {
            "file": "./chain/rules.publicodes",
            "start": { "index": 22, "line": 3, "column": 13 },
            "end": { "index": 25, "line": 3, "column": 16 }
          }
        }
      ],
      "value_mechanism": {
        "kind": "value",
        "type": "number",
        "unit": "€",
        "id": "e7d8f438dd35d91e1755be89c76d1bac",
        "position": {
          "file": "./chain/rules.publicodes",
          "start": { "index": 29, "line": 4, "column": 3 },
          "end": { "index": 34, "line": 4, "column": 8 }
        },
        "parameters": {
          "value_mechanism": {
            "kind": "expr",
            "type": "number",
            "unit": "€",
            "id": "5995ac33bf1f45eb954da5173e6edf4c",
            "position": {
              "file": "./chain/rules.publicodes",
              "start": { "index": 37, "line": 4, "column": 11 },
              "end": { "index": 39, "line": 4, "column": 13 }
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
              "id": "5995ac33bf1f45eb954da5173e6edf4c",
              "position": {
                "file": "./chain/rules.publicodes",
                "start": { "index": 37, "line": 4, "column": 11 },
                "end": { "index": 39, "line": 4, "column": 13 }
              }
            }
          },
          "chained_mechanisms": []
        }
      },
      "chained_mechanisms": []
    },
    "e2": {
      "type": "number",
      "unit": "€",
      "id": "0f6491604689b33b143d8e742f86d4df",
      "position": {
        "file": "./chain/rules.publicodes",
        "start": { "index": 41, "line": 5, "column": 1 },
        "end": { "index": 42, "line": 5, "column": 2 }
      },
      "replaces": [
        {
          "reference": "e1",
          "only_in": [],
          "except_in": [],
          "exclusive": false,
          "position": {
            "file": "./chain/rules.publicodes",
            "start": { "index": 57, "line": 6, "column": 13 },
            "end": { "index": 58, "line": 6, "column": 14 }
          }
        }
      ],
      "value_mechanism": {
        "kind": "value",
        "type": "number",
        "unit": "€",
        "id": "bb026977fafa33531b3fd3bcd196f50b",
        "position": {
          "file": "./chain/rules.publicodes",
          "start": { "index": 62, "line": 7, "column": 3 },
          "end": { "index": 67, "line": 7, "column": 8 }
        },
        "parameters": {
          "value_mechanism": {
            "kind": "expr",
            "type": "number",
            "unit": "€",
            "id": "ed7af88b58df5cc23ffac22b0f34c056",
            "position": {
              "file": "./chain/rules.publicodes",
              "start": { "index": 70, "line": 7, "column": 11 },
              "end": { "index": 72, "line": 7, "column": 13 }
            },
            "parameters": {
              "kind": "constant",
              "type": "number",
              "unit": "€",
              "parameters": {
                "kind": "const_number",
                "value": 1.0,
                "unit": "€"
              },
              "id": "ed7af88b58df5cc23ffac22b0f34c056",
              "position": {
                "file": "./chain/rules.publicodes",
                "start": { "index": 70, "line": 7, "column": 11 },
                "end": { "index": 72, "line": 7, "column": 13 }
              }
            }
          },
          "chained_mechanisms": []
        }
      },
      "chained_mechanisms": []
    },
    "x": {
      "type": "number",
      "unit": "€",
      "id": "b4b9a1fb704c6967acebf49c87ea430c",
      "position": {
        "file": "./chain/rules.publicodes",
        "start": { "index": 74, "line": 8, "column": 1 },
        "end": { "index": 74, "line": 8, "column": 1 }
      },
      "value_mechanism": {
        "kind": "expr",
        "type": "number",
        "unit": "€",
        "id": "9ff29b53d410eb82613e50ad3a2d382a",
        "position": {
          "file": "./chain/rules.publicodes",
          "start": { "index": 77, "line": 8, "column": 4 },
          "end": { "index": 80, "line": 8, "column": 7 }
        },
        "parameters": {
          "kind": "ref",
          "type": "number",
          "unit": "€",
          "parameters": {
            "rule": "base",
            "replaced_by": [
              { "rule": "e1", "replaced_by": [ { "rule": "e2" } ] }
            ]
          },
          "id": "9ff29b53d410eb82613e50ad3a2d382a",
          "position": {
            "file": "./chain/rules.publicodes",
            "start": { "index": 77, "line": 8, "column": 4 },
            "end": { "index": 80, "line": 8, "column": 7 }
          }
        }
      },
      "chained_mechanisms": []
    }
  }

Replacements — exclusive candidates :

  $ publicodes compile ./exclusive/ -t json -o -
  {
    "other": {
      "type": "unknown",
      "id": "16369378a00adc40e3f7089ada826956",
      "position": {
        "file": "./exclusive/rules.publicodes",
        "start": { "index": 0, "line": 1, "column": 1 },
        "end": { "index": 4, "line": 1, "column": 5 }
      },
      "value_mechanism": {
        "kind": "not_defined",
        "type": "unknown",
        "id": "01d50fd4e0faf3130bfc17a3071fcfbf",
        "position": {
          "file": "./exclusive/rules.publicodes",
          "start": { "index": 6, "line": 1, "column": 7 },
          "end": { "index": 5, "line": 1, "column": 6 }
        }
      },
      "chained_mechanisms": []
    },
    "a": {
      "type": "number",
      "unit": "€",
      "id": "3fef94e9f9493856b3a17615bcd3866e",
      "position": {
        "file": "./exclusive/rules.publicodes",
        "start": { "index": 7, "line": 2, "column": 1 },
        "end": { "index": 7, "line": 2, "column": 1 }
      },
      "replaces": [
        {
          "reference": "other",
          "only_in": [],
          "except_in": [],
          "exclusive": true,
          "position": {
            "file": "./exclusive/rules.publicodes",
            "start": { "index": 40, "line": 4, "column": 19 },
            "end": { "index": 44, "line": 4, "column": 23 }
          }
        }
      ],
      "value_mechanism": {
        "kind": "value",
        "type": "number",
        "unit": "€",
        "id": "e72514e4edd7dcec0e633ba896682fc7",
        "position": {
          "file": "./exclusive/rules.publicodes",
          "start": { "index": 66, "line": 6, "column": 3 },
          "end": { "index": 71, "line": 6, "column": 8 }
        },
        "parameters": {
          "value_mechanism": {
            "kind": "expr",
            "type": "number",
            "unit": "€",
            "id": "479a84f691ed1d6c576584f4c6eb9e3b",
            "position": {
              "file": "./exclusive/rules.publicodes",
              "start": { "index": 74, "line": 6, "column": 11 },
              "end": { "index": 78, "line": 6, "column": 15 }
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
              "id": "479a84f691ed1d6c576584f4c6eb9e3b",
              "position": {
                "file": "./exclusive/rules.publicodes",
                "start": { "index": 74, "line": 6, "column": 11 },
                "end": { "index": 78, "line": 6, "column": 15 }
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
      "id": "155acf1f60ea0ea77c5cdf0a9a10bdb6",
      "position": {
        "file": "./exclusive/rules.publicodes",
        "start": { "index": 80, "line": 7, "column": 1 },
        "end": { "index": 80, "line": 7, "column": 1 }
      },
      "replaces": [
        {
          "reference": "other",
          "only_in": [],
          "except_in": [],
          "exclusive": true,
          "position": {
            "file": "./exclusive/rules.publicodes",
            "start": { "index": 113, "line": 9, "column": 19 },
            "end": { "index": 117, "line": 9, "column": 23 }
          }
        }
      ],
      "value_mechanism": {
        "kind": "value",
        "type": "number",
        "unit": "€",
        "id": "1545b48a889218a343131154e25d4a94",
        "position": {
          "file": "./exclusive/rules.publicodes",
          "start": { "index": 139, "line": 11, "column": 3 },
          "end": { "index": 144, "line": 11, "column": 8 }
        },
        "parameters": {
          "value_mechanism": {
            "kind": "expr",
            "type": "number",
            "unit": "€",
            "id": "3674663832a7e98242272d680ee27087",
            "position": {
              "file": "./exclusive/rules.publicodes",
              "start": { "index": 147, "line": 11, "column": 11 },
              "end": { "index": 149, "line": 11, "column": 13 }
            },
            "parameters": {
              "kind": "constant",
              "type": "number",
              "unit": "€",
              "parameters": {
                "kind": "const_number",
                "value": 0.0,
                "unit": "€"
              },
              "id": "3674663832a7e98242272d680ee27087",
              "position": {
                "file": "./exclusive/rules.publicodes",
                "start": { "index": 147, "line": 11, "column": 11 },
                "end": { "index": 149, "line": 11, "column": 13 }
              }
            }
          },
          "chained_mechanisms": []
        }
      },
      "chained_mechanisms": []
    },
    "x": {
      "type": "number",
      "unit": "€",
      "id": "1a9c7f7d1cff385783a39843a6339614",
      "position": {
        "file": "./exclusive/rules.publicodes",
        "start": { "index": 151, "line": 12, "column": 1 },
        "end": { "index": 151, "line": 12, "column": 1 }
      },
      "value_mechanism": {
        "kind": "expr",
        "type": "number",
        "unit": "€",
        "id": "7e1be69b2a4d685fabc9e3d11c004c15",
        "position": {
          "file": "./exclusive/rules.publicodes",
          "start": { "index": 154, "line": 12, "column": 4 },
          "end": { "index": 158, "line": 12, "column": 8 }
        },
        "parameters": {
          "kind": "ref",
          "type": "number",
          "unit": "€",
          "parameters": {
            "rule": "other",
            "replaced_by": [ { "rule": "b" }, { "rule": "a" } ]
          },
          "id": "7e1be69b2a4d685fabc9e3d11c004c15",
          "position": {
            "file": "./exclusive/rules.publicodes",
            "start": { "index": 154, "line": 12, "column": 4 },
            "end": { "index": 158, "line": 12, "column": 8 }
          }
        }
      },
      "chained_mechanisms": []
    }
  }

Replacements — scope (« dans » / « sauf dans ») :

  $ publicodes compile ./scope/ -t json -o -
  {
    "base": {
      "type": "unknown",
      "id": "6674d360845976e552afdd11360cc067",
      "position": {
        "file": "./scope/rules.publicodes",
        "start": { "index": 0, "line": 1, "column": 1 },
        "end": { "index": 3, "line": 1, "column": 4 }
      },
      "value_mechanism": {
        "kind": "not_defined",
        "type": "unknown",
        "id": "c418fd4c6de727fc599e47515f539156",
        "position": {
          "file": "./scope/rules.publicodes",
          "start": { "index": 5, "line": 1, "column": 6 },
          "end": { "index": 4, "line": 1, "column": 5 }
        }
      },
      "chained_mechanisms": []
    },
    "e1": {
      "type": "number",
      "unit": "€",
      "id": "82879ec8a72ff2bfbee2a5cc1360ac28",
      "position": {
        "file": "./scope/rules.publicodes",
        "start": { "index": 6, "line": 2, "column": 1 },
        "end": { "index": 7, "line": 2, "column": 2 }
      },
      "replaces": [
        {
          "reference": "base",
          "only_in": [],
          "except_in": [ "x" ],
          "exclusive": false,
          "position": {
            "file": "./scope/rules.publicodes",
            "start": { "index": 40, "line": 4, "column": 19 },
            "end": { "index": 43, "line": 4, "column": 22 }
          }
        }
      ],
      "value_mechanism": {
        "kind": "value",
        "type": "number",
        "unit": "€",
        "id": "514ac6dbae9e036e48cb3fe51affe6b7",
        "position": {
          "file": "./scope/rules.publicodes",
          "start": { "index": 64, "line": 6, "column": 3 },
          "end": { "index": 69, "line": 6, "column": 8 }
        },
        "parameters": {
          "value_mechanism": {
            "kind": "expr",
            "type": "number",
            "unit": "€",
            "id": "eb4bac04065f517da9c57e26bba4dd16",
            "position": {
              "file": "./scope/rules.publicodes",
              "start": { "index": 72, "line": 6, "column": 11 },
              "end": { "index": 74, "line": 6, "column": 13 }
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
              "id": "eb4bac04065f517da9c57e26bba4dd16",
              "position": {
                "file": "./scope/rules.publicodes",
                "start": { "index": 72, "line": 6, "column": 11 },
                "end": { "index": 74, "line": 6, "column": 13 }
              }
            }
          },
          "chained_mechanisms": []
        }
      },
      "chained_mechanisms": []
    },
    "x": {
      "type": "unknown",
      "id": "4393e83f6fe5f420a594bac48e35ab2b",
      "position": {
        "file": "./scope/rules.publicodes",
        "start": { "index": 76, "line": 7, "column": 1 },
        "end": { "index": 76, "line": 7, "column": 1 }
      },
      "value_mechanism": {
        "kind": "expr",
        "type": "unknown",
        "id": "a2eda184675dcc3116f2549c08a65492",
        "position": {
          "file": "./scope/rules.publicodes",
          "start": { "index": 79, "line": 7, "column": 4 },
          "end": { "index": 82, "line": 7, "column": 7 }
        },
        "parameters": {
          "kind": "ref",
          "parameters": { "rule": "base" },
          "id": "a2eda184675dcc3116f2549c08a65492",
          "position": {
            "file": "./scope/rules.publicodes",
            "start": { "index": 79, "line": 7, "column": 4 },
            "end": { "index": 82, "line": 7, "column": 7 }
          }
        }
      },
      "chained_mechanisms": []
    },
    "y": {
      "type": "number",
      "unit": "€",
      "id": "1c56424915ad1846665ba5f4a288faaa",
      "position": {
        "file": "./scope/rules.publicodes",
        "start": { "index": 84, "line": 8, "column": 1 },
        "end": { "index": 84, "line": 8, "column": 1 }
      },
      "value_mechanism": {
        "kind": "expr",
        "type": "number",
        "unit": "€",
        "id": "3bbe8ee7491bbe422214ad25220f8caa",
        "position": {
          "file": "./scope/rules.publicodes",
          "start": { "index": 87, "line": 8, "column": 4 },
          "end": { "index": 90, "line": 8, "column": 7 }
        },
        "parameters": {
          "kind": "ref",
          "type": "number",
          "unit": "€",
          "parameters": { "rule": "base", "replaced_by": [ { "rule": "e1" } ] },
          "id": "3bbe8ee7491bbe422214ad25220f8caa",
          "position": {
            "file": "./scope/rules.publicodes",
            "start": { "index": 87, "line": 8, "column": 4 },
            "end": { "index": 90, "line": 8, "column": 7 }
          }
        }
      },
      "chained_mechanisms": []
    }
  }

Replacements — « rend non applicable » :

  $ publicodes compile ./make-not-applicable/ -t json -o -
  {
    "base": {
      "type": "unknown",
      "id": "f291d2b000084a8d2059ef56738036ba",
      "position": {
        "file": "./make-not-applicable/rules.publicodes",
        "start": { "index": 0, "line": 1, "column": 1 },
        "end": { "index": 3, "line": 1, "column": 4 }
      },
      "value_mechanism": {
        "kind": "not_defined",
        "type": "unknown",
        "id": "d5bc40798badce9c7e2d7164386e6d2d",
        "position": {
          "file": "./make-not-applicable/rules.publicodes",
          "start": { "index": 5, "line": 1, "column": 6 },
          "end": { "index": 4, "line": 1, "column": 5 }
        }
      },
      "chained_mechanisms": []
    },
    "v": {
      "type": "boolean",
      "id": "6989ce626b611404d660bac1656eb210",
      "position": {
        "file": "./make-not-applicable/rules.publicodes",
        "start": { "index": 6, "line": 2, "column": 1 },
        "end": { "index": 6, "line": 2, "column": 1 }
      },
      "makes_not_applicable": [
        {
          "reference": "base",
          "only_in": [],
          "except_in": [],
          "exclusive": false,
          "position": {
            "file": "./make-not-applicable/rules.publicodes",
            "start": { "index": 32, "line": 3, "column": 24 },
            "end": { "index": 35, "line": 3, "column": 27 }
          }
        }
      ],
      "value_mechanism": {
        "kind": "value",
        "type": "boolean",
        "id": "0bcc10dd57a0c8514c8822fbfdcd1d8a",
        "position": {
          "file": "./make-not-applicable/rules.publicodes",
          "start": { "index": 39, "line": 4, "column": 3 },
          "end": { "index": 44, "line": 4, "column": 8 }
        },
        "parameters": {
          "value_mechanism": {
            "kind": "expr",
            "type": "boolean",
            "id": "db3d0b0ee063d48a8ec97640d46a92a9",
            "position": {
              "file": "./make-not-applicable/rules.publicodes",
              "start": { "index": 47, "line": 4, "column": 11 },
              "end": { "index": 49, "line": 4, "column": 13 }
            },
            "parameters": {
              "kind": "constant",
              "type": "boolean",
              "parameters": { "kind": "const_boolean", "value": true },
              "id": "db3d0b0ee063d48a8ec97640d46a92a9",
              "position": {
                "file": "./make-not-applicable/rules.publicodes",
                "start": { "index": 47, "line": 4, "column": 11 },
                "end": { "index": 49, "line": 4, "column": 13 }
              }
            }
          },
          "chained_mechanisms": []
        }
      },
      "chained_mechanisms": []
    },
    "x": {
      "type": "unknown",
      "id": "8a47d1b4ee2485bd77ef9ad9469ef274",
      "position": {
        "file": "./make-not-applicable/rules.publicodes",
        "start": { "index": 51, "line": 5, "column": 1 },
        "end": { "index": 51, "line": 5, "column": 1 }
      },
      "value_mechanism": {
        "kind": "expr",
        "type": "unknown",
        "id": "07854a00fa2c6c96b9616d231087e430",
        "position": {
          "file": "./make-not-applicable/rules.publicodes",
          "start": { "index": 54, "line": 5, "column": 4 },
          "end": { "index": 57, "line": 5, "column": 7 }
        },
        "parameters": {
          "kind": "ref",
          "parameters": {
            "rule": "base",
            "made_not_applicable_by": [ { "rule": "v" } ]
          },
          "id": "07854a00fa2c6c96b9616d231087e430",
          "position": {
            "file": "./make-not-applicable/rules.publicodes",
            "start": { "index": 54, "line": 5, "column": 4 },
            "end": { "index": 57, "line": 5, "column": 7 }
          }
        }
      },
      "chained_mechanisms": []
    }
  }
