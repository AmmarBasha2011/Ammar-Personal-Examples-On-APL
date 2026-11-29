# مثال 717031 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717031-words-uniq-upper-revorder.apl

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
      r.أضف(w.علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tent summer"), [], "حالة 2")
تأكد_يساوي(ف("winter tent garden ocean lazy cloud"), ["CLOUD", "LAZY", "OCEAN", "GARDEN", "WINTER"], "حالة 3")
تأكد_يساوي(ف("summer noon eye purple river"), [], "حالة 4")
تأكد_يساوي(ف("over pencil ocean jumps over moon item dog pencil"), ["PENCIL", "DOG", "ITEM", "OVER", "JUMPS", "OCEAN", "PENCIL", "OVER"], "حالة 5")
