# مثال 979350 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق طول الكلمة كنص، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter vstart, map len, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979350-words-vstart-len-revorder.apl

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
    لو w[0] في "aeiou":
      r.أضف(str(طول(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("eye data stone"), ["3"], "حالة 2")
تأكد_يساوي(ف("winter data garden purple"), [], "حالة 3")
تأكد_يساوي(ف("bridge code forest radar the rocket ocean river"), ["5"], "حالة 4")
تأكد_يساوي(ف("dog list orange rocket planet forest summer window star"), ["6"], "حالة 5")
