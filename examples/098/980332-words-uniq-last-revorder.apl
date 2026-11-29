# مثال 980332 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق آخر حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map last, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980332-words-uniq-last-revorder.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("stone apple quick"), ["k", "e"], "حالة 2")
تأكد_يساوي(ف("stone noon rocket ocean garden market"), ["t", "n", "n", "t", "e"], "حالة 3")
تأكد_يساوي(ف("cloud fox apple forest brown"), ["n", "t", "x", "d"], "حالة 4")
تأكد_يساوي(ف("loop bridge the market quick moon jumps tent radar"), ["s", "k", "t", "e", "e"], "حالة 5")
