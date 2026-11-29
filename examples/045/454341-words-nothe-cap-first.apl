# مثال 454341 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map cap, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454341-words-nothe-cap-first.apl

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
      r.أضف(w[0].علوي() + w[1:])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple market stone"), "Apple", "حالة 2")
تأكد_يساوي(ف("bridge stone lazy jumps market tree"), "Bridge", "حالة 3")
تأكد_يساوي(ف("list summer moon cloud orange star star"), "List", "حالة 4")
تأكد_يساوي(ف("silver night night lazy forest dog fox star over"), "Silver", "حالة 5")
