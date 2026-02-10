import os
from flask import Flask, request, jsonify
import yt_dlp

app = Flask(__name__)

@app.route('/api/search', methods=['GET'])
def search():
    query = request.args.get('q')
    if not query:
        return jsonify({"error": "No query"}), 400

    ydl_opts = {
        'format': 'best',
        'quiet': True,
        'nocheckcertificate': True,
        'extractor_args': {
            'youtube': {
                'player_client': ['android', 'web_embedded', 'tv'],
                'po_token': 'web+...your_token_here...' # Optional: for extreme bypass
            }
        }
    }

    try:
        with yt_dlp.YoutubeDL(ydl_opts) as ydl:
            res = ydl.extract_info(f"ytsearch1:{query}", download=False)['entries'][0]
            return jsonify({
                "title": res.get('title'),
                "url": res.get('url'),
                "thumb": res.get('thumbnail')
            })
    except Exception as e:
        return jsonify({"error": str(e)}), 500

if __name__ == "__main__":
    port = int(os.environ.get("PORT", 5000))
    app.run(host='0.0.0.0', port=port)
