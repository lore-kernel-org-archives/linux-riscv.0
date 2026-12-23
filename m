Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF7C1606A333
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 05:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=00PRsdH9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eXU1QBhn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=W7FCeOQMqwSXaODsWNjQRd6Gsz1re6FN924m9XMfAOs=; b=00PRsdH9HtddpMy3xsSq3nYs3V
	D6wZY2P8uxD9xQCJ3BAtCg37X67ZS3Jf2ju4E03x8oYaFEQ8AobmoAE6yocM6qEsuE6P6EyWt9AoW
	0l+hG4KcUzTdA8pPxbvY37VoXp4yxnaI2nmrxK8ZWIjLRZmO2iJSDYM0moJA3BW3wXef2Yh5GxSii
	lBuIsy6fjYvAZjQnHRC3WHivVkrZNYfVlHjPoOK4Dzizx2/Ngo4Q3bJFlhf7QrieIFCZhA38I15JO
	UYUyJaaFBxupEXds4VWlIs1EtrdcyopeogDb2uljQJcXfbm2GIiFMYN5t3HIcHYN9BnxFI6waoOUT
	bOd94+yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgEdv-0000000CQ42-2huD;
	Wed, 23 Dec 2026 05:12:03 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgEdq-0000000CQ2n-3QCP
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 05:12:00 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso14135315e9.1
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 21:11:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798002717; x=1798607517; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vbZWh3D4PjYQIwBIGcEC8eKPUVvj6prGMnzFackCogk=;
        b=eXU1QBhnFUlqb2qMh7a7rV18t5mUkdPx4Ds8wfyVPJDCixXX6YuLmzo/FRH6G/K/tR
         oiftB+n7w+myuwwfP+GKnBkn/1igdev5lDmUaes6wKx7yx8LbOZ9zBk77flO8S+FnkCo
         SQl/gooVOYrZ3yfiONM1uB8czgnk6/+tB6ZgdafhSqgFlcZRFcDd2fAoG7cZNnv+3Rfw
         s7yITFie0rCIGRCFj5h4Yr3iIEpaw+hAgVtZeXHajSPBTA86z2ekz9a6x4J/jyWll0sc
         P9AiqETCw5CJaBYvqw3y0kbjZjjD+hRuRPrDMtKsp30PPboCNxji7iATBgM50ZFkLCX2
         tvjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798002717; x=1798607517;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vbZWh3D4PjYQIwBIGcEC8eKPUVvj6prGMnzFackCogk=;
        b=TgxCqQVvfXFkWjofmjKoopTruRuwgfUlj1abcounyRqYQt23RmqgE1ofcrcVowrizN
         VhRQ/3qpwm44QyLPNwxg7YwMDefVke+vAA0o9zTcK/feQLnnFWYRI5m94nmOiG+eSPHQ
         KPwh9b4WBZ71dsm+qPhmfPBo9Jnak89oru+DOMTOpd7u7YWFaOWN/CcHmscQIcPo46V8
         MKbGlfbmbZFiPGsPTrUK4tgjN/YWeSoeVSAIu54o0AFBF1eFSPBt6arakT7oFO7cGbZn
         CD/W4Idhye960o5oIZr08UiR6KYRuxGpQZxrhPBtdpLiBaRPphkkKck7z1xmfWU+Mj+/
         GEhQ==
X-Gm-Message-State: AB4q+uFHwSGKEk1etjf+gvDIJHdjok63mHVsKKSavmRj7qlT5KyWVuZc
	ictv0wMGQfQdizirFYEIUt/lq4obhoG2CnQ1S1TrLBJSbncls37dLiDm
