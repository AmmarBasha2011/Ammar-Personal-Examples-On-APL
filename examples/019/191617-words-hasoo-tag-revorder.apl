# مثال 191617 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق أول حرف مع الطول، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter hasoo, map tag, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191617-words-hasoo-tag-revorder.apl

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
    لو any([w[i] == w[i + 1] لكل i في range(طول(w) - 1)]):
      r.أضف(w[0] + str(طول(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow eye silver"), ["y6"], "حالة 2")
تأكد_يساوي(ف("radar silver apple orange level kayak"), ["a5"], "حالة 3")
تأكد_يساوي(ف("brown banana planet loop fox garden orange summer"), ["s6", "l4"], "حالة 4")
تأكد_يساوي(ف("moon over item orange banana rocket cloud stone yellow"), ["y6", "m4"], "حالة 5")
