# مثال 192019 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter manyv, map stars, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/192019-words-manyv-stars-cat.apl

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
تأكد_يساوي(ف("yellow kayak"), "*yellow**kayak*", "حالة 2")
تأكد_يساوي(ف("forest apple fox night cloud"), "*forest**apple**cloud*", "حالة 3")
تأكد_يساوي(ف("dog cloud stone cloud apple planet loop star"), "*cloud**stone**cloud**apple**planet**loop*", "حالة 4")
تأكد_يساوي(ف("lazy yellow lazy winter silver brown quick fox ocean"), "*yellow**winter**silver**quick**ocean*", "حالة 5")
