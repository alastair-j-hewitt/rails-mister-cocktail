# The pinned course spec submodule uses the singular RSpec Rails fixture setting.
RSpec.configure do |config|
  unless config.respond_to?(:fixture_path=)
    def config.fixture_path=(path)
      self.fixture_paths = [path]
    end
  end
end
