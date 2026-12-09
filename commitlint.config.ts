export default {
  extends: ['@commitlint/config-conventional'],
  // Dependabot keeps the capitalized "Bump" of its earlier commits here, which subject-case rejects
  ignores: [(message: string) => /^[a-z]+\(deps(-dev)?\): Bump /.test(message)],
  rules: {
    // GitHub squash merges list the PR's commits as long bullet lines
    'body-max-line-length': [0],
    'footer-max-line-length': [0],
  },
}
