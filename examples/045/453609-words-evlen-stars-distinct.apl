# مثال 453609 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بين نجمتين، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter evlen, map stars, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453609-words-evlen-stars-distinct.apl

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
      r.أضف("*" + w + "*")
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("data radar window"), 2, "حالة 2")
تأكد_يساوي(ف("brown purple list pencil data"), 4, "حالة 3")
تأكد_يساوي(ف("garden forest brown orange radar jumps fox"), 3, "حالة 4")
تأكد_يساوي(ف("summer stone silver moon moon night banana pencil level"), 5, "حالة 5")
