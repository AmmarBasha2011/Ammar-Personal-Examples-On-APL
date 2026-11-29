# مثال 191930 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرفين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter manyv, map two, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191930-words-manyv-two-revorder.apl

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
تأكد_يساوي(ف("light"), [], "حالة 2")
تأكد_يساوي(ف("the purple tree bridge apple winter"), ["wi", "ap", "br", "tr", "pu"], "حالة 3")
تأكد_يساوي(ف("ocean radar fox jumps planet quick"), ["qu", "pl", "ra", "oc"], "حالة 4")
تأكد_يساوي(ف("stone cloud lazy forest winter loop banana"), ["ba", "lo", "wi", "fo", "cl", "st"], "حالة 5")
