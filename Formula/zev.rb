class Zev < Formula
  desc "Plain Erlang web applications"
  homepage "https://github.com/hegyessy/zev"
  url "ssh://git@github.com/hegyessy/zev.git",
      using: :git,
      tag: "v0.1.0-alpha.2",
      revision: "363fa20fcc3350548f437704d4c04d102b1fc9ee"
  version "0.1.0-alpha.2"

  depends_on "erlang"
  depends_on "rebar3"

  def install
    system "sh", "scripts/package_cli.sh", libexec
    (bin/"zev").write_env_script libexec/"bin/zev",
      PATH: "#{Formula["erlang"].opt_bin}:#{Formula["rebar3"].opt_bin}:$PATH"
  end

  test do
    assert_match "zev #{version}", shell_output("#{bin}/zev --version")
    system bin/"zev", "new", "brew_sample"
    assert_path_exists testpath/"brew_sample/src/brew_sample.erl"
    assert_path_exists testpath/"brew_sample/priv/views/home.mustache"
    assert_path_exists testpath/"brew_sample/bin/zev"
    assert_match "v#{version}", (testpath/"brew_sample/rebar.config").read
    refute_path_exists testpath/"brew_sample/vendor"

    # The global CLI must honor an app's own command, including its version.
    (testpath/"brew_sample/bin/zev").unlink
    (testpath/"brew_sample/bin/zev").write <<~EOS
      #!/usr/bin/env escript
      main(["--version"]) -> io:put_chars("project-version\\n").
    EOS
    cd "brew_sample/src" do
      assert_equal "project-version\n", shell_output("#{bin}/zev --version")
    end
  end
end
