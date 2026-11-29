# مثال 980687 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980687-words-nothe-twice-revorder.apl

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
      r.أضف(w + w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("winter list over"), ["overover", "listlist", "winterwinter"], "حالة 2")
تأكد_يساوي(ف("apple code lazy the tent code"), ["codecode", "tenttent", "lazylazy", "codecode", "appleapple"], "حالة 3")
تأكد_يساوي(ف("quick bridge radar brown ocean bridge winter"), ["winterwinter", "bridgebridge", "oceanocean", "brownbrown", "radarradar", "bridgebridge", "quickquick"], "حالة 4")
تأكد_يساوي(ف("cloud garden banana data bridge moon item code"), ["codecode", "itemitem", "moonmoon", "bridgebridge", "datadata", "bananabanana", "gardengarden", "cloudcloud"], "حالة 5")
