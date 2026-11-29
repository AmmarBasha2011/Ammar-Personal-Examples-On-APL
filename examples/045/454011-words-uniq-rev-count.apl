# مثال 454011 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق عكس الكلمة، ونطلع العدد (نسخة بقيم مختلفة)
# words filter uniq, map rev, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454011-words-uniq-rev-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("data garden moon"), 1, "حالة 2")
تأكد_يساوي(ف("item quick brown stone over jumps"), 6, "حالة 3")
تأكد_يساوي(ف("fox bridge item orange list list quick quick"), 8, "حالة 4")
تأكد_يساوي(ف("stone data over market star rocket river silver"), 6, "حالة 5")
