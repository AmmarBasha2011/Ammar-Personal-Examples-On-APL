# مثال 716621 — جملة: ناخد الكلمات طولها زوجي، نطبّق العكس بحروف كبيرة، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter evlen, map revup, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716621-words-evlen-revup-distinct.apl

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
      r.أضف(w[::-1].علوي())
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("jumps dog summer"), 1, "حالة 2")
تأكد_يساوي(ف("code light kayak purple"), 2, "حالة 3")
تأكد_يساوي(ف("orange over eye pencil level yellow banana"), 5, "حالة 4")
تأكد_يساوي(ف("bridge winter stone bridge bridge apple eye light garden"), 3, "حالة 5")
