# مثال 981274 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter manyv, map stars, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981274-words-manyv-stars-cat.apl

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
تأكد_يساوي(ف("river list"), "*river*", "حالة 2")
تأكد_يساوي(ف("orange summer quick purple tree"), "*orange**summer**quick**purple**tree*", "حالة 3")
تأكد_يساوي(ف("apple radar purple noon brown"), "*apple**radar**purple**noon*", "حالة 4")
تأكد_يساوي(ف("quick window star orange star eye rocket star cloud"), "*quick**window**orange**eye**rocket**cloud*", "حالة 5")
