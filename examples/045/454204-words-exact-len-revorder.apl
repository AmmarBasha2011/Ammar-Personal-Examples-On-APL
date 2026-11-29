# مثال 454204 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق طول الكلمة كنص، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter exact, map len, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454204-words-exact-len-revorder.apl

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
    لو طول(w) == 5:
      r.أضف(str(طول(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("rocket radar"), ["5"], "حالة 2")
تأكد_يساوي(ف("purple purple yellow data purple apple"), ["5"], "حالة 3")
تأكد_يساوي(ف("dog tent fox stone ocean moon noon brown"), ["5", "5", "5"], "حالة 4")
تأكد_يساوي(ف("the star river banana star pencil rocket loop silver"), ["5"], "حالة 5")
