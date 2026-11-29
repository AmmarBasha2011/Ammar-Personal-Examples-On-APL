# مثال 190191 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter vstart, map stars, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190191-words-vstart-stars-distinct.apl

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
    لو w[0] في "aeiou":
      r.أضف("*" + w + "*")
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("brown star the"), 0, "حالة 2")
تأكد_يساوي(ف("winter light kayak rocket noon orange"), 1, "حالة 3")
تأكد_يساوي(ف("silver list radar cloud ocean item bridge silver"), 2, "حالة 4")
تأكد_يساوي(ف("item code light fox lazy level tree rocket light"), 1, "حالة 5")
