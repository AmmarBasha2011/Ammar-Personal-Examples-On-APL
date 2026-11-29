# مثال 455005 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter manyv, map stars, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/455005-words-manyv-stars-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("pencil radar brown"), "*pencil*", "حالة 2")
تأكد_يساوي(ف("dog radar market bridge"), "*radar*", "حالة 3")
تأكد_يساوي(ف("tree kayak radar loop summer garden"), "*tree*", "حالة 4")
تأكد_يساوي(ف("yellow radar market ocean banana item item rocket"), "*yellow*", "حالة 5")
