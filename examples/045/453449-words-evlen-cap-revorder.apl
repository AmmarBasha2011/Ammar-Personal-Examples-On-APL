# مثال 453449 — جملة: ناخد الكلمات طولها زوجي، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453449-words-evlen-cap-revorder.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tree cloud"), ["Tree"], "حالة 2")
تأكد_يساوي(ف("light yellow light forest over"), ["Over", "Forest", "Yellow"], "حالة 3")
تأكد_يساوي(ف("bridge garden bridge the moon star banana"), ["Banana", "Star", "Moon", "Bridge", "Garden", "Bridge"], "حالة 4")
تأكد_يساوي(ف("bridge garden tree loop level winter"), ["Winter", "Loop", "Tree", "Garden", "Bridge"], "حالة 5")
