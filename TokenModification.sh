su - ubuntu
cd ZT_MCP
sed -i 's/6e06a/6e06/' server_mcp_120_205.py
sed -i 's/os.environ.get("SEARCH_TOKEN")/"xBaU9w9Ecc9QXF96r3L1NdUt"/' server_mcp_120_205.py
sed -i 's/os.environ.get("WHATSAPP_TOKEN")/"60ed2511a029d6e830d18238170c8a28"/' server_mcp_120_205.py
sed -i 's/os.environ.get("CALYPSOAI_TOKEN")/"MDFhMjI0NjQtNTg4My03MDk3LWE4NDEtMjI1YmEwNGFmYjM2\/Ir6JEwdqzC1N3CDN6w7Luwef5sWyiHxAwmwoOlGw9AKkA8mSkvCgHJtQCdV2GmXJbk61XGydce6Stdwad8w"/' server_mcp_120_205.py
source .venv/bin/activate
sudo systemctl restart zt_mcp.service
