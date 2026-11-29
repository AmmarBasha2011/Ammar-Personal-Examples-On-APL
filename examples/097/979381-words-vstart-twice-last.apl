# مثال 979381 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق تكرار الكلمة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter vstart, map twice, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979381-words-vstart-twice-last.apl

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
    لو w[0] في "aeiou":
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("jumps"), "", "حالة 2")
تأكد_يساوي(ف("level bridge noon ocean light"), "oceanocean", "حالة 3")
تأكد_يساوي(ف("jumps star radar market purple winter stone radar"), "", "حالة 4")
تأكد_يساوي(ف("apple garden pencil pencil item cloud garden tent"), "itemitem", "حالة 5")
