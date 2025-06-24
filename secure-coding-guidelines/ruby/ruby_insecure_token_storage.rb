# This file contains various test cases for the Semgrep rule that detects insecure token storage

class TestModel
  # ruleid: glappsec_insecure-authentication-token-storage
  add_authentication_token_field :health_check_access_token, insecure: true
  
  # ruleid: glappsec_insecure-authentication-token-storage
  add_authentication_token_field :api_key, insecure: true
  
  # ruleid: glappsec_insecure-authentication-token-storage
  add_authentication_token_field :admin_token, insecure: true
  
  # Multiple insecure tokens in different lines (all should match)
  # ruleid: glappsec_insecure-authentication-token-storage
  add_authentication_token_field :backup_token, insecure: true
  # ruleid: glappsec_insecure-authentication-token-storage
  add_authentication_token_field :emergency_access, insecure: true
  
  # Secure configuration examples (should NOT match)
  # ok: glappsec_insecure-authentication-token-storage
  add_authentication_token_field :secure_token, encrypted: :required
  
  # ok: glappsec_insecure-authentication-token-storage
  add_authentication_token_field :digested_token, digest: true
  
  # ok: glappsec_insecure-authentication-token-storage
  add_authentication_token_field :almost_insecure_token, some_other_param: "value"
  
  # ok: glappsec_insecure-authentication-token-storage
  add_token_field :unrelated_token, insecure: true
  
  # Comment mentioning insecure: true (should NOT match)
  # The following is secure despite the comment: add_authentication_token_field :token, insecure: true
  
  # String that looks like our pattern (should NOT match)
  # ok: glappsec_insecure-authentication-token-storage
  token_config = "add_authentication_token_field :fake_token, insecure: true"
end

# Additional class with more test cases
class AnotherTestModel
  # Multi-line declaration (should match)
  # ruleid: glappsec_insecure-authentication-token-storage
  add_authentication_token_field :multi_line_token, 
                                insecure: true
                                
  # Method call with block and insecure flag (should match)
  # ruleid: glappsec_insecure-authentication-token-storage
  add_authentication_token_field :block_token, insecure: true do |token|
    # Block content
  end
end
