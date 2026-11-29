# مثال 980258 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق التحويل لكبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter uniq, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980258-words-uniq-upper-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("over"), "OVER", "حالة 2")
تأكد_يساوي(ف("level yellow tree market tree"), "MARKET", "حالة 3")
تأكد_يساوي(ف("fox code silver night pencil"), "FOX CODE SILVER NIGHT PENCIL", "حالة 4")
تأكد_يساوي(ف("winter pencil winter light noon silver forest jumps"), "WINTER PENCIL WINTER LIGHT SILVER FOREST JUMPS", "حالة 5")
