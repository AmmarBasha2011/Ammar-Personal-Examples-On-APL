# مثال 454669 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق عكس الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454669-words-late-rev-revorder.apl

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
    لو w[0] >= "m":
      r.أضف(w[::-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("loop"), [], "حالة 2")
تأكد_يساوي(ف("stone window jumps radar"), ["radar", "wodniw", "enots"], "حالة 3")
تأكد_يساوي(ف("list rocket rocket quick star quick"), ["kciuq", "rats", "kciuq", "tekcor", "tekcor"], "حالة 4")
تأكد_يساوي(ف("quick pencil window yellow moon radar market apple tent"), ["tnet", "tekram", "radar", "noom", "wolley", "wodniw", "licnep", "kciuq"], "حالة 5")
