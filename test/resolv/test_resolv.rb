# frozen_string_literal: false
require 'test/unit'
require 'resolv'

class TestResolv < Test::Unit::TestCase
  def test_use_ipv6_without_braces
    bug22508 = '[ruby-core:127338] [Bug #22508]'
    assert_equal(false, dns_use_ipv6(Resolv.new(use_ipv6: false)), bug22508)
    assert_equal(true, dns_use_ipv6(Resolv.new(use_ipv6: true)), bug22508)
  end

  def test_use_ipv6_in_config_hash
    assert_equal(false, dns_use_ipv6(Resolv.new({use_ipv6: false})))
    assert_equal(true, dns_use_ipv6(Resolv.new({use_ipv6: true})))
  end

  def test_use_ipv6_not_given
    assert_nil(dns_use_ipv6(Resolv.new))
  end

  def test_use_ipv6_with_resolvers
    assert_raise(ArgumentError) { Resolv.new([], use_ipv6: false) }
  end

  private

  def dns_use_ipv6(resolv)
    dns = resolv.instance_variable_get(:@resolvers).find {|r| r.is_a?(Resolv::DNS) }
    config = dns.instance_variable_get(:@config)
    config.lazy_initialize
    config.use_ipv6?
  end
end
