# مثال 190386 — جملة: ناخد الكلمات المتماثلة، نطبّق طول الكلمة كنص، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter pal, map len, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190386-words-pal-len-sorted.apl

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
    لو w == w[::-1]:
      r.أضف(str(طول(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("night item"), [], "حالة 2")
تأكد_يساوي(ف("fox dog yellow market tent"), [], "حالة 3")
تأكد_يساوي(ف("summer stone orange orange noon noon market"), ["4", "4"], "حالة 4")
تأكد_يساوي(ف("loop jumps apple silver item winter radar quick tent"), ["5"], "حالة 5")
