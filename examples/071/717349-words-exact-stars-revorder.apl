# مثال 717349 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter exact, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717349-words-exact-stars-revorder.apl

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
    لو طول(w) == 4:
      r.أضف("*" + w + "*")
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("dog list"), ["*list*"], "حالة 2")
تأكد_يساوي(ف("quick jumps rocket fox moon"), ["*moon*"], "حالة 3")
تأكد_يساوي(ف("winter ocean cloud moon star apple"), ["*star*", "*moon*"], "حالة 4")
تأكد_يساوي(ف("pencil banana brown forest pencil noon star the"), ["*star*", "*noon*"], "حالة 5")
