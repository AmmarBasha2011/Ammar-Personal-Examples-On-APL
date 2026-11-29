# مثال 454930 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter manyv, map tail, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454930-words-manyv-tail-cat.apl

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
      r.أضف(w[1:])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("dog garden summer"), "ardenummer", "حالة 2")
تأكد_يساوي(ف("tree apple the orange tent"), "reepplerange", "حالة 3")
تأكد_يساوي(ف("loop orange silver level radar"), "ooprangeilvereveladar", "حالة 4")
تأكد_يساوي(ف("eye tent item winter bridge market forest"), "yeteminterridgearketorest", "حالة 5")
