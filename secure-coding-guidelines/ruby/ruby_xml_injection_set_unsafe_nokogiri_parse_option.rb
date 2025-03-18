require 'nokogiri'

def test_nokogiri_parse_opts
  # ok: glappsec_xml-injection-set-unsafe-nokogiri-parse-option
  parse_options = Nokogiri::XML::ParseOptions.new()
  # ruleid: glappsec_xml-injection-set-unsafe-nokogiri-parse-option
  parse_options.huge
  # ruleid: glappsec_xml-injection-set-unsafe-nokogiri-parse-option
  parse_options.dtdload
  # ruleid: glappsec_xml-injection-set-unsafe-nokogiri-parse-option
  parse_options.noent
  # ruleid: glappsec_xml-injection-set-unsafe-nokogiri-parse-option
  parse_options.nononet
end

def test_nokogiri_parse_opts2
  # ok: glappsec_xml-injection-set-unsafe-nokogiri-parse-option
  parse_options1 = Nokogiri::XML::ParseOptions.new.nohuge.pedantic
  # ruleid: glappsec_xml-injection-set-unsafe-nokogiri-parse-option
  parse_options = Nokogiri::XML::ParseOptions.new.huge.pedantic
  # ok: glappsec_xml-injection-set-unsafe-nokogiri-parse-option
  parse_options.nohuge
  # ruleid: glappsec_xml-injection-set-unsafe-nokogiri-parse-option
  parse_options.dtdload
  # ruleid: glappsec_xml-injection-set-unsafe-nokogiri-parse-option
  parse_options.noent
  # ruleid: glappsec_xml-injection-set-unsafe-nokogiri-parse-option
  parse_options.nononet
end

# If they set a valid setting and then an unsafe setting we should catch that
def test_nokogiri_parse_opts3
  #ok: glappsec_xml-injection-set-unsafe-nokogiri-parse-option
  parse_options1 = Nokogiri::XML::ParseOptions.new().nohuge.nonet
  # ruleid: glappsec_xml-injection-set-unsafe-nokogiri-parse-option
  parse_options = Nokogiri::XML::ParseOptions.new.nohuge.noent
  # ok: glappsec_xml-injection-set-unsafe-nokogiri-parse-option
  parse_options.nohuge
  # ruleid: glappsec_xml-injection-set-unsafe-nokogiri-parse-option
  parse_options.dtdload
  # ruleid: glappsec_xml-injection-set-unsafe-nokogiri-parse-option
  parse_options.noent
  # ruleid: glappsec_xml-injection-set-unsafe-nokogiri-parse-option
  parse_options.nononet
end

def test_non_Nokogiri_classes
  # ok: glappsec_xml-injection-set-unsafe-nokogiri-parse-option
  random_class.huge
  # ok: glappsec_xml-injection-set-unsafe-nokogiri-parse-option
  random_class.dtdload
  # ok: glappsec_xml-injection-set-unsafe-nokogiri-parse-option
  random_class.nohuge.noent
  # ok: glappsec_xml-injection-set-unsafe-nokogiri-parse-option
  random_class.nonet
end