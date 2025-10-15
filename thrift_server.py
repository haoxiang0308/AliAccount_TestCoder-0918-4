#!/usr/bin/env python
# -*- coding: utf-8 -*-

import sys
import random
import string
from thrift.transport import TSocket
from thrift.transport import TTransport
from thrift.protocol import TBinaryProtocol
from thrift.server import TServer

# Import our service modules
import sys
import os
sys.path.append(os.path.join(os.path.dirname(__file__), 'gen-py'))

from order_service import OrderService
from order_service.ttypes import *
from order_handler import OrderHandler

def generate_random_filename():
    """Generate a random filename for the service file"""
    letters = string.ascii_lowercase
    filename = ''.join(random.choice(letters) for i in range(10)) + '.thrift'
    return filename

def start_server():
    """Start the Thrift server"""
    # Create handler and processor
    handler = OrderHandler()
    processor = OrderService.Processor(handler)
    
    # Set up the server socket
    transport = TSocket.TServerSocket(host='127.0.0.1', port=9090)
    tfactory = TTransport.TBufferedTransportFactory()
    pfactory = TBinaryProtocol.TBinaryProtocolFactory()
    
    # Create server
    server = TServer.TSimpleServer(processor, transport, tfactory, pfactory)
    
    print("Starting Order Service server on port 9090...")
    server.serve()
    print("Server stopped.")

if __name__ == "__main__":
    # Generate a random filename and copy the original thrift file to it
    random_filename = generate_random_filename()
    random_filepath = f"/workspace/{random_filename}"
    
    # Read the original thrift file
    with open('/workspace/order_service.thrift', 'r') as original_file:
        thrift_content = original_file.read()
    
    # Write to the new file with random name
    with open(random_filepath, 'w') as random_file:
        random_file.write(thrift_content)
    
    print(f"Thrift service definition saved to: {random_filepath}")
    
    # Start the server if requested
    if len(sys.argv) > 1 and sys.argv[1] == "--start-server":
        start_server()
    else:
        print("To start the server, run: python thrift_server.py --start-server")