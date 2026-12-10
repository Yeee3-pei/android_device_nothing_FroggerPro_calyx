# Camera AI models: 154 lib64/bm5a*.bin (~634 MiB) have no copy rule in the generated vendor mk; the HAL loads them at runtime. Wildcard copy — the set grows with vendor drops.
$(foreach f,$(wildcard vendor/nothing/FroggerPro/lib64/bm5a*.bin),\
  $(eval PRODUCT_COPY_FILES += $(f):$(TARGET_COPY_OUT_VENDOR)/lib64/$(notdir $(f))))