X-Gm-Gg: AZFdTZfFpDq1lETKXyaSx4HzI/6AewK4UFj0Zdw6o+Rxk5pP0/3pVk/FIbnvbbbfy1v
	0PpYJviGmuB/T24RB2lvahAJQS5y9z3xWUcwjznc+Nmtm4LpGpoFNYJxKsQU5M7A5jOY9FeoEFz
	LtITkf/Neg1UlVSyyjfw+9TzeMprzdYihdks6gaNA6UalTEQs+hb/CTuAYymU1UxLOa8uz8U+4v
	1NYBavjpQ3gF7yTxjGZWK7DFTI4hCAZnQkCtDV4lYTEm6Bx2fFDGufFHcF3U2cFpl13AHP7cVlC
	6pHCUbL9r6g3Gt/beeipFIwhYZHgHInzg/yIkdH3++oNOaH69kIytDAaG7TjyomlaqI7PZW+50f
	2Zy3K2XL4LVWChiiryW2JL5Et/Ksf2NAJ1BkRdlsgf9jRMSfhScT+eDhTBcSQaS6n/GF2l8/rqO
	djIcA668y1Iz4pjgP4QW4M96VFTm0uvF9HY0R0CF/+cs4Nby69dyDrMOuCyLWkjhC7ScLLZXnAS
	sSoJeYR/r8BXNb5snh3pOF/MG4zfOzMCDrETfqhHWY/wvM6aSVFnqIOw8sjP1mKRZuOQHLADrJq
	TtdnIUMQ/1HaZ8J5ZsWPKwcpta4H5f2jSWMgGIDF82xcaGpgZ4RolZxLkv3LHsMp6FKXI8bBUgV
	yDZo0DzK+YlxHerzeAhwNwk/hQ1JNAJMl8ua/CFdoggKQXUxf1HB+0t6DjvOaZuP621UU27KLGp
	TD8Ne6GHI1CUTlKSw3JRPMI+iAbX6ojBgOHO1xKebJi2lK6xlThHbDzzaUCFMDKzcJE/7W8J8ps
	A7qFW+/9titSf79rN4RW+jQVTacT2hyDhHfd+INbnCAaBsI2IEr13qc7dNDjU2tqzk0f1pOwBYI
	LTf7CoiUhQ==
X-Received: by 2002:adf:e00d:0:20b0:4e9:23ed:9400 with SMTP id ffacd0b85a97d-4effb7a7022mr6284498f8f.6.1798002716787;
        Tue, 22 Dec 2026 21:11:56 -0800 (PST)
Received: from DESKTOP-CFF38A7 (ppp-94-67-74-170.home.otenet.gr. [94.67.74.170])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm10587120f8f.33.2026.12.22.21.11.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:11:55 -0800 (PST)
From: nullKratos <jorgeekratos@gmail.com>
To: bpf@vger.kernel.org
Cc: linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	bjorn@kernel.org,
	pulehui@huawei.com,
	shuah@kernel.org
Subject: [RFC PATCH bpf-next v2 1/6] bpf: Prepare page-aligned verifier instruction storage
Date: Wed, 23 Dec 2026 07:10:26 +0200
Message-ID: <d8a47c11939dbb18579e9ad183ccb04e608ce4c6.1798001241.git.jorgeekratos@gmail.com>
In-Reply-To: <cover.1798001241.git.jorgeekratos@gmail.com>
References: <cover.1798001241.git.jorgeekratos@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_211159_012790_AD14BA67 
X-CRM114-Status: GOOD (  26.89  )
X-Spam-Score: -1.1 (-)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The program header stays mutable while the verifier and JIT work. Put
the header at the end of one page to give the instructions separate
permissions. Keep the existing layout for classic filters.

Check the logical length and backing allocation before each edit. Batch
adjacent edits up to 16 KiB, including copies across page boundaries.
This bounds the time spent in the arm64 patching routine with interrupts
disabled. Track finalization in the header since a JIT function can lack
a program ID.

Keep the new layout disabled until the verifier and JIT paths are
converted.

