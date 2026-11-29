# مثال 192025 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter manyv, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/192025-words-manyv-stars-revorder.apl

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
      r.أضف("*" + w + "*")
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("loop loop"), ["*loop*", "*loop*"], "حالة 2")
تأكد_يساوي(ف("rocket night tree jumps"), ["*tree*", "*rocket*"], "حالة 3")
تأكد_يساوي(ف("tree rocket level market orange window jumps"), ["*window*", "*orange*", "*market*", "*level*", "*rocket*", "*tree*"], "حالة 4")
تأكد_يساوي(ف("item data star garden winter lazy"), ["*winter*", "*garden*", "*data*", "*item*"], "حالة 5")
