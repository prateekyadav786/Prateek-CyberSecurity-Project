import re
print("==========================================")
print("   [PROJECT 2] PHISHING ANALYZER RUNNING  ")
print("==========================================")
sample_email = "Urgent: Action Required! Click here http://fake-secure-bank.com/login to verify your password immediately or your account will be suspended."
urls = re.findall(r'(https?://[^\s]+)', sample_email)
bad_words = ["urgent", "verify", "suspend", "password", "click here"]

if urls:
    print(f"[!] ALERT: Suspicious URL Detected: {urls}")
    print("    -> MITRE ATT&CK Technique: T1566.002 (Spearphishing Link)")
for word in bad_words:
    if word in sample_email.lower():
        print(f"[!] ALERT: Urgency Keyword Detected: '{word}'")
        print("    -> MITRE ATT&CK Technique: T1566 (Phishing)")
        break
