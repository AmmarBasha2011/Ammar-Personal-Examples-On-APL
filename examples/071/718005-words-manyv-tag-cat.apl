# مثال 718005 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرف مع الطول، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter manyv, map tag, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/718005-words-manyv-tag-cat.apl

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
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف(w[0] + str(طول(w)))
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("orange"), "o6", "حالة 2")
تأكد_يساوي(ف("data tree planet light bridge pencil"), "d4t4p6b6p6", "حالة 3")
تأكد_يساوي(ف("kayak ocean fox market market garden cloud river"), "k5o5m6m6g6c5r5", "حالة 4")
تأكد_يساوي(ف("list pencil kayak winter light moon window orange"), "p6k5w6m4w6o6", "حالة 5")
