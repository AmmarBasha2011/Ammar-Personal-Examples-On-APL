# مثال 454998 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter manyv, map stars, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454998-words-manyv-stars-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("planet planet"), "*planet**planet*", "حالة 2")
تأكد_يساوي(ف("rocket winter level quick yellow"), "*rocket**winter**level**quick**yellow*", "حالة 3")
تأكد_يساوي(ف("tent item kayak yellow light"), "*item**kayak**yellow*", "حالة 4")
تأكد_يساوي(ف("kayak rocket apple bridge code loop star"), "*kayak**rocket**apple**bridge**code**loop*", "حالة 5")
