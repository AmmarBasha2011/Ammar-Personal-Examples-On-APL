# مثال 979103 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق عكس الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter long, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979103-words-long-rev-revorder.apl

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
    لو طول(w) > 3:
      r.أضف(w[::-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tree loop banana"), ["ananab", "pool", "eert"], "حالة 2")
تأكد_يساوي(ف("garden forest summer summer light noon"), ["noon", "thgil", "remmus", "remmus", "tserof", "nedrag"], "حالة 3")
تأكد_يساوي(ف("ocean apple loop brown data ocean"), ["naeco", "atad", "nworb", "pool", "elppa", "naeco"], "حالة 4")
تأكد_يساوي(ف("summer window light quick loop rocket item moon noon"), ["noon", "noom", "meti", "tekcor", "pool", "kciuq", "thgil", "wodniw", "remmus"], "حالة 5")
