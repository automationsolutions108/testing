# JSP Web Shell Deployment Guide

## Quick Start

### Prerequisites
- Java 8 or higher
- Servlet container (Apache Tomcat recommended)
- Web server with JSP support

### Installation Steps

1. **Install Tomcat** (if not already installed)
   ```bash
   # Download and extract Apache Tomcat
   wget https://archive.apache.org/dist/tomcat/tomcat-9/v9.0.65/bin/apache-tomcat-9.0.65.tar.gz
   tar -xzf apache-tomcat-9.0.65.tar.gz
   ```

2. **Deploy the Web Shell**
   ```bash
   # Copy webshell.jsp to Tomcat webapps directory
   cp webshell.jsp /path/to/tomcat/webapps/ROOT/
   ```

3. **Start Tomcat**
   ```bash
   # Start Tomcat server
   /path/to/tomcat/bin/startup.sh
   ```

4. **Access the Web Shell**
   - Open browser: `http://localhost:8080/webshell.jsp`
   - Login with password: `admin123`

### Security Configuration

#### Change Default Password
Edit `webshell.jsp` and modify:
```jsp
final String PASSWORD = "your-secure-password";
```

#### Additional Security Measures
1. **HTTPS Configuration**: Configure SSL/TLS in production
2. **IP Restrictions**: Add IP filtering if needed
3. **Access Logging**: Monitor web server access logs
4. **Session Timeout**: Configure appropriate session timeouts

## Docker Deployment

### Dockerfile
```dockerfile
FROM tomcat:9-jdk11-openjdk-slim

COPY webshell.jsp /usr/local/tomcat/webapps/ROOT/

EXPOSE 8080

CMD ["catalina.sh", "run"]
```

### Build and Run
```bash
# Build Docker image
docker build -t jsp-webshell .

# Run container
docker run -p 8080:8080 jsp-webshell
```

## Configuration Options

### Environment Variables
You can modify these settings in the JSP file:

```jsp
final String PASSWORD = "admin123";           // Authentication password
final String SESSION_ATTR = "webshell_auth";    // Session attribute name
final int MAX_HISTORY = 100;                   // Command history size
```

### Customization
- **Theme**: Modify CSS styles in the `<style>` section
- **Features**: Add new file operations in the file handling section
- **Commands**: Extend command processing for specific requirements

## Testing

### Basic Functionality Test
1. Login with default password
2. Execute basic commands: `ls`, `pwd`, `whoami`
3. Navigate directories
4. Create and edit files
5. Test file upload/download

### Security Test
1. Verify password protection works
2. Test session management
3. Verify input validation
4. Check for XSS vulnerabilities

## Troubleshooting

### Common Issues

#### Permission Denied
```bash
# Fix file permissions
chmod 755 webshell.jsp
```

#### JSP Compilation Errors
- Check Java version compatibility
- Verify servlet container configuration
- Check JSP syntax errors

#### Command Execution Issues
- Verify system permissions
- Check command availability
- Review user privileges

#### File Access Problems
- Check file system permissions
- Verify directory access rights
- Review user permissions

### Debug Mode
Add this to the JSP file for debugging:
```jsp
<%@ page import="java.io.*, java.util.*" %>
<%
    // Debug output
    System.out.println("Debug: Current directory: " + currentDir);
    System.out.println("Debug: Command: " + command);
%>
```

## Production Deployment

### Security Checklist
- [ ] Change default password
- [ ] Configure HTTPS
- [ ] Set up IP restrictions
- [ ] Enable access logging
- [ ] Configure firewall rules
- [ ] Set up monitoring
- [ ] Regular security updates

### Performance Optimization
- Configure connection pooling
- Optimize file operations
- Set appropriate timeouts
- Monitor resource usage

### Backup Strategy
- Regular configuration backups
- Web server configuration backup
- SSL certificate backup

## Support

### Documentation
- See `README.md` for detailed feature documentation
- Review inline code comments for implementation details

### Common Questions
**Q: Can I use this on Windows?**  
A: Yes, the web shell supports Windows, Linux, and macOS.

**Q: How do I add custom commands?**  
A: Modify the command execution section in the JSP file.

**Q: Is this secure for production use?**  
A: With proper security configuration (HTTPS, strong passwords, IP restrictions), it can be used securely in production environments.

---

⚠️ **Disclaimer**: This tool is for legitimate system administration and authorized security testing only. Users are responsible for ensuring compliance with applicable laws and regulations.
