# مثال 453470 — جملة: ناخد الكلمات طولها زوجي، نطبّق طول الكلمة كنص، ونطلع العدد (نسخة بقيم مختلفة)
# words filter evlen, map len, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453470-words-evlen-len-count.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(str(طول(w)))
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("list garden pencil"), 3, "حالة 2")
تأكد_يساوي(ف("cloud orange garden level fox"), 2, "حالة 3")
تأكد_يساوي(ف("winter list river apple summer pencil ocean"), 4, "حالة 4")
تأكد_يساوي(ف("star code summer radar silver winter yellow apple winter"), 7, "حالة 5")
