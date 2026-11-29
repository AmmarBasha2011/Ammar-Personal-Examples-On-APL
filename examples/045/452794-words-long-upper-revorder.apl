# مثال 452794 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter long, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452794-words-long-upper-revorder.apl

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
      r.أضف(w.علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("orange"), ["ORANGE"], "حالة 2")
تأكد_يساوي(ف("pencil garden item loop light"), ["LIGHT", "LOOP", "ITEM", "GARDEN", "PENCIL"], "حالة 3")
تأكد_يساوي(ف("code eye market item dog forest"), ["FOREST", "ITEM", "MARKET", "CODE"], "حالة 4")
تأكد_يساوي(ف("moon cloud moon the summer tree window radar"), ["RADAR", "WINDOW", "TREE", "SUMMER", "MOON", "CLOUD", "MOON"], "حالة 5")
