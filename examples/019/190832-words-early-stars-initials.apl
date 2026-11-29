# مثال 190832 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بين نجمتين، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter early, map stars, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190832-words-early-stars-initials.apl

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
    لو w[0] < "m":
      r.أضف("*" + w + "*")
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("loop data forest"), "***", "حالة 2")
تأكد_يساوي(ف("quick jumps planet tree level"), "**", "حالة 3")
تأكد_يساوي(ف("fox brown apple quick summer market winter window"), "***", "حالة 4")
تأكد_يساوي(ف("the list market window quick data silver"), "**", "حالة 5")
