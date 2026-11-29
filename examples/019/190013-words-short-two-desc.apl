# مثال 190013 — جملة: ناخد الكلمات الكلمات الأقصر من 4 حروف، نطبّق أول حرفين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter short, map two, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190013-words-short-two-desc.apl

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
    لو طول(w) < 4:
      r.أضف(w[:2])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("level pencil"), [], "حالة 2")
تأكد_يساوي(ف("dog level silver data radar quick"), ["do"], "حالة 3")
تأكد_يساوي(ف("planet summer lazy pencil planet eye garden star"), ["ey"], "حالة 4")
تأكد_يساوي(ف("forest bridge river river market rocket orange purple list"), [], "حالة 5")
