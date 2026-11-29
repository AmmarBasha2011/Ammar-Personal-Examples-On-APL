# مثال 454551 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق آخر حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter hasoo, map last, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454551-words-hasoo-last-revorder.apl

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
      r.أضف(w[-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("noon river"), ["n"], "حالة 2")
تأكد_يساوي(ف("rocket data bridge light dog brown"), [], "حالة 3")
تأكد_يساوي(ف("stone pencil loop eye over radar tree kayak"), ["e", "p"], "حالة 4")
تأكد_يساوي(ف("light code apple banana lazy light cloud"), ["e"], "حالة 5")
