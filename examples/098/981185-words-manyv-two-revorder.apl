# مثال 981185 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرفين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter manyv, map two, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981185-words-manyv-two-revorder.apl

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
      r.أضف(w[:2])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("list summer the"), ["su"], "حالة 2")
تأكد_يساوي(ف("planet pencil pencil star garden"), ["ga", "pe", "pe", "pl"], "حالة 3")
تأكد_يساوي(ف("market forest over the jumps stone lazy"), ["st", "ov", "fo", "ma"], "حالة 4")
تأكد_يساوي(ف("quick cloud river the light forest"), ["fo", "ri", "cl", "qu"], "حالة 5")
