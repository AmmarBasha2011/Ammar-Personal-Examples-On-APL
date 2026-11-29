# مثال 979761 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map first, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979761-words-evlen-first-join.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[0])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("lazy star lazy"), "l s l", "حالة 2")
تأكد_يساوي(ف("ocean bridge noon jumps"), "b n", "حالة 3")
تأكد_يساوي(ف("bridge data quick pencil orange loop quick"), "b d p o l", "حالة 4")
تأكد_يساوي(ف("level lazy moon jumps pencil river radar fox"), "l m p", "حالة 5")
