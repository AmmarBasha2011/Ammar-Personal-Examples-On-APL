# مثال 980688 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980688-words-nothe-twice-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden noon"), "gardengarden", "حالة 2")
تأكد_يساوي(ف("window kayak forest noon"), "windowwindow", "حالة 3")
تأكد_يساوي(ف("winter code stone light apple tent"), "winterwinter", "حالة 4")
تأكد_يساوي(ف("eye data banana data light window light tree the"), "eyeeye", "حالة 5")
