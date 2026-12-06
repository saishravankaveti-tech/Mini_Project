package bean;

public class FileInfo {
	
	private String filename,filecontent,type,path,encryptedcontent,key,onme;
	private double size;
	public String getFilename() {
		return filename;
	}
	public void setFilename(String filename) {
		this.filename = filename;
	}
	public String getFilecontent() {
		return filecontent;
	}
	public void setFilecontent(String filecontent) {
		this.filecontent = filecontent;
	}
	public String getType() {
		return type;
	}
	public void setType(String type) {
		this.type = type;
	}
	public double getSize() {
		return size;
	}
	public void setSize(double size) {
		this.size = size;
	}
	public String getPath() {
		return path;
	}
	public void setPath(String path) {
		path = path;
	}
	public String getEncryptedcontent() {
		return encryptedcontent;
	}
	public void setEncryptedcontent(String encryptedcontent) {
		this.encryptedcontent = encryptedcontent;
	}
	public String getKey() {
		return key;
	}
	public void setKey(String key) {
		this.key = key;
	}
	public String getOnme() {
		return onme;
	}
	public void setOnme(String onme) {
		this.onme = onme;
	}
	

}
