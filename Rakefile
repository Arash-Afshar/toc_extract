require "rake/testtask"

Rake::TestTask.new do |t|
  t.libs << "test"
end

desc "Run tests"
task default: :test

desc "Run the extract_toc binary with arguments"
task :run, [ :args ] do |t, args|
  args_str = args[:args] || ENV['ARGS'] || ''
  system("ruby bin/extract_toc #{args_str}")
end
