# 🔒 Security Policy

## 🛡️ Reporting Security Vulnerabilities

We take security seriously. If you discover a security vulnerability, please follow these steps:

1. **DO NOT** create a public GitHub issue
2. Email us at **security@claude-multimodel.dev**
3. Include:
   - Description of the vulnerability
   - Steps to reproduce
   - Potential impact
   - Suggested fix (if any)

We will respond within 48 hours and work with you to address the issue.

## ✅ Security Best Practices

### **API Key Management**
- **NEVER** commit API keys to the repository
- Use the template files that contain `YOUR_API_KEY_HERE` placeholders
- Store API keys only in local `settings.json` files
- Add personal settings files to `.gitignore`

### **Settings Files**
```json
{
  "ANTHROPIC_AUTH_TOKEN": "vck_YOUR_VERCEL_API_KEY_HERE",  // ✅ Safe template
  "ANTHROPIC_AUTH_TOKEN": "vck_actual_key_abc123",          // ❌ Never commit!
}
```

### **Secure Installation**
1. Always verify the source before running installation scripts
2. Check the repository URL is correct: `nazmussaqibpiash/claude-multimodel-setup`
3. Review scripts before execution
4. Use official releases when possible

### **Data Privacy**
- This tool runs entirely locally
- No data is sent to third parties
- API calls go directly to your chosen provider
- No analytics or tracking included

## 🔍 Security Features

### **Built-in Protections**
- ✅ No hardcoded API keys
- ✅ Sanitized template files
- ✅ `.gitignore` configured for secrets
- ✅ Automated security scanning in CI/CD
- ✅ Regular dependency updates

### **User Responsibilities**
- 🔐 Keep your API keys secure
- 🔄 Update to latest versions
- 👀 Review changes before updating
- 🛡️ Use strong, unique API keys
- 📊 Monitor your API usage

## 🚨 Known Security Considerations

### **Model Provider Security**
- API calls are made to third-party providers
- Ensure you trust the model providers you use
- Review provider security policies
- Use appropriate models for sensitive data

### **Hook Scripts**
- Settings can execute shell commands via hooks
- Review any hook configurations carefully
- Don't run untrusted hook scripts

## 📋 Security Checklist

Before using in production:
- [ ] API keys are stored securely
- [ ] Settings files are not committed
- [ ] Latest version is installed
- [ ] Hooks are from trusted sources
- [ ] File permissions are appropriate

## 🔄 Updates

We regularly update dependencies and address security issues:
- Security patches: Released ASAP
- Dependency updates: Monthly
- Security audits: Quarterly

## 📞 Contact

- Security issues: **security@claude-multimodel.dev**
- General support: **support@claude-multimodel.dev**
- GitHub issues: For non-security bugs

---

**Thank you for helping keep Claude Multi-Model Setup secure!** 🙏