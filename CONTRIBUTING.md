# 🤝 Contributing to Claude Multi-Model Setup

Thank you for your interest in contributing! This project helps the Claude Code community save money and optimize their AI workflows.

## 🎯 **How to Contribute**

### **🐛 Report Bugs**
- Use the [Bug Report](https://github.com/nazmussaqibpiash/claude-multimodel-setup/issues/new?template=bug_report.md) template
- Include your OS, Claude Code version, and error logs
- Provide steps to reproduce the issue

### **✨ Suggest Features**
- Use the [Feature Request](https://github.com/nazmussaqibpiash/claude-multimodel-setup/issues/new?template=feature_request.md) template
- Explain the use case and expected behavior
- Consider cost/complexity trade-offs

### **📝 Improve Documentation**
- Fix typos, clarify instructions, add examples
- Update cost information if pricing changes
- Translate documentation to other languages

### **🔧 Add New Models**
- Add model support to `settings/` files
- Create launcher scripts for all platforms
- Update documentation and cost tables
- Test across Windows/macOS/Linux

## 🚀 **Development Setup**

### **Prerequisites**
- Git installed
- Claude Code CLI installed
- Access to test with different models

### **Local Development**
```bash
# 1. Fork the repository on GitHub

# 2. Clone your fork
git clone https://github.com/YOUR-USERNAME/claude-multimodel-setup.git
cd claude-multimodel-setup

# 3. Create a feature branch
git checkout -b feature/amazing-feature

# 4. Test your changes
./test-setup.sh  # Run test suite

# 5. Commit with conventional commits
git commit -m "feat: add support for new AI model"

# 6. Push to your fork
git push origin feature/amazing-feature

# 7. Create a Pull Request
```

### **Testing Checklist**
- [ ] Scripts work on Windows, macOS, and Linux
- [ ] Settings files are valid JSON
- [ ] Model switching works correctly
- [ ] No API keys exposed in commits
- [ ] Documentation is updated

## 📋 **Coding Standards**

### **File Naming**
- Scripts: `kebab-case` (e.g., `claude-budget.sh`)
- Settings: `kebab-case.json` (e.g., `settings-multimodel.json`)
- Docs: `UPPERCASE.md` for root, `kebab-case.md` for subdirs

### **Script Guidelines**
- **Windows**: Batch files (`.bat`) with clear error messages
- **Unix**: Shell scripts with proper shebang and error handling
- **Cross-platform**: Test on all supported platforms
- **Comments**: Explain complex logic and model selection

### **Documentation Style**
- **Headers**: Use emoji + descriptive text (e.g., `🚀 Quick Setup`)
- **Code blocks**: Include language hints for syntax highlighting
- **Examples**: Provide realistic, working examples
- **Links**: Use relative links for internal docs

### **Commit Messages**
We follow [Conventional Commits](https://www.conventionalcommits.org/):

```
feat: add support for Anthropic Claude 4.8
fix: resolve Windows path issues in setup script
docs: update cost optimization guide
chore: update dependencies to latest versions
```

## 🔍 **Pull Request Process**

1. **Fork & Branch**: Create a feature branch from `main`
2. **Develop**: Make your changes with tests
3. **Test**: Verify changes work across platforms
4. **Document**: Update relevant documentation
5. **Submit**: Create PR with clear description
6. **Review**: Address feedback promptly
7. **Merge**: Maintainers will merge when ready

### **PR Template Checklist**
- [ ] PR title follows conventional commits format
- [ ] Description explains what and why
- [ ] Tests added/updated for new functionality
- [ ] Documentation updated
- [ ] No breaking changes (or clearly marked)
- [ ] Cross-platform compatibility verified

## 🌟 **Recognition**

Contributors are recognized in:
- `CONTRIBUTORS.md` file
- GitHub releases changelog
- Special thanks in major version releases

## 📞 **Getting Help**

- **Questions**: Use [GitHub Discussions](https://github.com/nazmussaqibpiash/claude-multimodel-setup/discussions)
- **Issues**: Create an issue with detailed information
- **Discord**: Join our [Discord community](https://discord.gg/claude-code)
- **Email**: Contact maintainers at [contribute@claude-multimodel.dev](mailto:contribute@claude-multimodel.dev)

## 🏆 **Contributor Guidelines**

### **Priority Contributions**
- Model provider integrations
- Cost optimization improvements  
- Cross-platform bug fixes
- Documentation enhancements
- Performance optimizations

### **Good First Issues**
Look for issues labeled:
- `good first issue` - Perfect for newcomers
- `help wanted` - Community contributions welcome
- `documentation` - Docs improvements needed

### **Advanced Contributions**
- Smart switching algorithm improvements
- Auto-cost tracking features
- Claude Code integration enhancements
- Security and privacy improvements

## 🛡️ **Security**

- **Never commit API keys** or sensitive data
- **Review dependencies** for security vulnerabilities
- **Report security issues** privately via [security@claude-multimodel.dev](mailto:security@claude-multimodel.dev)

## 📄 **License**

By contributing, you agree that your contributions will be licensed under the MIT License.

---

**Thank you for making Claude Code more accessible and cost-effective for everyone!** 🙏

Made with ❤️ for the Claude Code community