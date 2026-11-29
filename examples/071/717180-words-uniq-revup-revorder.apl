# مثال 717180 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717180-words-uniq-revup-revorder.apl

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
      r.أضف(w[::-1].علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("planet data"), ["TENALP"], "حالة 2")
تأكد_يساوي(ف("kayak window item noon"), ["METI"], "حالة 3")
تأكد_يساوي(ف("river banana summer radar kayak planet bridge market"), ["TEKRAM", "EGDIRB", "TENALP"], "حالة 4")
تأكد_يساوي(ف("summer loop over summer item moon"), ["METI", "REVO"], "حالة 5")
