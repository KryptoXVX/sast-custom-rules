require 'nokogiri'
require 'rexml/document'
require 'rexml/streamlistener'
require 'ox'
require 'Oga'
require 'lib/xml'

def test_params
  user_input = params[:xml]
  # ruleid: glappsec_xml-injection-unsafe-xml-libraries
  rexml_doc = REXML::Document.new(user_input) # REXML doc
  # ruleid: glappsec_xml-injection-unsafe-xml-libraries
  ox_doc = Ox.parse(user_input) # Ox parse
  # ruleid: glappsec_xml-injection-unsafe-xml-libraries
  ox_load = Ox.load(user_input) # Ox load
  # ruleid: glappsec_xml-injection-unsafe-xml-libraries
  oga_doc = Oga.parse(user_input) # Oga parse
  # ruleid: glappsec_xml-injection-unsafe-xml-libraries
  oga_xml = Oga.parse_xml(user_input) # Oga XML parse
  # ruleid: glappsec_xml-injection-unsafe-xml-libraries
  lib_xml_parse = XML::Parser.string(user_input) # lib/xml parse
  # ok: glappsec_xml-injection-unsafe-xml-libraries
  nokogiri_doc = Nokogiri::XML(user_input) # Nokogiri doc
  # ok: glappsec_xml-injection-unsafe-xml-libraries
  nokogiri_doc_parse = Nokogiri::XML::Document.parse(user_input) # Nokogiri parse
  # ok: glappsec_xml-injection-unsafe-xml-libraries
  nokogiri_frag = Nokogiri::XML::DocumentFragment.parse(user_input) # Nokogiri fragment
end

def test_cookies
  user_input = cookies[:xml]
  # ruleid: glappsec_xml-injection-unsafe-xml-libraries
  rexml_doc = REXML::Document.new(user_input) # REXML doc
  # ruleid: glappsec_xml-injection-unsafe-xml-libraries
  ox_doc = Ox.parse(user_input) # Ox parse
  # ruleid: glappsec_xml-injection-unsafe-xml-libraries
  ox_load = Ox.load(user_input) # Ox load
  # ruleid: glappsec_xml-injection-unsafe-xml-libraries
  oga_doc = Oga.parse(user_input) # Oga parse
  # ruleid: glappsec_xml-injection-unsafe-xml-libraries
  oga_xml = Oga.parse_xml(user_input) # Oga XML parse
  # ruleid: glappsec_xml-injection-unsafe-xml-libraries
  lib_xml_parse = XML::Parser.string(user_input) # lib/xml parse
  # ok: glappsec_xml-injection-unsafe-xml-libraries
  nokogiri_doc = Nokogiri::XML(user_input) # Nokogiri doc
  # ok: glappsec_xml-injection-unsafe-xml-libraries
  nokogiri_doc_parse = Nokogiri::XML::Document.parse(user_input) # Nokogiri parse
  # ok: glappsec_xml-injection-unsafe-xml-libraries
  nokogiri_frag = Nokogiri::XML::DocumentFragment.parse(user_input) # Nokogiri fragment
end

def test_headers
  user_input = request.headers['XML']
  # ruleid: glappsec_xml-injection-unsafe-xml-libraries
  rexml_doc = REXML::Document.new(user_input) # REXML doc
  listener = MyListener.new
  # ruleid: glappsec_xml-injection-unsafe-xml-libraries
  REXML::Document.parse_stream(user_input, listener)
  # ruleid: glappsec_xml-injection-unsafe-xml-libraries
  ox_doc = Ox.parse(user_input) # Ox parse
  # ruleid: glappsec_xml-injection-unsafe-xml-libraries
  ox_load = Ox.load(user_input) # Ox load
  # ruleid: glappsec_xml-injection-unsafe-xml-libraries
  oga_doc = Oga.parse(user_input) # Oga parse
  # ruleid: glappsec_xml-injection-unsafe-xml-libraries
  oga_xml = Oga.parse_xml(user_input) # Oga XML parse
  # ruleid: glappsec_xml-injection-unsafe-xml-libraries
  lib_xml_parse = XML::Parser.string(user_input) # lib/xml parse
  # ok: glappsec_xml-injection-unsafe-xml-libraries
  nokogiri_doc = Nokogiri::XML(user_input) # Nokogiri doc
  # ok: glappsec_xml-injection-unsafe-xml-libraries
  nokogiri_doc_parse = Nokogiri::XML::Document.parse(user_input) # Nokogiri parse
  # ok: glappsec_xml-injection-unsafe-xml-libraries
  nokogiri_frag = Nokogiri::XML::DocumentFragment.parse(user_input) # Nokogiri fragment
end

def test_query_parameters
  user_input = request.query_parameters[:xml]
  # ruleid: glappsec_xml-injection-unsafe-xml-libraries
  rexml_doc = REXML::Document.new(user_input) # REXML doc
  # ruleid: glappsec_xml-injection-unsafe-xml-libraries
  ox_doc = Ox.parse(user_input) # Ox parse
  # ruleid: glappsec_xml-injection-unsafe-xml-libraries
  ox_load = Ox.load(user_input) # Ox load
  # ruleid: glappsec_xml-injection-unsafe-xml-libraries
  oga_doc = Oga.parse(user_input) # Oga parse
  # ruleid: glappsec_xml-injection-unsafe-xml-libraries
  oga_xml = Oga.parse_xml(user_input) # Oga XML parse
  # ruleid: glappsec_xml-injection-unsafe-xml-libraries
  lib_xml_parse = XML::Parser.string(user_input) # lib/xml parse
  # ok: glappsec_xml-injection-unsafe-xml-libraries
  nokogiri_doc = Nokogiri::XML(user_input) # Nokogiri doc
  # ok: glappsec_xml-injection-unsafe-xml-libraries
  nokogiri_doc_parse = Nokogiri::XML::Document.parse(user_input) # Nokogiri parse
  # ok: glappsec_xml-injection-unsafe-xml-libraries
  nokogiri_frag = Nokogiri::XML::DocumentFragment.parse(user_input) # Nokogiri fragment
end

class TestListener
  include REXML::StreamListener
end

def test_rxml_stream
  test_listener = TestListener.new
  params_input = params[:xml]
  # ruleid: glappsec_xml-injection-unsafe-xml-libraries
  REXML::Document.parse_stream(params_input, test_listener)
  cookies_input = cookies[:xml]
  # ruleid: glappsec_xml-injection-unsafe-xml-libraries
  REXML::Document.parse_stream(cookies_input, test_listener)
  headers_input = request.headers['XML']
  # ruleid: glappsec_xml-injection-unsafe-xml-libraries
  REXML::Document.parse_stream(headers_input, test_listener)
  query_params_input = request.query_parameters[:xml]
  # ruleid: glappsec_xml-injection-unsafe-xml-libraries
  REXML::Document.parse_stream(query_params_input, test_listener)
end