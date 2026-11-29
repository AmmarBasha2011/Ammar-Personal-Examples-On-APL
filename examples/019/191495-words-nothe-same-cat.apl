# مثال 191495 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191495-words-nothe-same-cat.apl

# نقسم الجملة لكلمات
# نفلتر ونحوّل ونجمع

دالة تأكد_يساوي(فعلي, متوقع, اسم):
  لو فعلي != متوقع:
    اطبع "فشل:", اسم
    اطبع "  متوقع:", متوقع
    اطبع "  فعلي:", فعلي
    قياسي_نظام_اخرج(1)
  اطبع "ناجح:", اسم

دالة ف(s):
  r = []
  لكل w في s.تقسيم():
    لو w != "the":
      r.أضف(w)
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("item river"), "itemriver", "حالة 2")
تأكد_يساوي(ف("star river moon summer tent brown"), "starrivermoonsummertentbrown", "حالة 3")
تأكد_يساوي(ف("orange fox noon data banana rocket planet level"), "orangefoxnoondatabananarocketplanetlevel", "حالة 4")
تأكد_يساوي(ف("loop garden loop the bridge yellow rocket"), "loopgardenloopbridgeyellowrocket", "حالة 5")
