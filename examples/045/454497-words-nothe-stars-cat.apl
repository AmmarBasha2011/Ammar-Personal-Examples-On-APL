# مثال 454497 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map stars, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454497-words-nothe-stars-cat.apl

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
    لو w != "the":
      r.أضف("*" + w + "*")
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window market"), "*window**market*", "حالة 2")
تأكد_يساوي(ف("kayak tree dog silver summer garden"), "*kayak**tree**dog**silver**summer**garden*", "حالة 3")
تأكد_يساوي(ف("apple summer code item tent"), "*apple**summer**code**item**tent*", "حالة 4")
تأكد_يساوي(ف("ocean ocean night quick lazy jumps bridge"), "*ocean**ocean**night**quick**lazy**jumps**bridge*", "حالة 5")
