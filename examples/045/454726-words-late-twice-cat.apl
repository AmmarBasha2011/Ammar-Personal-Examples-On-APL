# مثال 454726 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق تكرار الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter late, map twice, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454726-words-late-twice-cat.apl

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
    لو w[0] >= "m":
      r.أضف(w + w)
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("star"), "starstar", "حالة 2")
تأكد_يساوي(ف("river star fox item summer tent"), "riverriverstarstarsummersummertenttent", "حالة 3")
تأكد_يساوي(ف("forest window quick cloud loop dog garden purple"), "windowwindowquickquickpurplepurple", "حالة 4")
تأكد_يساوي(ف("window item rocket kayak banana quick tree kayak"), "windowwindowrocketrocketquickquicktreetree", "حالة 5")
