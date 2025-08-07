# 🕹️ Segaboy's TermAdventure Docker Image

This Docker image will allow you to deploy (and play) [TermAdventure](https://github.com/NaiveNeuron/TermAdventure). With it, you can navigate dungeons with Linux commands and get l337.

TermAdventure is a text-based RPG that plays directly in the terminal—no graphics, no fluff, just pure retro gaming fun.

---

## 🚧 About This Project

This project is my **first attempt at building a multi-stage Docker container**.

It was created to:
- Learn how to build Go applications inside a container
- Practice best practices for clean, production-ready images

### 🧱 What this multi-stage build accomplishes:

✅ **Keeps the final image small** by separating build tools from the actual runtime. Basically, there's no need to install a whole build environment inside of a general purpose distro.  
✅ **Builds the Go binary in one stage**, then **copies it into a minimal runtime**  
✅ **Avoids shipping unnecessary files**, source code, and compilers  

---

## ▶️ How to play

Assuming you have Docker:

```sh
docker run -it yourdockerhubusername/termadventure:latest
