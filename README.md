# 🕹️ Segaboy's TermAdventure Docker Image

This Docker image will allow you to deploy (and play) [TermAdventure](https://github.com/NaiveNeuron/TermAdventure). With it, you can navigate dungeons with Linux commands and get l337.

TermAdventure is a text-based RPG that plays directly in the terminal—no graphics, no fluff, just pure retro gaming fun.

---

## 🚧 About This Project

This project is my **first attempt at building a multi-stage Docker container**.

It was created to:
- Learn how to build Go applications inside a container
- Use best practices for clean, production-ready images

I failed a little on the second bullet, just for the sake of adding another stage to the build. In stage 1, the repo is pulled using an Alpine image, but this could have been accomplished in the golang stage. I haven't looked yet, but there is a chance that the 1st of the three stages makes the image smaller overall, but it doesn't matter. I accomplished the goal (I think)

### 🧱 What this multi-stage build accomplishes:

✅ **Keeps the final image small** by separating build tools from the actual runtime. Basically, there's no need to install a whole build environment inside of a general purpose distro.  
✅ **Builds the Go binary in one stage**, then **copies it into a the runtime**  
✅ **Avoids shipping unnecessary files**, source code, and compilers

[DockerHub Repo](https://hub.docker.com/r/segaboy/segaboy-termadventure)

---

## ▶️ How to play

Assuming you have Docker:

```sh
docker pull segaboy/termadventure:latest
docker run -it segaboy/termadventure:latest

You will be dropped into a prompt where you can execute the tasks from the game's sample file.