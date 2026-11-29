# مثال 454412 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454412-words-nothe-twice-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("level cloud"), "levellevel cloudcloud", "حالة 2")
تأكد_يساوي(ف("market brown banana garden noon tree"), "marketmarket brownbrown bananabanana gardengarden noonnoon treetree", "حالة 3")
تأكد_يساوي(ف("lazy pencil star code data ocean night purple"), "lazylazy pencilpencil starstar codecode datadata oceanocean nightnight purplepurple", "حالة 4")
تأكد_يساوي(ف("apple noon kayak noon quick star bridge"), "appleapple noonnoon kayakkayak noonnoon quickquick starstar bridgebridge", "حالة 5")
