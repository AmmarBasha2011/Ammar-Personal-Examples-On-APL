# مثال 979083 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter long, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979083-words-long-upper-revorder.apl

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
    لو طول(w) > 4:
      r.أضف(w.علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("ocean window window"), ["WINDOW", "WINDOW", "OCEAN"], "حالة 2")
تأكد_يساوي(ف("level apple star jumps over garden"), ["GARDEN", "JUMPS", "APPLE", "LEVEL"], "حالة 3")
تأكد_يساوي(ف("forest the kayak ocean bridge river"), ["RIVER", "BRIDGE", "OCEAN", "KAYAK", "FOREST"], "حالة 4")
تأكد_يساوي(ف("eye silver code cloud item lazy orange purple"), ["PURPLE", "ORANGE", "CLOUD", "SILVER"], "حالة 5")