Signed-off-by: nullKratos <jorgeekratos@gmail.com>
---
 include/linux/bpf.h          |   6 +-
 include/linux/bpf_verifier.h |  27 +++
 include/linux/filter.h       |  30 +++-
 kernel/bpf/core.c            | 327 +++++++++++++++++++++++++++++------
 kernel/bpf/fixups.c          |   3 +-
 5 files changed, 335 insertions(+), 58 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 9530379258f1c8fd491faa7abd7845d5247cf179..deca1e71563b119af56023d3f2445079ae98c69e 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -2108,7 +2108,8 @@ struct bpf_prog {
 				call_session_cookie:1, /* Do we call bpf_session_cookie() */
 				tstamp_type_access:1, /* Accessed __sk_buff->tstamp_type */
 				sleepable:1,	/* BPF program is sleepable */
-				percpu_state:1; /* Runs must not overlap on a CPU */
+				percpu_state:1, /* Runs must not overlap on a CPU */
+				insns_final:1;	/* No more verifier or JIT fixups */
 	enum bpf_prog_type	type;		/* Type of BPF program */
 	enum bpf_attach_type	expected_attach_type; /* For some prog types */
 	u32			len;		/* Number of filter blocks */
@@ -4529,6 +4530,9 @@ void bpf_arch_poke_desc_update(struct bpf_jit_poke_descriptor *poke,
 			       struct bpf_prog *new, struct bpf_prog *old);
 
 void *bpf_arch_text_copy(void *dst, void *src, size_t len);
+#ifdef CONFIG_BPF_PROG_INSN_RO
+int bpf_arch_copy_insns(void *dst, const void *src, size_t len);
+#endif
 int bpf_arch_text_invalidate(void *dst, size_t len);
 
 struct btf_id_set;
diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 7a59e737e0c08a94dec7035dc90250da092fd5aa..c8ad0261c8735764644100ec9707fbea590cf953 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1907,6 +1907,33 @@ int bpf_patch_list_build(const struct bpf_patch_list *pl, const struct bpf_prog
 void bpf_patch_image_free(struct bpf_patch_image *img);
 void bpf_patch_image_install(struct bpf_prog *prog, const struct bpf_patch_image *img);
 
+int __must_check bpf_prog_seal_insns(struct bpf_prog *prog);
+int __must_check bpf_prog_replace_insns(struct bpf_prog *prog, u32 off,
+					const struct bpf_insn *insns, u32 cnt);
+
+static inline int __must_check
+bpf_prog_replace_insn(struct bpf_prog *prog, u32 off, struct bpf_insn insn)
+{
+	return bpf_prog_replace_insns(prog, off, &insn, 1);
+}
+
+/* Keep pending edits separate from the instruction generator buffers. */
+struct bpf_insn_batch {
+	struct bpf_insn *insns;
+	u32 cap;
+	u32 start;
+	u32 cnt;
+};
+
+DEFINE_FREE(bpf_insn_batch, struct bpf_insn_batch, kvfree(_T.insns))
+
+int __must_check bpf_prog_flush_insns(struct bpf_prog *prog, struct bpf_insn_batch *batch);
+int __must_check bpf_prog_queue_insns(struct bpf_prog *prog, struct bpf_insn_batch *batch,
+				      u32 off, const struct bpf_insn *insns, u32 cnt);
+
+int __must_check bpf_prog_queue_imm64(struct bpf_prog *prog, struct bpf_insn_batch *batch,
+				      u32 off, u64 imm);
+
 /* single container for all structs
  * one verifier_env per bpf_check() call
  */
diff --git a/include/linux/filter.h b/include/linux/filter.h
index f98b21e904d92550f8b4b3b284d1241f324449c6..cd741f7c9f0a113b2ac0e21c026d56d030b7de2d 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -1376,9 +1376,18 @@ static inline unsigned int bpf_prog_size(unsigned int proglen)
 		   offsetof(struct bpf_prog, insns[proglen]));
 }
 
+/*
+ * Put the header at the end of the first page when the verifier needs
+ * separate permissions for insnsi. Keep bpf_prog_size() and the layout
+ * seen by the interpreter, JITs and socket memory accounting unchanged.
+ */
+#define BPF_PROG_HEADROOM \
+	(IS_ENABLED(CONFIG_BPF_PROG_INSN_RO) ? PAGE_SIZE - offsetof(struct bpf_prog, insnsi) : 0)
+
 /* The most insns that a program has room for: bpf_prog->pages counts its pages in 16 bits */
 #define BPF_PROG_MAX_LEN \
