# MaxRenke AdaptixC2 Test Repository

**Created**: August 29, 2025  
**Purpose**: Local testing and development environment for AdaptixC2 framework  
**Original Source**: Adaptix-Framework/AdaptixC2 + Custom Docker Setup

---

## 📋 Repository Contents

This repository contains a complete copy of the AdaptixC2 framework with custom Docker setup and testing configurations created during the setup process.

### 🏗️ What's Included

#### **Original AdaptixC2 Framework**:
- ✅ **AdaptixServer**: Complete Golang C2 server with all extenders
- ✅ **AdaptixClient**: Qt-based GUI client for C2 operations
- ✅ **Extenders**: All official plugins (HTTP, SMB, TCP Beacon listeners & agents)
- ✅ **Original Documentation**: LICENSE, README.md, Makefile

#### **Custom Docker Setup** (Added):
- ✅ **Dockerfile.server**: Production-ready server container
- ✅ **Dockerfile.client**: Client container with VNC support (experimental)
- ✅ **docker-compose.yml**: Multi-container orchestration
- ✅ **Management Scripts**: Easy start/stop batch files
- ✅ **Testing Scripts**: PowerShell connectivity tests

#### **Documentation & Guides** (Added):
- ✅ **PROJECT_SUMMARY.md**: Complete project documentation
- ✅ **README_SETUP.md**: Quick setup guide and status
- ✅ **TESTING_GUIDE.md**: Detailed testing and usage instructions
- ✅ **README_MAXRENKE_TEST.md**: This repository overview

#### **Data & Logs**:
- ✅ **data/**: Persistent data storage for server/client
- ✅ **logs/**: Log file storage directories

---

## 🚀 Quick Start

### **Start the AdaptixC2 Server**:
```bash
# Easy startup
start-adaptix.bat

# Or manually
docker run -d --name adaptix-server -p 4321:4321 -p 8080:8080 -p 4444:4444 adaptix-server
```

### **Test Connectivity**:
```powershell
# Run the test script
.\test-server.ps1

# Or manual test
Test-NetConnection -ComputerName localhost -Port 4321
```

### **Access Information**:
- **Teamserver**: `https://localhost:4321/endpoint`
- **Password**: `pass`
- **HTTP Listener**: `http://localhost:8080`
- **TCP Listener**: `tcp://localhost:4444`

---

## 📁 File Structure

```
maxrenke_adaptixc2_test/
├── AdaptixServer/           # Golang C2 server source
├── AdaptixClient/           # Qt GUI client source  
├── Extenders/               # Plugin framework
│   ├── agent_beacon/        # Beacon agent implementation
│   ├── agent_gopher/        # Gopher agent implementation
│   ├── listener_beacon_http/ # HTTP listener
│   ├── listener_beacon_smb/ # SMB listener
│   ├── listener_beacon_tcp/ # TCP listener
│   └── listener_gopher_tcp/ # Gopher TCP listener
├── data/                    # Persistent data storage
│   ├── server/              # Server data & database
│   └── client/              # Client configuration
├── logs/                    # Log file storage
│   ├── server/              # Server logs
│   └── client/              # Client logs
├── Dockerfile.server        # Server container build
├── Dockerfile.client        # Client container build  
├── docker-compose.yml       # Multi-container setup
├── start-adaptix.bat        # Easy server start
├── stop-adaptix.bat         # Easy server stop
├── build-server.bat         # Build server container
├── test-server.ps1          # Connectivity testing
├── PROJECT_SUMMARY.md       # Complete documentation
├── TESTING_GUIDE.md         # Usage instructions
└── README_MAXRENKE_TEST.md  # This file
```

---

## 🔧 Development & Testing

### **Building Components**:
```bash
# Build server container
.\build-server.bat

# Build manually  
docker build -f Dockerfile.server -t adaptix-server .

# Build extenders (if needed)
make extenders
```

### **Testing Framework**:
```bash
# Test all functionality
.\test-server.ps1

# Check server status
docker logs adaptix-server -f

# Manual port testing
Test-NetConnection localhost -Port 4321
```

---

## 🎯 Use Cases

### **Security Research**:
- C2 framework analysis and testing
- Communication protocol research
- Agent behavior analysis
- Network detection testing

### **Development**:
- Custom extender development
- Client modification and testing
- Protocol enhancement
- New feature implementation

### **Training & Education**:
- C2 framework understanding
- Docker containerization learning
- Security tool development
- Red team simulation

---

## ⚠️ Important Notes

### **Security Considerations**:
- **Default Credentials**: Password is `pass` - change for production
- **Self-signed SSL**: Replace certificates for production use
- **Local Testing Only**: Don't expose to internet without proper security
- **Authorized Use Only**: Use only on systems you own or have permission to test

### **Legal & Ethical Use**:
- **Research Purposes**: Intended for legitimate security research
- **Authorized Testing**: Only use on authorized systems
- **Compliance**: Follow all applicable laws and regulations
- **Documentation**: Maintain proper testing documentation

---

## 📈 Current Status

✅ **Fully Functional Setup**:
- Server container built and tested
- All ports accessible (4321, 8080, 4444)
- Management scripts operational
- Testing framework validated
- Complete documentation provided

🔄 **Ready for**:
- Client connection and testing
- Agent deployment and testing
- Custom development work
- Security research activities

---

## 📞 Support & Resources

### **Documentation**:
1. **PROJECT_SUMMARY.md** - Complete technical overview
2. **TESTING_GUIDE.md** - Detailed usage instructions
3. **README_SETUP.md** - Quick reference and status

### **Troubleshooting**:
- Check Docker status: `docker ps`
- View server logs: `docker logs adaptix-server`
- Test connectivity: `.\test-server.ps1`
- Rebuild if needed: `.\build-server.bat`

### **Original Resources**:
- **Official Docs**: https://adaptix-framework.gitbook.io/adaptix-framework
- **GitHub**: https://github.com/Adaptix-Framework/AdaptixC2
- **Issues**: https://github.com/Adaptix-Framework/AdaptixC2/issues

---

## 🏆 Achievement Summary

This repository represents a successful implementation of:
- ✅ Complete AdaptixC2 framework containerization
- ✅ Custom Docker setup with management automation
- ✅ Comprehensive testing and documentation framework
- ✅ Production-ready C2 server environment
- ✅ Local development and testing environment

**Status**: Ready for immediate use and testing! 🚀

---

*MaxRenke AdaptixC2 Test Repository - Created August 29, 2025*
