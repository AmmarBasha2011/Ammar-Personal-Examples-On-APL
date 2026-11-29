# مثال 452925 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter short, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452925-words-short-upper-revorder.apl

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
    لو طول(w) < 5:
      r.أضف(w.علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("stone summer tent"), ["TENT"], "حالة 2")
تأكد_يساوي(ف("star cloud code radar stone"), ["CODE", "STAR"], "حالة 3")
تأكد_يساوي(ف("market pencil orange code market orange window"), ["CODE"], "حالة 4")
تأكد_يساوي(ف("level stone brown tree code radar river pencil item"), ["ITEM", "CODE", "TREE"], "حالة 5")
