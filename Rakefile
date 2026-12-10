require 'fileutils'

REPO_ROOT = __dir__
SCRIPTS_DIR = File.join(REPO_ROOT, 'helpers', 'scripts')
PACKAGE_MASK = File.join(REPO_ROOT, 'profiles', 'package.mask')

desc 'Ensure profiles/package.mask does not exist'
task :check_no_package_mask do
  if File.exist?(PACKAGE_MASK)
    abort 'Error: #{PACKAGE_MASK} exists! Run `rake d` (or `rake disable_package_mask`) before scanning.'
  end
end

desc 'Rename profiles/package.mask to profiles/package.mask.disabled'
task :disable_package_mask do
  if File.exist?(PACKAGE_MASK)
    FileUtils.mv(PACKAGE_MASK, '#{PACKAGE_MASK}.disabled', verbose: true)
  else
    puts 'Nothing to do: #{PACKAGE_MASK} does not exist.'
  end
end
task d: :disable_package_mask

desc 'Generate or update the manifest'
task :manifest do
  cd Rake.original_dir do
    sh 'pkgdev manifest --verbose'
  end
end
task m: :manifest

desc 'Update profile masks from ::gentoo'
task :update_profiles_mask do
  sh File.join(SCRIPTS_DIR, 'update-profiles-mask.bash')
end
task u: :update_profiles_mask

desc 'Run pkgcheck scan with masks in the current directory'
task scan: [:check_no_package_mask, :update_profiles_mask] do
  cd Rake.original_dir do
    sh File.join(SCRIPTS_DIR, 'run-pkgcheck-scan-with-masks.bash')
  end
end
task s: :scan

task default: :scan
