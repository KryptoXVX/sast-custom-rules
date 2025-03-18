require 'nokogiri'

def test_noent
    options = Nokogiri::XML::ParseOptions::NOENT | Nokogiri::XML::ParseOptions::NONET

    #ruleid: glappsec_xml-injection-change-unsafe-nokogiri-parse-option
    doc = Nokogiri::XML(xml, nil, nil, options) do |config|
        # Prevents network access
        config.nonet
        # Disables entity expansion
        config.noent
        # Disables DTD loading
        config.nodtdload
    end

end

def test_huge
    options = Nokogiri::XML::ParseOptions::NOENT | Nokogiri::XML::ParseOptions::NONET
    #ruleid: glappsec_xml-injection-change-unsafe-nokogiri-parse-option
    doc = Nokogiri::XML(xml, nil, nil, options) do |config|
        config.huge
        config.nodtdload
        # Disables DTD loading
    end
end

def test_dtdload
    options = Nokogiri::XML::ParseOptions::NOENT | Nokogiri::XML::ParseOptions::NONET
    #ruleid: glappsec_xml-injection-change-unsafe-nokogiri-parse-option
    doc = Nokogiri::XML(xml, nil, nil, options) do |config|
        config.nohuge
        # Disables DTD loading
        config.dtdload
    end
end

def test_nononet
    options = Nokogiri::XML::ParseOptions::NOENT | Nokogiri::XML::ParseOptions::NONET
    #ruleid: glappsec_xml-injection-change-unsafe-nokogiri-parse-option
    doc = Nokogiri::XML(xml, nil, nil, options) do |config|
        config.nononet
        # Disables DTD loading
        config.nodtdload
    end
end

def test_safe
    options = Nokogiri::XML::ParseOptions::NOENT | Nokogiri::XML::ParseOptions::NONET
    #ok: glappsec_xml-injection-change-unsafe-nokogiri-parse-option
    doc = Nokogiri::XML(xml, nil, nil, options) do |config|
        config.nonet
        config.nohuge
        # Disables DTD loading
        config.nodtdload
    end
end