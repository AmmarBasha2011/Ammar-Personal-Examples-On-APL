# مثال 979598 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter vend, map stars, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979598-words-vend-stars-cat.apl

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
    لو w[-1] في "aeiou":
      r.أضف("*" + w + "*")
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("list forest"), "", "حالة 2")
تأكد_يساوي(ف("item over river window noon"), "", "حالة 3")
تأكد_يساوي(ف("garden garden brown fox tent night purple dog"), "*purple*", "حالة 4")
تأكد_يساوي(ف("cloud data silver brown tree moon garden noon banana"), "*data**tree**banana*", "حالة 5")
