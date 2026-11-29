# مثال 979972 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق آخر حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter early, map last, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979972-words-early-last-revorder.apl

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
    لو w[0] < "m":
      r.أضف(w[-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("rocket"), [], "حالة 2")
تأكد_يساوي(ف("jumps loop kayak ocean"), ["k", "p", "s"], "حالة 3")
تأكد_يساوي(ف("over night loop kayak data market forest"), ["t", "a", "k", "p"], "حالة 4")
تأكد_يساوي(ف("lazy summer forest silver moon quick radar apple window"), ["e", "t", "y"], "حالة 5")
