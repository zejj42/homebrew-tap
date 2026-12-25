class LeetRunner < Formula
  desc "Local judge for LeetCode problems, driven from the command-line"
  homepage "https://github.com/zejj42/leet-runner"
  url "https://github.com/zejj42/leet-runner/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "2b6c0303f4f78af77b2bc517897ce2b66afacae8e0fa99eb34b7599f42152e5b"
  license "MIT"

  depends_on "python@3.14"

  def install
    libexec.install "leet", "leetkit", "problems", "problems.json", "pyproject.toml", "vscode"
    (bin/"leet").write_env_script opt_libexec/"leet",
                                  LEET_ROOT:   opt_libexec,
                                  LEET_PYTHON: formula_opt_bin("python@3.14")/"python3.14"
  end

  test do
    ENV["LEET_HOME"] = testpath
    assert_match version.to_s, shell_output("#{bin}/leet --version")
    (testpath/"001_two_sum/solution.py").write <<~PYTHON
      class Solution:
          def twoSum(self, nums, target):
              seen = {}
              for i, n in enumerate(nums):
                  if target - n in seen:
                      return [seen[target - n], i]
                  seen[n] = i
    PYTHON
    assert_match "Accepted", shell_output("#{bin}/leet check two-sum")
  end
end