-	((U16_MAX * PAGE_SIZE - offsetof(struct bpf_prog, insnsi)) / sizeof(struct bpf_insn))
+	((U16_MAX * PAGE_SIZE - BPF_PROG_HEADROOM - offsetof(struct bpf_prog, insnsi)) / \
+	 sizeof(struct bpf_insn))
 
 bool bpf_prog_has_arena_insns(const struct bpf_prog *prog);
 
@@ -1450,10 +1459,27 @@ bpf_ctx_narrow_access_offset(u32 off, u32 size, u32 size_default)
 
 #define bpf_classic_proglen(fprog) (fprog->len * sizeof(fprog->filter[0]))
 
+/*
+ * Only BPF_PROG_LOAD and its derived programs use headroom. Classic
+ * filters and trampolines still start at the vmalloc base. The offset
+ * describes the allocation layout. The loader sets the instruction page
+ * permissions after importing the program.
+ */
+static inline unsigned int bpf_prog_headroom(const struct bpf_prog *prog)
+{
+	return IS_ENABLED(CONFIG_BPF_PROG_INSN_RO) ? offset_in_page(prog) : 0;
+}
+
 static inline int __must_check bpf_prog_lock_ro(struct bpf_prog *fp)
 {
+	/* A JIT subprogram need not have an ID of its own. */
+	if (bpf_prog_headroom(fp))
+		fp->insns_final = 1;
 #ifndef CONFIG_BPF_JIT_ALWAYS_ON
 	if (!fp->jited) {
+		/* Only the header page is still writable for verifier allocations. */
+		if (fp->insns_final)
+			return set_memory_ro((unsigned long)fp & PAGE_MASK, 1);
 		set_vm_flush_reset_perms(fp);
 		return set_memory_ro((unsigned long)fp, fp->pages);
 	}
@@ -1498,7 +1524,7 @@ int bpf_prog_alloc_jited_linfo(struct bpf_prog *prog);
 void bpf_prog_jit_attempt_done(struct bpf_prog *prog);
 
 struct bpf_prog *bpf_prog_alloc(unsigned int size, gfp_t gfp_extra_flags);
-struct bpf_prog *bpf_prog_alloc_no_stats(unsigned int size, gfp_t gfp_extra_flags);
+struct bpf_prog *bpf_prog_alloc_for_verifier(unsigned int size, gfp_t extra, bool stats);
 struct bpf_prog *bpf_prog_realloc(struct bpf_prog *fp_old, unsigned int size,
 				  gfp_t gfp_extra_flags);
 void __bpf_prog_free(struct bpf_prog *fp);
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index d7bebffbb9d28d663bc6428c5ac685ec2b81e2de..d9282998eb87953fccae9ca43d3ffc83eae093b8 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -103,26 +103,176 @@ enum page_size_enum {
 	__PAGE_SIZE = PAGE_SIZE
 };
 
-struct bpf_prog *bpf_prog_alloc_no_stats(unsigned int size, gfp_t gfp_extra_flags)
+static void *bpf_prog_base(const struct bpf_prog *prog)
 {
-	gfp_t gfp_flags = bpf_memcg_flags(GFP_KERNEL | __GFP_ZERO | gfp_extra_flags);
-	struct bpf_prog_aux *aux;
-	struct bpf_prog *fp;
+	return (void *)prog - bpf_prog_headroom(prog);
+}
 
-	size = round_up(size, __PAGE_SIZE);
-	/* fp->pages cannot count more */
-	if (size / PAGE_SIZE > U16_MAX)
-		return NULL;
-	fp = __vmalloc(size, gfp_flags);
-	if (fp == NULL)
-		return NULL;
+static u32 bpf_prog_pages(unsigned int size, unsigned int headroom)
+{
+	if (size > U16_MAX * PAGE_SIZE - headroom)
+		return 0;
+	return DIV_ROUND_UP(size + headroom, PAGE_SIZE);
+}
 
-	aux = kzalloc_obj(*aux, bpf_memcg_flags(GFP_KERNEL | gfp_extra_flags));
-	if (aux == NULL) {
-		vfree(fp);
-		return NULL;
+static bool bpf_prog_fits(const struct bpf_prog *prog, u32 len)
+{
+	size_t capacity = (size_t)prog->pages * PAGE_SIZE;
+	size_t prefix = bpf_prog_headroom(prog) + offsetof(struct bpf_prog, insnsi);
+
+	return capacity >= prefix && len <= (capacity - prefix) / sizeof(struct bpf_insn);
+}
+
+int bpf_prog_seal_insns(struct bpf_prog *prog)
+{
+#ifdef CONFIG_BPF_PROG_INSN_RO
+	struct vm_struct *area;
+
+	if (!PAGE_ALIGNED(prog->insnsi) || prog->pages < 2 || !bpf_prog_fits(prog, prog->len))
+		return -EINVAL;
+	area = find_vm_area(bpf_prog_base(prog));
+	if (!area || area->nr_pages != prog->pages)
+		return -EINVAL;
+
+	/* Even a failed permission change can update a prefix of the range. */
+	area->flags |= VM_FLUSH_RESET_PERMS;
+	return set_memory_ro((unsigned long)prog->insnsi, prog->pages - 1);
+#else
+	return 0;
+#endif
+}
+
+/* Limit time with interrupts disabled on arm64, independent of page size. */
+#define BPF_INSN_BATCH_SIZE (SZ_16K / sizeof(struct bpf_insn))
+
+#ifdef CONFIG_BPF_PROG_INSN_RO
+int __weak bpf_arch_copy_insns(void *dst, const void *src, size_t len)
+{
+	void *ret = bpf_arch_text_copy(dst, (void *)src, len);
+
+	if (IS_ERR(ret))
+		return PTR_ERR(ret);
+	return ret == dst ? 0 : -EFAULT;
+}
+
+static int bpf_prog_write_insns(struct bpf_insn *dst, const struct bpf_insn *src, u32 cnt)
+{
+	while (cnt) {
+		u32 n = min_t(u32, cnt, BPF_INSN_BATCH_SIZE);
+		size_t bytes = n * sizeof(*src);
+		int err;
+
+		/* Each architecture already handles crossings within a copy. */
+		err = bpf_arch_copy_insns(dst, src, bytes);
+		if (err)
+			return err;
+		if (memcmp(dst, src, bytes))
+			return -EFAULT;
+		dst += n;
+		src += n;
+		cnt -= n;
 	}
-	fp->pages = size / PAGE_SIZE;
+	return 0;
+}
+#endif
+
+/*
+ * Only for unpublished programs. The verifier may edit instructions,
+ * but the mapping it reads, and later hands to the JIT, stays read-only.
+ * Bound the copy by both the logical length and the backing allocation.
+ */
+int bpf_prog_replace_insns(struct bpf_prog *prog, u32 off,
+			   const struct bpf_insn *insns, u32 cnt)
+{
+	if (!bpf_prog_fits(prog, prog->len) || range_end_overflows(off, cnt, prog->len))
+		return -EINVAL;
+	if (!cnt)
+		return 0;
+
+#ifdef CONFIG_BPF_PROG_INSN_RO
+	if (bpf_prog_headroom(prog)) {
+		if (prog->insns_final)
+			return -EPERM;
+		return bpf_prog_write_insns(prog->insnsi + off, insns, cnt);
+	}
+#endif
+	memcpy(prog->insnsi + off, insns, cnt * sizeof(*insns));
+	return 0;
+}
+
+/*
+ * Batch a forward pass that consumes the result only after the last edit.
+ * Take gaps from the current image when extending the batch. A relocation
+ * between map loads may have already changed these instructions.
+ */
+int bpf_prog_flush_insns(struct bpf_prog *prog, struct bpf_insn_batch *batch)
+{
+	u32 cnt = batch->cnt;
+
+	if (!cnt)
+		return 0;
+	batch->cnt = 0;
+	return bpf_prog_replace_insns(prog, batch->start, batch->insns, cnt);
+}
+
+int bpf_prog_queue_insns(struct bpf_prog *prog, struct bpf_insn_batch *batch,
+			 u32 off, const struct bpf_insn *insns, u32 cnt)
+{
+	u32 end = batch->start + batch->cnt;
+	u32 gap = off - end;
+	int err;
+
+	if (!IS_ENABLED(CONFIG_BPF_PROG_INSN_RO))
+		return bpf_prog_replace_insns(prog, off, insns, cnt);
+	if (!bpf_prog_fits(prog, prog->len) || range_end_overflows(off, cnt, prog->len))
+		return -EINVAL;
+	if (!cnt)
+		return 0;
+	if (prog->insns_final)
+		return -EPERM;
+	if (!batch->insns) {
+		batch->cap = min_t(u32, prog->len, BPF_INSN_BATCH_SIZE);
+		batch->insns = kvmalloc_array(batch->cap, sizeof(*insns), BPF_VERIFIER_GFP);
+		if (!batch->insns)
+			return -ENOMEM;
+	}
+	if (cnt > batch->cap)
+		return -EINVAL;
+
+	if (!batch->cnt || off < end || off + cnt - batch->start > batch->cap) {
+		err = bpf_prog_flush_insns(prog, batch);
+		if (err)
+			return err;
+		batch->start = off;
+		gap = 0;
+	}
+	if (gap)
+		memcpy(batch->insns + batch->cnt, prog->insnsi + end, gap * sizeof(*insns));
+	memcpy(batch->insns + batch->cnt + gap, insns, cnt * sizeof(*insns));
+	batch->cnt += gap + cnt;
+	return 0;
+}
+
+int bpf_prog_queue_imm64(struct bpf_prog *prog, struct bpf_insn_batch *batch, u32 off, u64 imm)
+{
+	struct bpf_insn pair[2];
+
+	if (!bpf_prog_fits(prog, prog->len) || range_overflows(off, 2U, prog->len))
+		return -EINVAL;
+	memcpy(pair, prog->insnsi + off, sizeof(pair));
+	pair[0].imm = lower_32_bits(imm);
+	pair[1].imm = upper_32_bits(imm);
+	return bpf_prog_queue_insns(prog, batch, off, pair, ARRAY_SIZE(pair));
+}
+
+static struct bpf_prog *bpf_prog_init(struct bpf_prog *fp, u32 pages, gfp_t extra)
+{
+	struct bpf_prog_aux *aux;
+
+	aux = kzalloc_obj(*aux, bpf_memcg_flags(GFP_KERNEL | extra));
+	if (!aux)
+		return NULL;
+	fp->pages = pages;
 	fp->aux = aux;
 	fp->aux->main_prog_aux = aux;
 	fp->aux->prog = fp;
@@ -145,20 +295,40 @@ struct bpf_prog *bpf_prog_alloc_no_stats(unsigned int size, gfp_t gfp_extra_flag
 	return fp;
 }
 
-struct bpf_prog *bpf_prog_alloc(unsigned int size, gfp_t gfp_extra_flags)
+static struct bpf_prog *bpf_prog_alloc_mem(unsigned int size, gfp_t gfp_extra_flags,
+					   unsigned int headroom)
+{
+	gfp_t gfp_flags = bpf_memcg_flags(GFP_KERNEL | __GFP_ZERO | gfp_extra_flags);
+	u32 pages = bpf_prog_pages(size, headroom);
+	struct bpf_prog *fp;
+	void *base;
+
+	if (!pages)
+		return NULL;
+	base = __vmalloc(pages * PAGE_SIZE, gfp_flags);
+	if (!base)
+		return NULL;
+	fp = bpf_prog_init(base + headroom, pages, gfp_extra_flags);
+	if (!fp)
+		vfree(base);
+	return fp;
+}
+
+static struct bpf_prog *bpf_prog_alloc_stats(unsigned int size, gfp_t gfp_extra_flags,
+					     unsigned int headroom)
 {
 	gfp_t gfp_flags = bpf_memcg_flags(GFP_KERNEL | __GFP_ZERO | gfp_extra_flags);
 	struct bpf_prog *prog;
 	int cpu;
 
-	prog = bpf_prog_alloc_no_stats(size, gfp_extra_flags);
+	prog = bpf_prog_alloc_mem(size, gfp_extra_flags, headroom);
 	if (!prog)
 		return NULL;
 
 	prog->stats = alloc_percpu_gfp(struct bpf_prog_stats, gfp_flags);
 	if (!prog->stats) {
 		kfree(prog->aux);
-		vfree(prog);
+		vfree(bpf_prog_base(prog));
 		return NULL;
 	}
 
@@ -171,6 +341,19 @@ struct bpf_prog *bpf_prog_alloc(unsigned int size, gfp_t gfp_extra_flags)
 	return prog;
 }
 
+struct bpf_prog *bpf_prog_alloc(unsigned int size, gfp_t gfp_extra_flags)
+{
+	return bpf_prog_alloc_stats(size, gfp_extra_flags, 0);
+}
+
+struct bpf_prog *bpf_prog_alloc_for_verifier(unsigned int size, gfp_t extra, bool stats)
+{
+	BUILD_BUG_ON(offsetof(struct bpf_prog, insnsi) >= PAGE_SIZE);
+	if (stats)
+		return bpf_prog_alloc_stats(size, extra, BPF_PROG_HEADROOM);
+	return bpf_prog_alloc_mem(size, extra, BPF_PROG_HEADROOM);
+}
+
 int bpf_prog_alloc_jited_linfo(struct bpf_prog *prog)
 {
 	if (!prog->aux->nr_linfo || !prog->jit_requested)
@@ -253,35 +436,82 @@ void bpf_prog_fill_jited_linfo(struct bpf_prog *prog,
 			insn_to_jit_off[linfo[i].insn_off - insn_start - 1];
 }
 
+/*
+ * A new image starts with empty instruction pages. The old program owns
+ * its auxiliary data and statistics until all fallible work is complete.
+ */
+static struct bpf_prog *bpf_prog_new_image(const struct bpf_prog *old, u32 pages, gfp_t flags)
+{
+	struct bpf_prog *new;
+	void *base;
+	int err;
+
+	base = __vmalloc(pages * PAGE_SIZE, flags | __GFP_ZERO);
+	if (!base)
+		return ERR_PTR(-ENOMEM);
+	new = base + bpf_prog_headroom(old);
+	new->pages = pages;
+	if (!bpf_prog_headroom(old))
+		return new;
+	err = bpf_prog_seal_insns(new);
+	if (err) {
+		vfree(base);
+		return ERR_PTR(err);
+	}
+	return new;
+}
+
+static void bpf_prog_copy_header(struct bpf_prog *new, const struct bpf_prog *old)
+{
+	u16 pages = new->pages;
+
+	memcpy(new, old, offsetof(struct bpf_prog, insnsi));
+	new->pages = pages;
+}
+
+static struct bpf_prog *bpf_prog_copy(const struct bpf_prog *old, u32 pages, gfp_t flags)
+{
+	struct bpf_prog *new;
+
+	if (!bpf_prog_fits(old, old->len))
+		return NULL;
+	new = bpf_prog_new_image(old, pages, flags);
+	if (IS_ERR(new))
+		return NULL;
+	bpf_prog_copy_header(new, old);
+	if (bpf_prog_replace_insns(new, 0, old->insnsi, old->len)) {
+		vfree(bpf_prog_base(new));
+		return NULL;
+	}
+	return new;
+}
+
+static void bpf_prog_move(struct bpf_prog *old, struct bpf_prog *new, bool keep_old)
+{
+	new->aux->prog = new;
+	bpf_prog_dev_bound_moved(new);
+	if (keep_old)
+		return;
+	old->aux = NULL;
+	old->stats = NULL;
+	__bpf_prog_free(old);
+}
+
 struct bpf_prog *bpf_prog_realloc(struct bpf_prog *fp_old, unsigned int size,
 				  gfp_t gfp_extra_flags)
 {
 	gfp_t gfp_flags = bpf_memcg_flags(GFP_KERNEL | __GFP_ZERO | gfp_extra_flags);
+	u32 pages = bpf_prog_pages(size, bpf_prog_headroom(fp_old));
 	struct bpf_prog *fp;
-	u32 pages;
 
-	size = round_up(size, PAGE_SIZE);
-	pages = size / PAGE_SIZE;
+	if (!pages)
+		return NULL;
 	if (pages <= fp_old->pages)
 		return fp_old;
-	/* fp->pages cannot count more */
-	if (pages > U16_MAX)
-		return NULL;
 
-	fp = __vmalloc(size, gfp_flags);
-	if (fp) {
-		memcpy(fp, fp_old, fp_old->pages * PAGE_SIZE);
-		fp->pages = pages;
-		fp->aux->prog = fp;
-		bpf_prog_dev_bound_moved(fp);
-
-		/* We keep fp->aux from fp_old around in the new
-		 * reallocated structure.
-		 */
-		fp_old->aux = NULL;
-		fp_old->stats = NULL;
-		__bpf_prog_free(fp_old);
-	}
+	fp = bpf_prog_copy(fp_old, pages, gfp_flags);
+	if (fp)
+		bpf_prog_move(fp_old, fp, false);
 
 	return fp;
 }
@@ -298,7 +528,7 @@ void __bpf_prog_free(struct bpf_prog *fp)
 		kfree(fp->aux);
 	}
 	free_percpu(fp->stats);
-	vfree(fp);
+	vfree(bpf_prog_base(fp));
 }
 
 int bpf_prog_calc_tag(struct bpf_prog *fp)
@@ -1879,18 +2109,9 @@ static struct bpf_prog *bpf_prog_clone_create(struct bpf_prog *fp_other,
 					      gfp_t gfp_extra_flags)
 {
 	gfp_t gfp_flags = GFP_KERNEL | __GFP_ZERO | gfp_extra_flags;
-	struct bpf_prog *fp;
-
-	fp = __vmalloc(fp_other->pages * PAGE_SIZE, gfp_flags);
-	if (fp != NULL) {
-		/* aux->prog still points to the fp_other one, so
-		 * when promoting the clone to the real program,
-		 * this still needs to be adapted.
-		 */
-		memcpy(fp, fp_other, fp_other->pages * PAGE_SIZE);
-	}
 
-	return fp;
+	/* aux->prog still names the original until the clone is promoted. */
+	return bpf_prog_copy(fp_other, fp_other->pages, gfp_flags);
 }
 
 static void bpf_prog_clone_free(struct bpf_prog *fp)
@@ -1898,9 +2119,7 @@ static void bpf_prog_clone_free(struct bpf_prog *fp)
 	/* aux was stolen by the other clone, so we cannot free
 	 * it from this path! It will be freed eventually by the
 	 * other program on release.
-	 *
-	 * At this point, we don't need a deferred release since
-	 * clone is guaranteed to not be locked.
+	 * The vmalloc area owns any permission reset on release.
 	 */
 	fp->aux = NULL;
 	fp->stats = NULL;
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index e8bfd89b17d2a12326043baa7eea307337d47fe0..77b157e63d9aa4d6e3533f35bb9a0f0ab9f04522 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -2295,7 +2295,8 @@ static int jit_subprogs(struct bpf_verifier_env *env)
 		 * subprogs don't have IDs and not reachable via prog_get_next_id
 		 * func[i]->stats will never be accessed and stays NULL
 		 */
-		func[i] = bpf_prog_alloc_no_stats(bpf_prog_size(len), GFP_USER | BPF_GFP_MAYFAIL);
+		func[i] = bpf_prog_alloc_for_verifier(bpf_prog_size(len),
+						      GFP_USER | BPF_GFP_MAYFAIL, false);
 		if (!func[i])
 			goto out_free;
 		memcpy(func[i]->insnsi, &prog->insnsi[subprog_start],

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
