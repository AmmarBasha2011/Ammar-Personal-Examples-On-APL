# مثال 717280 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق تكرار الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter exact, map twice, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717280-words-exact-twice-cat.apl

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
    لو طول(w) == 4:
      r.أضف(w + w)
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("river silver"), "", "حالة 2")
تأكد_يساوي(ف("jumps ocean market purple level"), "", "حالة 3")
تأكد_يساوي(ف("pencil item window lazy fox purple the"), "itemitemlazylazy", "حالة 4")
تأكد_يساوي(ف("loop item over code rocket loop window radar quick"), "looploopitemitemoverovercodecodelooploop", "حالة 5")
