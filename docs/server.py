from http.server import HTTPServer, SimpleHTTPRequestHandler

class CustomHandler(SimpleHTTPRequestHandler):

    def end_headers(self):
        self.send_header(
            "Cross-Origin-Opener-Policy",
            "same-origin"
        )
        self.send_header(
            "Cross-Origin-Embedder-Policy",
            "require-corp"
        )
        super().end_headers()


server = HTTPServer(("127.0.0.1", 8000), CustomHandler)

print("Arkanoid server running at http://localhost:8000")

server.serve_forever()
