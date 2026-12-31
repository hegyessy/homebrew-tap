class Zev < Formula
  desc "Plain Erlang web applications"
  homepage "https://github.com/hegyessy/zev"
  url "https://github.com/hegyessy/zev.git",
      using:    :git,
      tag:      "v0.11.1",
      revision: "d954c439aba4f0f64cc156d5d43edf2cf8264b90"
  version "0.11.1"
  license "BSD-3-Clause"

  depends_on "erlang@28"
  depends_on "rebar3"

  def install
    system "sh", "scripts/package_cli.sh", libexec
    (bin/"zev").write_env_script libexec/"bin/zev",
      PATH: "#{formula_opt_bin("erlang@28")}:#{formula_opt_bin("rebar3")}:$PATH"
  end

  test do
    assert_match "zev #{version}", shell_output("#{bin}/zev --version")
    system bin/"zev", "new", "brew_sample"
    assert_path_exists testpath/"brew_sample/src/brew_sample.erl"
    assert_path_exists testpath/"brew_sample/priv/views/home.mustache"
    assert_path_exists testpath/"brew_sample/bin/zev"
    assert_match "{zev, \"~> #{version}\"}", (testpath/"brew_sample/rebar.config").read
    assert_match '{vm_args, "config/vm.args"}', (testpath/"brew_sample/rebar.config").read
    assert_match "-sname brew_sample@localhost", (testpath/"brew_sample/config/vm.args").read
    assert_match "-kernel inet_dist_use_interface {127,0,0,1}",
      (testpath/"brew_sample/config/vm.args").read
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
