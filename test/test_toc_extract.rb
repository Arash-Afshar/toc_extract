require "minitest/autorun"
require "toc_extract"

class TocExtractTest < Minitest::Test
  def test_english_hello
    assert_equal "hello world",
      TocExtract.hi("english")
  end

  def test_any_hello
    assert_equal "hello world",
      TocExtract.hi("ruby")
  end

  def test_spanish_hello
    assert_equal "hola mundo",
      TocExtract.hi("spanish")
  end
end
