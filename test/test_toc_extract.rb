require "minitest/autorun"
require "toc_extract"

class TocExtractTest < Minitest::Test
  def test_toc_lines
    pdf_file = "zk-proofs-spec.pdf"
    lines = TocExtract.toc_lines(pdf_file, "ignored", 1, 2)
    assert_equal 45, lines.length
  end

  def test_sections_from_toc_lines
    pdf_file = "zk-proofs-spec.pdf"
    lines = TocExtract.toc_lines(pdf_file, "ignored", 1, 2)
    sections = TocExtract.sections_from_toc_lines(lines, "ignored")
    assert_equal 45, sections.length
    assert_equal "6", sections[5].id
    assert_equal 5, sections[5].page_number
    assert_equal "FlagDefinitions", sections[5].title
  end

  def test_fill_bounding_boxes
    pdf_file = "zk-proofs-spec.pdf"
    lines = TocExtract.toc_lines(pdf_file, "ignored", 1, 2)
    sections = TocExtract.sections_from_toc_lines(lines, "ignored")
    TocExtract.fill_bounding_boxes(pdf_file, sections, 2)
    assert_equal 96.2092125, sections[0].bounding_box["x"]
    assert_equal 710.037, sections[0].bounding_box["y"]
  end
end
