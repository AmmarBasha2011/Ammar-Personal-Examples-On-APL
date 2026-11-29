# مثال 979513 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق أول حرفين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter vend, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979513-words-vend-two-sorted.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w[:2])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow fox item"), [], "حالة 2")
تأكد_يساوي(ف("cloud garden tree bridge pencil quick"), ["br", "tr"], "حالة 3")
تأكد_يساوي(ف("level the item winter loop radar summer"), ["th"], "حالة 4")
تأكد_يساوي(ف("summer purple stone eye item quick"), ["ey", "pu", "st"], "حالة 5")
