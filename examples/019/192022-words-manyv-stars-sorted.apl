# مثال 192022 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/192022-words-manyv-stars-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("moon light lazy"), ["*moon*"], "حالة 2")
تأكد_يساوي(ف("eye stone star loop"), ["*eye*", "*loop*", "*stone*"], "حالة 3")
تأكد_يساوي(ف("pencil noon market window tree fox"), ["*market*", "*noon*", "*pencil*", "*tree*", "*window*"], "حالة 4")
تأكد_يساوي(ف("night star ocean light noon tent cloud fox star"), ["*cloud*", "*noon*", "*ocean*"], "حالة 5")
