# مثال 979091 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter long, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979091-words-long-cap-sorted.apl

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
    لو طول(w) > 3:
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("jumps"), ["Jumps"], "حالة 2")
تأكد_يساوي(ف("level pencil brown noon list"), ["Brown", "Level", "List", "Noon", "Pencil"], "حالة 3")
تأكد_يساوي(ف("summer yellow pencil ocean stone"), ["Ocean", "Pencil", "Stone", "Summer", "Yellow"], "حالة 4")
تأكد_يساوي(ف("river planet fox level loop eye data level"), ["Data", "Level", "Level", "Loop", "Planet", "River"], "حالة 5")
