# مثال 191674 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191674-words-late-cap-revorder.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("moon"), ["Moon"], "حالة 2")
تأكد_يساوي(ف("ocean moon night stone yellow apple"), ["Yellow", "Stone", "Night", "Moon", "Ocean"], "حالة 3")
تأكد_يساوي(ف("fox silver list window night quick"), ["Quick", "Night", "Window", "Silver"], "حالة 4")
تأكد_يساوي(ف("ocean forest quick banana lazy fox"), ["Quick", "Ocean"], "حالة 5")
