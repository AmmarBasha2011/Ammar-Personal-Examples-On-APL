# مثال 453711 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter early, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453711-words-early-twice-join.apl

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
    لو w[0] < "m":
      r.أضف(w + w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("level"), "levellevel", "حالة 2")
تأكد_يساوي(ف("summer noon cloud river"), "cloudcloud", "حالة 3")
تأكد_يساوي(ف("loop silver tent river item banana stone star"), "looploop itemitem bananabanana", "حالة 4")
تأكد_يساوي(ف("winter jumps pencil code winter kayak data"), "jumpsjumps codecode kayakkayak datadata", "حالة 5")
