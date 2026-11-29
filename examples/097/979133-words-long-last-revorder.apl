# مثال 979133 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق آخر حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter long, map last, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979133-words-long-last-revorder.apl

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
      r.أضف(w[-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("ocean banana"), ["a", "n"], "حالة 2")
تأكد_يساوي(ف("river quick cloud eye night loop"), ["t", "d", "k", "r"], "حالة 3")
تأكد_يساوي(ف("data stone radar banana lazy lazy planet river"), ["r", "t", "a", "r", "e"], "حالة 4")
تأكد_يساوي(ف("banana tree code river moon planet list kayak orange"), ["e", "k", "t", "r", "a"], "حالة 5")
