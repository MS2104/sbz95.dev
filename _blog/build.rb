# Builds the blog and copies it into the site root, ready to commit and push.
#
#   ruby _blog/build.rb
#
# Writes blog.html and blog/*.html in the site root. Do not edit those two
# by hand: edit the files in _blog and run this again.
require "jekyll"
require "fileutils"

src  = __dir__
root = File.expand_path("..", src)
out  = File.join(src, "_site")

config = Jekyll.configuration("source" => src, "destination" => out, "quiet" => true)
Jekyll::Site.new(config).process

FileUtils.cp(File.join(out, "blog.html"), File.join(root, "blog.html"))

built = Dir[File.join(out, "blog", "*.html")].map { |f| File.basename(f) }
FileUtils.mkdir_p(File.join(root, "blog"))
Dir[File.join(root, "blog", "*.html")].each do |f|
  next if built.include?(File.basename(f))
  FileUtils.rm(f)
  puts "removed blog/#{File.basename(f)} (its post is gone)"
end
built.each do |name|
  FileUtils.cp(File.join(out, "blog", name), File.join(root, "blog", name))
end

puts "Built blog.html and #{built.size} post(s) in blog/"
