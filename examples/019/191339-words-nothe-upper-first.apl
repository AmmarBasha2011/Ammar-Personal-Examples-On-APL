# مثال 191339 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map upper, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191339-words-nothe-upper-first.apl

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
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("data eye banana"), "DATA", "حالة 2")
تأكد_يساوي(ف("level tree code orange eye the"), "LEVEL", "حالة 3")
تأكد_يساوي(ف("kayak item fox market orange banana night"), "KAYAK", "حالة 4")
تأكد_يساوي(ف("jumps star planet star apple jumps eye stone"), "JUMPS", "حالة 5")
