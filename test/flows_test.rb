require 'minitest/autorun'

class FlowsTest < Minitest::Test
  def test_hello_flows_file_exists
    assert File.exist?('hello-flows.txt'), 'hello-flows.txt file should exist'
  end

  def test_hello_flows_contains_correct_content
    content = File.read('hello-flows.txt').strip
    assert_equal 'hello flows', content, 'hello-flows.txt should contain "hello flows"'
  end

  def test_security_ok_file_exists
    assert File.exist?('SECURITY_OK.md'), 'SECURITY_OK.md file should exist'
  end

  def test_security_ok_contains_approval
    content = File.read('SECURITY_OK.md').strip
    assert_includes content, 'Flows staging test: approved by the tester.', 
                     'SECURITY_OK.md should contain the approval line'
  end

  def test_readme_exists
    assert File.exist?('README.md'), 'README.md file should exist'
  end
end
