import random
import string
import subprocess
import os


class Puppet:
    """
    A class for network configuration management.
    """
    
    def __init__(self, hostname="localhost"):
        """
        Initialize the Puppet class with a hostname.
        
        :param hostname: The hostname for the network configuration
        """
        self.hostname = hostname
        self.interfaces = {}
        self.dns_servers = []
        self.routes = []
    
    def add_interface(self, interface_name, ip_address, netmask="255.255.255.0", gateway=None):
        """
        Add network interface configuration.
        
        :param interface_name: Name of the network interface (e.g., eth0)
        :param ip_address: IP address for the interface
        :param netmask: Subnet mask for the interface
        :param gateway: Default gateway (optional)
        """
        self.interfaces[interface_name] = {
            "ip_address": ip_address,
            "netmask": netmask,
            "gateway": gateway
        }
        print(f"Added interface {interface_name} with IP {ip_address}")
    
    def set_dns_servers(self, dns_servers):
        """
        Set DNS servers for the network configuration.
        
        :param dns_servers: List of DNS server IP addresses
        """
        self.dns_servers = dns_servers
        print(f"Set DNS servers to: {', '.join(dns_servers)}")
    
    def add_route(self, destination, gateway, interface):
        """
        Add a static route to the network configuration.
        
        :param destination: Destination network
        :param gateway: Gateway IP address
        :param interface: Interface to use for the route
        """
        route = {
            "destination": destination,
            "gateway": gateway,
            "interface": interface
        }
        self.routes.append(route)
        print(f"Added route to {destination} via {gateway} on {interface}")
    
    def apply_configuration(self):
        """
        Apply the network configuration to the system.
        This is a simplified implementation - in a real scenario, 
        you would need to handle different OSes and have appropriate permissions.
        """
        print("Applying network configuration...")
        
        # Set hostname
        try:
            subprocess.run(['hostname', self.hostname], check=True)
            print(f"Hostname set to {self.hostname}")
        except subprocess.CalledProcessError:
            print(f"Failed to set hostname to {self.hostname}")
        
        # Configure interfaces
        for interface, config in self.interfaces.items():
            try:
                # Configure IP address (Linux command)
                subprocess.run([
                    'ip', 'addr', 'add', 
                    f"{config['ip_address']}/{self._netmask_to_cidr(config['netmask'])}", 
                    'dev', interface
                ], check=True)
                
                # Bring interface up
                subprocess.run(['ip', 'link', 'set', interface, 'up'], check=True)
                
                # Set default gateway if provided
                if config.get('gateway'):
                    subprocess.run([
                        'ip', 'route', 'add', 'default', 'via', config['gateway'], 'dev', interface
                    ], check=True)
                
                print(f"Configured interface {interface}")
            except subprocess.CalledProcessError:
                print(f"Failed to configure interface {interface}")
        
        # Configure DNS (simplified - would need to write to /etc/resolv.conf in real implementation)
        if self.dns_servers:
            print("DNS configuration would be applied here (requires root privileges)")
        
        # Add static routes
        for route in self.routes:
            try:
                subprocess.run([
                    'ip', 'route', 'add', 
                    route['destination'], 'via', route['gateway'], 
                    'dev', route['interface']
                ], check=True)
                print(f"Added static route to {route['destination']}")
            except subprocess.CalledProcessError:
                print(f"Failed to add static route to {route['destination']}")
    
    def _netmask_to_cidr(self, netmask):
        """
        Convert a dotted decimal netmask to CIDR notation.
        
        :param netmask: Netmask in dotted decimal notation (e.g., "255.255.255.0")
        :return: CIDR notation (e.g., 24)
        """
        return sum([bin(int(x)).count('1') for x in netmask.split('.')])
    
    def display_config(self):
        """
        Display the current network configuration.
        """
        print(f"\nNetwork Configuration for {self.hostname}:")
        print("="*40)
        
        print("Interfaces:")
        for interface, config in self.interfaces.items():
            print(f"  {interface}:")
            print(f"    IP Address: {config['ip_address']}")
            print(f"    Netmask: {config['netmask']}")
            if config.get('gateway'):
                print(f"    Gateway: {config['gateway']}")
        
        if self.dns_servers:
            print(f"DNS Servers: {', '.join(self.dns_servers)}")
        
        if self.routes:
            print("Static Routes:")
            for route in self.routes:
                print(f"  {route['destination']} via {route['gateway']} on {route['interface']}")


# Example usage:
if __name__ == "__main__":
    # Create a Puppet instance
    puppet = Puppet(hostname="myserver.local")
    
    # Add network interfaces
    puppet.add_interface("eth0", "192.168.1.100", "255.255.255.0", "192.168.1.1")
    puppet.add_interface("eth1", "10.0.0.50", "255.255.0.0")
    
    # Set DNS servers
    puppet.set_dns_servers(["8.8.8.8", "8.8.4.4"])
    
    # Add static routes
    puppet.add_route("172.16.0.0/16", "192.168.1.1", "eth0")
    
    # Display the configuration
    puppet.display_config()
    
    # Apply the configuration (this would require root privileges)
    # puppet.apply_configuration()