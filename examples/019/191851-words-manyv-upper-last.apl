# مثال 191851 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق التحويل لكبير، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter manyv, map upper, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191851-words-manyv-upper-last.apl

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
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("level bridge over"), "OVER", "حالة 2")
تأكد_يساوي(ف("apple garden forest tree planet bridge"), "BRIDGE", "حالة 3")
تأكد_يساوي(ف("orange yellow list silver orange window planet noon"), "NOON", "حالة 4")
تأكد_يساوي(ف("data jumps market light summer yellow winter the"), "WINTER", "حالة 5")
