from flask import Flask, jsonify

app = Flask(__name__)

@app.route("/latest/meta-data/iam/security-credentials/")
def creds():
    return jsonify(AccessKeyId="FAKEKEYID", SecretAccessKey="fake-secret", Token="fake-token")
