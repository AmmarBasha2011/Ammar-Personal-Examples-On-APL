# مثال 717363 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map upper, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717363-words-nothe-upper-first.apl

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
تأكد_يساوي(ف("data"), "DATA", "حالة 2")
تأكد_يساوي(ف("market purple noon eye forest"), "MARKET", "حالة 3")
تأكد_يساوي(ف("lazy window summer radar light the fox"), "LAZY", "حالة 4")
تأكد_يساوي(ف("planet lazy data bridge rocket fox"), "PLANET", "حالة 5")
