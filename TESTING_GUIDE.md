# AdaptixC2 Testing and Usage Guide

This guide explains how to test and use the AdaptixC2 framework with the Docker setup we've created.

## Setup Overview

We have successfully set up:
- ✅ **AdaptixC2 Server**: Running in a Docker container with all extenders
- ✅ **Easy Management**: Batch scripts for starting/stopping the server
- ✅ **Network Configuration**: Proper port mappings for C2 communication

## Quick Start

### 1. Build the Server (One-time setup)
```bash
# Double-click or run:
build-server.bat
```

### 2. Start the Server
```bash
# Double-click or run:
start-adaptix.bat
```

### 3. Stop the Server
```bash
# Double-click or run:
stop-adaptix.bat
```

## Server Access Information

Once the server is running, you can access it at:

- **Teamserver URL**: `https://localhost:4321/endpoint`
- **Default Password**: `pass`
- **HTTP Beacon Listener**: `http://localhost:8080`
- **TCP Beacon Listener**: `tcp://localhost:4444`

## Testing the C2 Server

### 1. Verify Server is Running
```powershell
# Check if the server is running
docker ps

# View server logs
docker logs adaptix-server -f
```

### 2. Test HTTP Endpoint
```powershell
# Test the teamserver endpoint
curl -k https://localhost:4321/endpoint
```

### 3. Test API Access (Advanced)
You can interact with the AdaptixC2 server API directly for testing:

```powershell
# Example API authentication (replace with actual API calls)
$headers = @{
    'Content-Type' = 'application/json'
}
$body = @{
    'password' = 'pass'
} | ConvertTo-Json

Invoke-RestMethod -Uri "https://localhost:4321/endpoint" -Method POST -Headers $headers -Body $body -SkipCertificateCheck
```

## Client Options

Since building the Qt client in Docker is complex, you have several options:

### Option 1: Build Client Locally (Recommended for Testing)
If you have Qt development tools installed:

1. Install Qt6 and CMake on Windows
2. Navigate to the AdaptixClient folder
3. Run:
   ```bash
   cmake .
   make
   ```

### Option 2: Use API Calls
Interact directly with the server API using PowerShell, Python, or other tools.

### Option 3: Pre-built Client
Download a pre-built client from the AdaptixC2 releases page if available.

## Testing C2 Functionality

### 1. Create Test Payloads
Once you have a client connected, you can:
- Generate beacon payloads for different platforms
- Test HTTP/HTTPS listeners
- Test TCP listeners
- Configure SMB listeners (advanced)

### 2. Test Agent Communication
- Deploy test agents to validate communication
- Monitor agent check-ins
- Test command execution capabilities

### 3. Test Extender Functionality
The server includes these extenders:
- HTTP/HTTPS Beacon Listener
- SMB Beacon Listener  
- TCP Beacon Listener
- Beacon Agent
- TCP/mTLS Gopher Listener
- Gopher Agent

## Security Considerations

⚠️ **Important Security Notes**:
- This setup uses default passwords (`pass`)
- SSL certificates are self-signed
- Only use this for testing/research purposes
- Never expose these ports to the internet
- Always use proper authentication in production

## Troubleshooting

### Server Won't Start
```bash
# Check Docker status
docker --version

# View detailed logs
docker logs adaptix-server

# Rebuild container if needed
docker build -f Dockerfile.server -t adaptix-server .
```

### Port Conflicts
If ports are already in use, modify the port mappings in `start-adaptix.bat`:
```batch
-p 4321:4321  # Change first number: -p 14321:4321
-p 8080:8080  # Change first number: -p 18080:8080
-p 4444:4444  # Change first number: -p 14444:4444
```

### Container Issues
```bash
# Remove old containers
docker rm -f adaptix-server

# Clean up Docker system
docker system prune -f
```

## Advanced Configuration

### Modify Server Settings
Edit `AdaptixServer/profile.json` before building to change:
- Server port and interface
- Default password
- Listener configurations
- Extender settings

### Custom SSL Certificates
Replace the auto-generated certificates in the Dockerfile with your own:
```dockerfile
COPY your-cert.crt server.rsa.crt
COPY your-key.key server.rsa.key
```

## Next Steps for Production

1. **Change Default Password**: Update the password in `profile.json`
2. **Use Real SSL Certificates**: Replace self-signed certificates
3. **Configure Proper Authentication**: Set up user management
4. **Network Security**: Use proper firewall rules and VPN access
5. **Logging**: Configure centralized logging and monitoring

## Support and Documentation

- **Official Documentation**: https://adaptix-framework.gitbook.io/adaptix-framework
- **Server Logs**: `docker logs adaptix-server -f`
- **GitHub Issues**: https://github.com/Adaptix-Framework/AdaptixC2/issues

## Files Created

- `start-adaptix.bat` - Start the server
- `stop-adaptix.bat` - Stop the server  
- `build-server.bat` - Build the server container
- `Dockerfile.server` - Server container configuration
- `docker-compose.yml` - Multi-container setup (optional)
- `TESTING_GUIDE.md` - This guide

Happy testing! 🚀
