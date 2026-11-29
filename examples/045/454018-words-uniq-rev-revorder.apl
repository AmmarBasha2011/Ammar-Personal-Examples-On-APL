# مثال 454018 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق عكس الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454018-words-uniq-rev-revorder.apl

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
      r.أضف(w[::-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("pencil dog the"), ["eht", "god", "licnep"], "حالة 2")
تأكد_يساوي(ف("bridge summer window night data"), ["thgin", "egdirb"], "حالة 3")
تأكد_يساوي(ف("banana item dog brown stone"), ["enots", "nworb", "god", "meti"], "حالة 4")
تأكد_يساوي(ف("ocean item tent pencil winter star stone dog pencil"), ["licnep", "god", "enots", "rats", "retniw", "licnep", "meti", "naeco"], "حالة 5")
