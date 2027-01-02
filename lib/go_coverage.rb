# frozen_string_literal: true

# Raw Go coverage profiles shared by workspace and service commands.
module GoCoverage
  REPORTS = 'test/reports'
  PROFILE = %r{\A[^/\\\r\n]+\.cov\z}

  def self.raw_profiles(directory, hidden: false)
    Dir.glob('*.cov', hidden ? File::FNM_DOTMATCH : 0, base: directory).filter_map do |name|
      path = File.join(directory, name)
      path if name != 'final.cov' && PROFILE.match?(name) &&
              !File.symlink?(path) && File.file?(path) && File.size?(path)
    end
  end
end
