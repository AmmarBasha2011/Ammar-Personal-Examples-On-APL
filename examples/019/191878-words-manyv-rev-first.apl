# مثال 191878 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق عكس الكلمة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter manyv, map rev, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191878-words-manyv-rev-first.apl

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
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("fox orange"), "egnaro", "حالة 2")
تأكد_يساوي(ف("cloud orange fox tree winter tent"), "duolc", "حالة 3")
تأكد_يساوي(ف("lazy cloud pencil list silver apple noon"), "duolc", "حالة 4")
تأكد_يساوي(ف("orange dog orange summer orange light garden"), "egnaro", "حالة 5")
