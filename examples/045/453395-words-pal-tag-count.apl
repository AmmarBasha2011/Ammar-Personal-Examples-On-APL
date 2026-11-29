# مثال 453395 — جملة: ناخد الكلمات المتماثلة، نطبّق أول حرف مع الطول، ونطلع العدد (نسخة بقيم مختلفة)
# words filter pal, map tag, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453395-words-pal-tag-count.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("quick banana light"), 0, "حالة 2")
تأكد_يساوي(ف("cloud over moon noon rocket"), 1, "حالة 3")
تأكد_يساوي(ف("code radar summer rocket eye"), 2, "حالة 4")
تأكد_يساوي(ف("radar rocket forest pencil code moon rocket planet kayak"), 2, "حالة 5")
