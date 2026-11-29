# مثال 453060 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق طول الكلمة كنص، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter vstart, map len, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453060-words-vstart-len-revorder.apl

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
تأكد_يساوي(ف("fox ocean window"), ["5"], "حالة 2")
تأكد_يساوي(ف("ocean market bridge lazy stone data"), ["5"], "حالة 3")
تأكد_يساوي(ف("planet purple yellow yellow light fox garden quick"), [], "حالة 4")
تأكد_يساوي(ف("moon market moon banana over item winter apple market"), ["5", "4", "4"], "حالة 5")
