# مثال 717492 — جملة: ناخد الكلمات غير the، نطبّق أول حرف مع الطول، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map tag, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717492-words-nothe-tag-cat.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("loop radar"), "l4r5", "حالة 2")
تأكد_يساوي(ف("over jumps forest brown forest"), "o4j5f6b5f6", "حالة 3")
تأكد_يساوي(ف("item star data code silver jumps orange noon"), "i4s4d4c4s6j5o6n4", "حالة 4")
تأكد_يساوي(ف("item winter night code tree banana planet pencil orange"), "i4w6n5c4t4b6p6p6o6", "حالة 5")
