require "minitest/autorun"

class FlowsS1Test < Minitest::Test
  ROOT = File.expand_path("..", __dir__)

  def test_flows_s1_has_exactly_the_line
    path = File.join(ROOT, "flows-s1.txt")
    assert File.file?(path), "flows-s1.txt should exist"
    assert_equal ["standard flow works"], File.read(path).lines.map(&:chomp)
  end

  def test_readme_still_exists
    assert File.file?(File.join(ROOT, "README.md"))
  end
end
