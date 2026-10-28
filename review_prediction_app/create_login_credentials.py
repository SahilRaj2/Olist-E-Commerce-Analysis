"""Run this locally to generate credentials for .streamlit/secrets.toml."""
import getpass
import hashlib
import secrets

username = input("Choose your login User ID: ").strip()
while not username:
    username = input("User ID cannot be empty. Enter User ID: ").strip()

password = getpass.getpass("Choose a strong password: ")
while len(password) < 12:
    print("Use at least 12 characters for a stronger password.")
    password = getpass.getpass("Choose password again: ")
confirm = getpass.getpass("Confirm password: ")
while password != confirm:
    print("Passwords did not match.")
    password = getpass.getpass("Choose password: ")
    confirm = getpass.getpass("Confirm password: ")

salt = secrets.token_bytes(16)
digest = hashlib.pbkdf2_hmac("sha256", password.encode("utf-8"), salt, 600_000)
print("\nAdd the following to .streamlit/secrets.toml (keep that file private):\n")
print("[auth]")
print(f'username = "{username}"')
print(f'password_salt = "{salt.hex()}"')
print(f'password_hash = "{digest.hex()}"')
