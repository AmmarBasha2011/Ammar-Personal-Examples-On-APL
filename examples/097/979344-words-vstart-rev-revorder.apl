# مثال 979344 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق عكس الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter vstart, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979344-words-vstart-rev-revorder.apl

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
    لو w[0] في "aeiou":
      r.أضف(w[::-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item loop"), ["meti"], "حالة 2")
تأكد_يساوي(ف("banana window winter over"), ["revo"], "حالة 3")
تأكد_يساوي(ف("moon star window window window rocket"), [], "حالة 4")
تأكد_يساوي(ف("ocean quick night kayak light item"), ["meti", "naeco"], "حالة 5")
