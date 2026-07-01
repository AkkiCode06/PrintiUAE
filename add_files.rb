require 'xcodeproj'
project_path = 'PrintiUAE.xcodeproj'
project = Xcodeproj::Project.open(project_path)
target = project.targets.first

group = project.main_group.find_subpath('PrintiUAE', true)

# Remove all existing file references in the group
group.clear()

# Re-add all .swift files
Dir.glob("PrintiUAE/*.swift").each do |file|
  file_ref = group.new_reference(File.basename(file))
  target.add_file_references([file_ref])
end

# Re-add Assets
assets_ref = group.new_reference("Assets.xcassets")
target.add_resources([assets_ref])

project.save
