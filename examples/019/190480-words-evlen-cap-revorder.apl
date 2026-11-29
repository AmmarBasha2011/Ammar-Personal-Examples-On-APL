# مثال 190480 — جملة: ناخد الكلمات طولها زوجي، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190480-words-evlen-cap-revorder.apl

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
تأكد_يساوي(ف("radar"), [], "حالة 2")
تأكد_يساوي(ف("ocean item silver purple light"), ["Purple", "Silver", "Item"], "حالة 3")
تأكد_يساوي(ف("pencil eye jumps eye star level data"), ["Data", "Star", "Pencil"], "حالة 4")
تأكد_يساوي(ف("quick cloud light jumps orange window noon light"), ["Noon", "Window", "Orange"], "حالة 5")
