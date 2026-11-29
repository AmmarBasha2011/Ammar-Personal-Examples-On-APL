# مثال 190236 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق طول الكلمة كنص، ونطلع العدد (نسخة بقيم مختلفة)
# words filter vend, map len, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190236-words-vend-len-count.apl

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
      r.أضف(str(طول(w)))
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("quick river"), 0, "حالة 2")
تأكد_يساوي(ف("list night tree moon radar"), 1, "حالة 3")
تأكد_يساوي(ف("loop garden orange pencil orange orange apple"), 4, "حالة 4")
تأكد_يساوي(ف("garden garden tree data over ocean item rocket"), 2, "حالة 5")
