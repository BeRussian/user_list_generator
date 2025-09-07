# Username Generator Script

Welcome to **my usernames generator script** 👋  

During my **"Magen Cyber" course at John Bryce Academy**, I encountered a recurring problem:  
In penetration tests, when brute forcing weak passwords, I often needed to quickly generate a realistic username list based on passive enumeration of an organization.  

I would collect workers’ names and then generate possible usernames.  
While tools like **CUPP** exist, they often produce **huge wordlists**.  
My purpose here is much simpler:  
👉 generate a **small, focused list** of usernames to target only weak accounts.  

---

## 🎯 Features

- Input: text file with **first name + last name** pairs.  
- Output: a list of possible usernames in the following formats:
  - `Firstname` + **first letter of last name**  
  - **first letter of firstname** + `Lastname`  
- Output is lowercase and cleaned.  
- Keeps the list short and efficient for password brute forcing.

---

## 🚀 Usage

```bash
./generate_usernames.sh names.txt > usernames.txt
