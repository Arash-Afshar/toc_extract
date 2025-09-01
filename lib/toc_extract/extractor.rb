class Section
  attr_accessor :id, :title, :page_number, :bounding_box
  def initialize(id, title, page_number)
    @id = id
    @title = title
    @page_number = page_number
  end
end

class TocExtract
  require "pdf/reader"
  require "pdf/reader/find_text"


  def self.toc_lines(pdf_file, template, toc_start_page, toc_end_page)
    # To detect the lines, we assume that all the elements on a line have the same y value.
    # If this assumption changes in the future, we can instead list all the deltas between
    # y values and compute breaking points where a noticeable jumpt in delta occures.

    # template is a placeholder for future extensions. At the moment, always assume that
    # each line starts with a section number, followed by section title and optionally
    # some dots and ends with a page number. Morever, we assume that pages use arabic
    # numbering as opposed to roman numerals.


    lines = []
    max_delta = 0
    line = ""
    last_y = 0
    PDF::Reader.open(pdf_file) do |reader|
      reader.pages.each_with_index do |page, page_num|
        next if page_num < toc_start_page
        break if page_num > toc_end_page
        page.extend(PDF::Reader::FindText)
        runs = page.runs(merge: false)
        runs.each do |run|
          y = run.y
          last_y = y if last_y == 0
          delta = (last_y - y).abs
          if delta > max_delta
            lines << line
            line = run.text
            last_y = y
          else
            line += run.text
          end
        end
      end
    end

    # Merge lines based on the template. Currently, hard-coded as <NUMBER><TEXT>[...]<NUMBER>
    # Also romeve the lines that contain page numbers. This should also be part of the template, assuming arabic numbering
    real_lines = []
    for line in lines
      if line[0].match?(/[\d]/)
        next if line.scan(/\D/).empty?
        real_lines << line
      else
        # we could be unlucky and get a line that happens to have number in the its text portion
        # and the line breaks at that exact moment. Ignoring for now.
        if real_lines.length == 0
          next # this is the toc header
        else
          real_lines[-1] += line
        end
      end
    end

    real_lines
  end

  def self.sections_from_toc_lines(lines, template)
    # Same as before, the template is important, but is hard-coded as <NUMBER><TEXT>[...]<NUMBER>
    sections = []
    for line in lines
      section_id = ""
      page = ""

      title_start = 0
      title_end = line.length

      # Section id
      line.each_char do |c|
        if c.match?(/[\d\.]/)
          section_id += c
          title_start += 1
        else
          break
        end
      end

      # Page number
      line.reverse.each_char do |c|
        if c.match?(/[\d]/)
          page += c
          title_end -= 1
        else
          break
        end
      end
      page = page.reverse.to_i

      # title
      title = line[title_start..title_end-1].sub(/\.+$/, '')
      sections << Section.new(section_id, title, page)
    end

  sections
  end

  def self.fill_bounding_boxes(pdf_file, sections, toc_end_page)
    i = 0
    bboxes = {}
    content_parts = []
    PDF::Reader.open(pdf_file) do |reader|
      reader.pages.each_with_index do |page, page_num|
        next if page_num <= toc_end_page
        page.extend(PDF::Reader::FindText)
        runs = page.runs(merge: false)
        runs.each do |run|
          content_parts << run.text
          bboxes[i] = {
            "x" => run.x,
            "y" => run.y,
            "width" => run.width,
            "endx" => run.endx,
            "endy" => run.endy,
            "page" => page_num
          }
          i += run.text.length
        end
      end
    end
    content = content_parts.join

    # For each section, search in the content and find its position,
    # look it up in the bounding box and store it
    for section in sections
      pos = content.index(section.title)
      # puts "not found #{pos} for #{section.title}" if bboxes.key?(pos)
      section.bounding_box = bboxes[pos]
    end
  end
end
