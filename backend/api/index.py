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
    
    news = [
        {
            "id": 1,
            "title": "First Aid Awareness Campaign",
            "title_ar": "حملة توعوية حول الإسعافات الأولية",
            "summary": "A new awareness campaign encourages citizens to learn essential first-aid techniques.",
            "summary_ar": "حملة توعوية جديدة تشجع المواطنين على تعلم تقنيات الإسعافات الأولية الأساسية.",
            "source": "Demo",
            "published_at": "2026-12-11"
        },
        {
            "id": 2,
            "title": "Emergency Preparedness in Schools",
            "title_ar": "الاستعداد للطوارئ في المدارس",
            "summary": "Schools are encouraged to organize workshops on emergency preparedness and basic first aid.",
            "summary_ar": "دعوة المدارس إلى تنظيم ورشات حول الاستعداد للطوارئ والإسعافات الأولية الأساسية.",
            "source": "Demo",
            "published_at": "2026-12-10"
        },
        {
            "id": 3,
            "title": "Community First Aid Training",
            "title_ar": "تدريبات الإسعافات الأولية للمجتمع",
            "summary": "Community volunteers participate in training sessions to improve their emergency response skills.",
            "summary_ar": "يشارك متطوعون من المجتمع في دورات تدريبية لتحسين مهاراتهم في الاستجابة للطوارئ.",
            "source": "Demo",
            "published_at": "2026-12-09"
        },
        {
            "id": 4,
            "title": "Learning CPR Saves Lives",
            "title_ar": "تعلم الإنعاش القلبي الرئوي ينقذ الأرواح",
            "summary": "A demonstration session introduces participants to the importance of CPR awareness.",
            "summary_ar": "حصة توضيحية تعرف المشاركين بأهمية التوعية بالإنعاش القلبي الرئوي.",
            "source": "Demo",
            "published_at": "2026-12-08"
        },
        {
            "id": 5,
            "title": "Fire Safety Awareness",
            "title_ar": "التوعية بالسلامة من الحرائق",
            "summary": "A community awareness activity highlights basic fire prevention and emergency safety measures.",
            "summary_ar": "نشاط توعوي يسلط الضوء على أساسيات الوقاية من الحرائق وإجراءات السلامة أثناء الطوارئ.",
            "source": "Demo",
            "published_at": "2026-12-07"
        }
    ]

    #Convert the Python news list into JSON format
    #and return it as an HTTP response that Flutter can receive
    return jsonify({"news":news})#wraps the article list inside the "news"