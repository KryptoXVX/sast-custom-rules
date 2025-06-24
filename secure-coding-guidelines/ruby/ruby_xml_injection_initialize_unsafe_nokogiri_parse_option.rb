require 'nokogiri'

def test_params
  # ruleid: glappsec_xml-injection-initialize-unsafe-nokogiri-parse-option
  nokogiri_huge = Nokogiri::XML::ParseOptions.new(Nokogiri::XML::ParseOptions::HUGE) # Nokogiri HUGE parse option
  # ruleid: glappsec_xml-injection-initialize-unsafe-nokogiri-parse-option
  nokogiri_huge = Nokogiri::XML::ParseOptions.new(Nokogiri::XML::ParseOptions::NOHUGE, Nokogiri::XML::ParseOptions::DTDLOAD)
  # ruleid: glappsec_xml-injection-initialize-unsafe-nokogiri-parse-option
  nokogiri_dtdload = Nokogiri::XML::ParseOptions.new(Nokogiri::XML::ParseOptions::DTDLOAD) # Nokogiri DTDLOAD parse option
  # ruleid: glappsec_xml-injection-initialize-unsafe-nokogiri-parse-option
  nokogiri_noent = Nokogiri::XML::ParseOptions.new(Nokogiri::XML::ParseOptions::NOENT) # Nokogiri NOENT parse option
  # ok: glappsec_xml-injection-initialize-unsafe-nokogiri-parse-option
  nokogiri_nononet = Nokogiri::XML::ParseOptions.new(Nokogiri::XML::ParseOptions::NONET) # Nokogiri NONONET parse option
  # ruleid: glappsec_xml-injection-initialize-unsafe-nokogiri-parse-option
  nokogiri_nononet = Nokogiri::XML::ParseOptions.new(Nokogiri::XML::ParseOptions::NONONET) # Nokogiri NONONET parse option
end