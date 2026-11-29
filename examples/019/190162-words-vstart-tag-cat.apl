# مثال 190162 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق أول حرف مع الطول، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter vstart, map tag, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190162-words-vstart-tag-cat.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("quick"), "", "حالة 2")
تأكد_يساوي(ف("purple item pencil star kayak cloud"), "i4", "حالة 3")
تأكد_يساوي(ف("ocean pencil fox forest radar item window"), "o5i4", "حالة 4")
تأكد_يساوي(ف("orange moon tent kayak garden code star winter cloud"), "o6", "حالة 5")
