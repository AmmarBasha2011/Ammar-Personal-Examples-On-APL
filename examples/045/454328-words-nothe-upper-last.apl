# مثال 454328 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map upper, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454328-words-nothe-upper-last.apl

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
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window star apple"), "APPLE", "حالة 2")
تأكد_يساوي(ف("lazy window star banana"), "BANANA", "حالة 3")
تأكد_يساوي(ف("star quick fox code ocean"), "OCEAN", "حالة 4")
تأكد_يساوي(ف("star window river garden ocean lazy market stone"), "STONE", "حالة 5")
