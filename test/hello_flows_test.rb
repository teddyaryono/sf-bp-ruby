require 'minitest/autorun'

class HelloFlowsTest < Minitest::Test
  def test_hello_flows_file_exists
    assert File.exist?('hello-flows.txt'), "hello-flows.txt file should exist"
  end

  def test_hello_flows_file_contains_correct_content
    content = File.read('hello-flows.txt')
    assert_equal 'hello flows', content, "hello-flows.txt should contain 'hello flows'"
  end
end
