# مثال 190219 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الحرف الأول كبير، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter vend, map cap, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190219-words-vend-cap-last.apl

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
      r.أضف(w[0].علوي() + w[1:])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("item orange"), "Orange", "حالة 2")
تأكد_يساوي(ف("window banana pencil item garden"), "Banana", "حالة 3")
تأكد_يساوي(ف("stone tree fox rocket brown summer ocean"), "Tree", "حالة 4")
تأكد_يساوي(ف("the purple over orange tent fox planet market"), "Orange", "حالة 5")
