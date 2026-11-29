# مثال 979635 — جملة: ناخد الكلمات المتماثلة، نطبّق طول الكلمة كنص، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter pal, map len, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979635-words-pal-len-revorder.apl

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
      r.أضف(str(طول(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("kayak forest"), ["5"], "حالة 2")
تأكد_يساوي(ف("the data winter purple item apple"), [], "حالة 3")
تأكد_يساوي(ف("eye yellow stone bridge river"), ["3"], "حالة 4")
تأكد_يساوي(ف("data purple purple rocket planet banana fox forest window"), [], "حالة 5")
