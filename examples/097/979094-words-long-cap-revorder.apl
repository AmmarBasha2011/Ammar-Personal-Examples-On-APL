# مثال 979094 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter long, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979094-words-long-cap-revorder.apl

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
    لو طول(w) > 3:
      r.أضف(w[0].علوي() + w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown jumps stone"), ["Stone", "Jumps", "Brown"], "حالة 2")
تأكد_يساوي(ف("summer item ocean item level moon"), ["Moon", "Level", "Item", "Ocean", "Item", "Summer"], "حالة 3")
تأكد_يساوي(ف("market silver eye code summer"), ["Summer", "Code", "Silver", "Market"], "حالة 4")
تأكد_يساوي(ف("forest item moon market banana summer jumps stone market"), ["Market", "Stone", "Jumps", "Summer", "Banana", "Market", "Moon", "Item", "Forest"], "حالة 5")
