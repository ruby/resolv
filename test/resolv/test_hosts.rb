# frozen_string_literal: false
require 'test/unit'
require 'resolv'
require 'tempfile'

class TestResolvHosts < Test::Unit::TestCase
  def test_leading_whitespace_line
    t = Tempfile.new('resolv_hosts_test')
    t.write("  1.2.3.4 service.internal another.internal\n")
    t.close
    hosts = Resolv::Hosts.new(t.path)
    assert_equal('1.2.3.4', hosts.getaddress('service.internal'))
    assert_equal('1.2.3.4', hosts.getaddress('another.internal'))
    assert_equal(['1.2.3.4'], hosts.getaddresses('service.internal'))
  ensure
    t.close! if t
  end
end
