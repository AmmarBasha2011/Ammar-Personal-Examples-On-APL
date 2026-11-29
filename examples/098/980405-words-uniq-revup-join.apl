# مثال 980405 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter uniq, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980405-words-uniq-revup-join.apl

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
تأكد_يساوي(ف("bridge"), "EGDIRB", "حالة 2")
تأكد_يساوي(ف("moon window silver brown"), "REVLIS NWORB", "حالة 3")
تأكد_يساوي(ف("fox star over apple ocean rocket market"), "XOF RATS REVO NAECO TEKCOR TEKRAM", "حالة 4")
تأكد_يساوي(ف("apple banana bridge summer jumps lazy ocean"), "EGDIRB SPMUJ YZAL NAECO", "حالة 5")
