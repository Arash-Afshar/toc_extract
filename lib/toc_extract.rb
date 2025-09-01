class TocExtract
  def self.hi(language = "english")
    translator = Translator.new(language)
    translator.hi
  end
end

require_relative 'toc_extract/extractor'
