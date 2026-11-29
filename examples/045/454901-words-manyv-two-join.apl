# مثال 454901 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرفين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter manyv, map two, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454901-words-manyv-two-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("stone planet"), "st pl", "حالة 2")
تأكد_يساوي(ف("jumps level kayak quick lazy jumps"), "le ka qu", "حالة 3")
تأكد_يساوي(ف("dog silver window star light dog winter radar"), "si wi wi ra", "حالة 4")
تأكد_يساوي(ف("apple planet orange jumps planet noon"), "ap pl or pl no", "حالة 5")
