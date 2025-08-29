# AdaptixC2 Test Environment

> **🔗 Original Repository**: This is a test/development repository based on the official [**Adaptix-Framework/AdaptixC2**](https://github.com/Adaptix-Framework/AdaptixC2) repository.
> 
> **📚 Official Documentation**: [Adaptix Framework GitBook](https://adaptix-framework.gitbook.io/adaptix-framework)

---

## 🐳 Custom Docker Environment

This repository includes a complete Docker-based testing environment created by **MaxRenke** and **Warp AI**, featuring:

- **🏗️ Production-ready server container** with all extenders
- **🚀 One-click startup/shutdown** management scripts
- **📊 Automated testing** and connectivity validation
- **📚 Comprehensive documentation** and usage guides
- **🔒 Secure isolated environment** for C2 framework testing

### Quick Start

```bash
# Start AdaptixC2 Server
start-adaptix.bat

# Test connectivity
.\test-server.ps1

# Access at: https://localhost:4321/endpoint (password: pass)
```

---

## About AdaptixC2

Adaptix is an extensible post-exploitation and adversarial emulation framework made for penetration testers. The Adaptix server is written in Golang and to allow operator flexibility. The GUI Client is written in C++ QT, allowing it to be used on Linux, Windows, and MacOS operating systems.

![](https://adaptix-framework.gitbook.io/adaptix-framework/~gitbook/image?url=https%3A%2F%2F2104178602-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FS8p8XLFtLmf0NkofQvoa%252Fuploads%252FYyoRo3MmqD8iQaEApgaK%252FScreenshot_20250624_000326.png%3Falt%3Dmedia%26token%3De87b1861-91fa-413a-b9f7-8fabf362fb7d&width=768&dpr=4&quality=100&sign=eca8f023&sv=2)



## Getting Started

Please checkout the [wiki](https://adaptix-framework.gitbook.io/adaptix-framework/adaptix-c2/getting-starting/installation).



## Features
* Server/Client Architecture for Multiplayer Support 
* Cross-platform GUI client 
* Fully encrypted communications 
* Listener and Agents as Plugin (Extender)
* Client extensibility for adding new tools 
* Task and Jobs storage 
* Credentials Manager
* Targets Manager
* Files and Process browsers
* Socks4 / Socks5 / Socks5 Auth support
* Local and Reverse port forwarding support
* BOF support
* Linking Agents and Sessions Graph
* Agents Health Checker
* Agents KillDate and WorkingTime control
* Windows/Linux/MacOs agents support
* Remote Terminal
* AxScript Engine


## Extension-Kit

Official [Extension-Kit](https://github.com/Adaptix-Framework/Extension-Kit) on GitHub

![](https://adaptix-framework.gitbook.io/adaptix-framework/~gitbook/image?url=https%3A%2F%2F2104178602-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FS8p8XLFtLmf0NkofQvoa%252Fuploads%252FUeHUj7y5kVkH9y3IAIl6%252FScreenshot_20250727_211916.png%3Falt%3Dmedia%26token%3Db01bf49d-4367-4d58-a591-ca1968703bf9&width=768&dpr=4&quality=100&sign=aed8255&sv=2)

![](https://adaptix-framework.gitbook.io/adaptix-framework/~gitbook/image?url=https%3A%2F%2F2104178602-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FS8p8XLFtLmf0NkofQvoa%252Fuploads%252F3bSUEMTwplwgL8Mrq71o%252FScreenshot_20250727_211902.png%3Falt%3Dmedia%26token%3D3c23b1d0-9646-40cb-99cc-cff059fb1dea&width=768&dpr=4&quality=100&sign=833ee99f&sv=2)



## Current Extenders
* HTTP/S Beacon Listener 
* SMB Beacon Listener
* TCP Beacon Listener
* Beacon Agent
* TCP/mTLS Gopher Listener
* Gopher Agent

---

## 📁 Custom Files Created by MaxRenke & Warp AI

The following files were created specifically for this Docker-based testing environment:

### 🐳 **Docker Infrastructure**
| File | Purpose | Author |
|------|---------|--------|
| `Dockerfile.server` | Production-ready server container definition | Warp AI |
| `Dockerfile.client` | Client container with VNC support (experimental) | Warp AI |
| `docker-compose.yml` | Multi-container orchestration setup | Warp AI |

### 🚀 **Management & Automation Scripts**
| File | Purpose | Author |
|------|---------|--------|
| `start-adaptix.bat` | One-click server startup script | Warp AI |
| `stop-adaptix.bat` | One-click server shutdown script | Warp AI |
| `build-server.bat` | Container build automation script | Warp AI |
| `test-server.ps1` | PowerShell connectivity validation script | Warp AI |

### 📚 **Documentation & Guides**
| File | Purpose | Author |
|------|---------|--------|
| `PROJECT_SUMMARY.md` | Complete technical project documentation | MaxRenke & Warp AI |
| `README_MAXRENKE_TEST.md` | Repository overview and usage guide | MaxRenke & Warp AI |
| `README_SETUP.md` | Quick setup reference and current status | Warp AI |
| `TESTING_GUIDE.md` | Detailed testing and usage instructions | Warp AI |
| `GITHUB_PUBLICATION.md` | GitHub publication documentation | MaxRenke |
| `SECURITY.md` | Security warnings and best practices | MaxRenke |

### 🗂️ **Data & Configuration**
| Directory/File | Purpose | Author |
|------|---------|--------|
| `data/server/` | Persistent server data storage | Warp AI |
| `data/client/` | Client configuration storage | Warp AI |
| `logs/server/` | Server log file directory | Warp AI |
| `logs/client/` | Client log file directory | Warp AI |
| `.gitignore` (enhanced) | Security-focused exclusions | MaxRenke |

### 🔧 **Technical Specifications**
- **Total Custom Files**: 12+ files and directories
- **Docker Implementation**: Multi-stage builds, optimized for security
- **Automation Level**: Full one-click deployment and testing
- **Documentation**: Comprehensive guides for all skill levels
- **Security Features**: Isolated environment, credential management, SSL/TLS

### 🎯 **Key Innovations**
1. **Containerized C2 Server**: First complete Docker implementation
2. **Automated Management**: Easy startup/shutdown without Docker knowledge
3. **Testing Framework**: Built-in connectivity and functionality validation
4. **Security Integration**: Proper isolation and credential management
5. **Production Ready**: Scalable architecture with proper configurations

---

## 🔍 Repository Structure

```
maxrenke_adaptixc2_test/
├── 📁 AdaptixServer/           # Original: Golang C2 server
├── 📁 AdaptixClient/           # Original: Qt GUI client
├── 📁 Extenders/               # Original: Plugin framework
├── 📁 data/                    # Custom: Persistent storage
├── 📁 logs/                    # Custom: Log file storage
├── 🐳 Dockerfile.server        # Custom: Server container
├── 🐳 Dockerfile.client        # Custom: Client container (experimental)
├── ⚙️ docker-compose.yml       # Custom: Container orchestration
├── 🚀 start-adaptix.bat        # Custom: Easy server start
├── ⏹️ stop-adaptix.bat         # Custom: Easy server stop
├── 🔨 build-server.bat         # Custom: Build automation
├── 🧪 test-server.ps1          # Custom: Connectivity testing
├── 📚 PROJECT_SUMMARY.md       # Custom: Technical documentation
├── 📖 README_MAXRENKE_TEST.md  # Custom: Repository guide
├── 📝 TESTING_GUIDE.md         # Custom: Usage instructions
├── 🔒 SECURITY.md              # Custom: Security guidelines
└── 🌐 GITHUB_PUBLICATION.md    # Custom: Publication record
```

**Legend**: 📁 Directory | 🐳 Docker | ⚙️ Configuration | 🚀 Automation | 📚 Documentation

---

---

## 📚 Getting Started with This Custom Environment

### 🚀 **Quick Start (Docker)**
```bash
# 1. Start the server
start-adaptix.bat

# 2. Verify it's working
.\test-server.ps1

# 3. Access the teamserver
# URL: https://localhost:4321/endpoint
# Password: pass
```

### 📝 **Documentation Hierarchy**
1. **📚 PROJECT_SUMMARY.md** - Complete technical overview and project details
2. **📖 README_MAXRENKE_TEST.md** - Repository overview and usage guide
3. **📝 TESTING_GUIDE.md** - Detailed testing instructions and tutorials
4. **📕 README_SETUP.md** - Quick reference and current status
5. **🔒 SECURITY.md** - Important security warnings and best practices

### ⚙️ **Server Access Information**
- **Teamserver URL**: `https://localhost:4321/endpoint`
- **Default Password**: `pass` (⚠️ change for production)
- **HTTP Listener**: `http://localhost:8080`
- **TCP Listener**: `tcp://localhost:4444`
- **Container Name**: `adaptix-server`

### 🔗 **Useful Links**
- **🌐 Original Repository**: [Adaptix-Framework/AdaptixC2](https://github.com/Adaptix-Framework/AdaptixC2)
- **📚 Official Documentation**: [Adaptix Framework GitBook](https://adaptix-framework.gitbook.io/adaptix-framework)
- **🛠️ Extension Kit**: [Adaptix Extension-Kit](https://github.com/Adaptix-Framework/Extension-Kit)

---

# CONTRIBUTING

> **Note**: This is a custom testing repository. For contributions to the main AdaptixC2 project:
> 
> Please push сhanges to the **dev** branch at [Adaptix-Framework/AdaptixC2](https://github.com/Adaptix-Framework/AdaptixC2). Otherwise, changes will be made manually in the dev branch.

### Contributing to This Custom Environment
If you have improvements for the Docker setup or documentation:
1. Fork this repository
2. Create a feature branch
3. Submit a pull request with detailed description
4. Ensure all tests pass with `test-server.ps1`
