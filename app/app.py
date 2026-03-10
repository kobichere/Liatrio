from flask import Flask, jsonify
import time

app = Flask(__name__)

# --- NEW: Endpoint to handle 'GET /api' request ---
@app.route("/api", methods=["GET"])
def api_status():
    """
    Handles the /api endpoint request that was previously returning a 404.
    It returns the required payload format with the CURRENT timestamp.
    """
    payload = {
        "message": "Automate all the things!",
        # The timestamp here is dynamic (current time)
        "timestamp": int(time.time())
    }
    return jsonify(payload)
# ----------------------------------------------------


# Your original required payload (timestamp is fixed per original spec request)
@app.route("/api/message", methods=["GET"])
def message():
    return jsonify({"message": "Automate all the things!", "timestamp": 1529729125})

# Basic health endpoint for probes/tests
@app.route("/healthz", methods=["GET"])
def healthz():
    return jsonify({"status": "ok", "now": int(time.time())})

if __name__ == "__main__":
    # Changed port to 8080 as specified in your code
    app.run(host="0.0.0.0", port=8080, debug=True)
