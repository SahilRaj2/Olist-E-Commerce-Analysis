import hashlib
import hmac
import streamlit as st


def _password_digest(password: str, salt_hex: str) -> str:
    salt = bytes.fromhex(salt_hex)
    return hashlib.pbkdf2_hmac(
        "sha256", password.encode("utf-8"), salt, 600_000
    ).hex()


def require_login():
    """Show a login screen and stop the current page until authenticated."""
    if st.session_state.get("_olist_authenticated") is True:
        with st.sidebar:
            st.caption(f"Signed in as {st.session_state.get('_olist_username', '')}")
            if st.button("Log out", use_container_width=True):
                st.session_state.pop("_olist_authenticated", None)
                st.session_state.pop("_olist_username", None)
                st.rerun()
        return

    st.markdown(
        """
        <style>
        [data-testid="stAppViewContainer"] {
            background: radial-gradient(circle at top left, #1e293b 0%, #0b1120 55%, #080d18 100%);
        }
        [data-testid="stHeader"] { background: transparent; }
        .login-wrap { max-width: 460px; margin: 7vh auto 0 auto; }
        .login-brand { text-align:center; margin-bottom: 1.6rem; }
        .login-brand h1 { color:#f8fafc; font-size:2rem; margin-bottom:.25rem; }
        .login-brand p { color:#9caec3; margin-top:0; }
        div[data-testid="stForm"] {
            background: rgba(15, 23, 42, .86);
            border: 1px solid #334155;
            border-radius: 18px;
            padding: 1.6rem;
        }
        div.stButton > button[kind="primary"], button[kind="primaryFormSubmit"] {
            background: #2563eb; border: 1px solid #3b82f6; color: white;
        }
        </style>
        """,
        unsafe_allow_html=True,
    )
    st.markdown(
        '<div class="login-brand"><h1>🛍️ Olist Analytics</h1>'
        '<p>Sign in to access your analytics workspace</p></div>',
        unsafe_allow_html=True,
    )

    try:
        cfg = st.secrets["auth"]
        expected_username = str(cfg["username"])
        salt_hex = str(cfg["password_salt"])
        expected_hash = str(cfg["password_hash"])
    except Exception:
        st.error(
            "Login is not configured yet. Follow SETUP_LOGIN.md to create "
            "the local .streamlit/secrets.toml file."
        )
        st.stop()

    with st.form("olist_login_form", clear_on_submit=False):
        username = st.text_input("User ID", placeholder="Enter your user ID")
        password = st.text_input(
            "Password", type="password", placeholder="Enter your password"
        )
        submitted = st.form_submit_button("Sign in", use_container_width=True)

    if submitted:
        try:
            supplied_hash = _password_digest(password, salt_hex)
            valid = (
                hmac.compare_digest(username.strip(), expected_username)
                and hmac.compare_digest(supplied_hash, expected_hash)
            )
        except (ValueError, TypeError):
            valid = False

        if valid:
            st.session_state["_olist_authenticated"] = True
            st.session_state["_olist_username"] = expected_username
            st.rerun()
        else:
            st.error("Incorrect User ID or password.")

    st.stop()
