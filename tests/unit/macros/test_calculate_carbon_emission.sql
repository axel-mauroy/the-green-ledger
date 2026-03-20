/*
   Test Unitaire du Domaine : calculate_carbon_emission
   Note : On utilise ici le pattern de test intégré de dbt v1.8+
*/

UNIT_TEST calculate_carbon_emission_test:
  - input:
      usage: 100
      factor_type: 'ELECTRICITY'
    expected: 50.0  -- 100 * 0.5

  - input:
      usage: 10
      factor_type: 'FUEL'
    expected: 25.0  -- 10 * 2.5

  - input:
      usage: null
      factor_type: 'GAS'
    expected: 0.0   -- COALESCE(null, 0) * 2.0 = 0

  - input:
      usage: 50
      factor_type: null
    expected: 0.0   -- factor_type inconnu
