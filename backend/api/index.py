from flask import Flask, jsonify
app = Flask(__name__)


#first endpoint:the home page
@app.route("/")
def hello():#connects a URL to a Python function.
    return "hello world"

#second endpoint :/news.get
#registers a URL that accepts GET requets
@app.route("/news.get",methods=["GET"])
def get_news():
    #sample news
    news=[
        {
            "id":1,
            "title":"Sample First Aid Article",
            "title_ar": "إطلاق حملة جديدة للتوعية بالإسعافات الأولية",
            "summary":"Temporary sample content for testing.",
            "summary_ar": "تهدف حملة جديدة إلى تعزيز الوعي بالإسعافات الأولية.",
            "source":"Sample",
            "published_at":"2026-12-11"
        }
    ]
    #Convert the Python news list into JSON format
    #and return it as an HTTP response that Flutter can receive
    return jsonify({"news":news})#wraps the article list inside the "news"