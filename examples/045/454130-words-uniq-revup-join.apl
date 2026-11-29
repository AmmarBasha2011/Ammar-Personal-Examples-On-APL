# مثال 454130 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter uniq, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454130-words-uniq-revup-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("over"), "REVO", "حالة 2")
تأكد_يساوي(ف("brown orange jumps ocean quick"), "NWORB EGNARO SPMUJ NAECO KCIUQ", "حالة 3")
تأكد_يساوي(ف("market kayak jumps dog pencil kayak"), "TEKRAM SPMUJ GOD LICNEP", "حالة 4")
تأكد_يساوي(ف("lazy loop the rocket brown banana fox moon kayak"), "YZAL EHT TEKCOR NWORB XOF", "حالة 5")
