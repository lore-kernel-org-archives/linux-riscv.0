Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F2F606A332
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 09:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A2pF1VIP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=f+7wdwHw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bDDRfpUJ2fAtcU/v/TkO9t798PAHn3Dlj0m1cEcpi4Y=; b=A2pF1VIPP0BALSEILtjQFpGpTo
	LKKVNyjjd1wvJAc6DDii+0Vm+EaM0XZMEA0fYKWjjF20dBVPLgUQohTWw6/iG9jvx7AGoBnly8+ar
	+/f3MG+DVFVtchjlLqcOLme4YeoG9rYrOn9seZZvTRepiQLjgdnlMd3rEBngiJsQzNPmEYfVceM+I
	pL9P+uNJ0aFTLKRCTb3JVlGDiNmmFgSTBW+hXEZgdMGW/t7OdpDB08rIDmHh85RFujt4ivTL8wltN
	EwIryM/cXkVcXZ7a2OGweLXikIx7FAasKg0HK8Aoc8gUp4ye79C8hQLukb57oY/eTg/ocvwk0T7Qw
	ZRRdTNlA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPA3-0000000HG00-0GL5;
	Fri, 04 Dec 2026 09:00:59 +0000
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZP9f-0000000HFvD-0YEP
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 09:00:51 +0000
Received: by mail-pl1-x62e.google.com with SMTP id d9443c01a7336-2f0621eec70so4395355ad.2
        for <linux-riscv@lists.infradead.org>; Fri, 04 Dec 2026 01:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374834; x=1796979634; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ggTJGW3/TUj92IyeJjqfq7PkEtiN2u/kYyfMnqY6+oQ=;
        b=f+7wdwHwKjwiWX6cDDtb12kpfCWMN/SI4jt7OU0JJ8J8v60nWjD6/iFYEC0ZbEUwCc
         +95oX215BJUR32Sh3YnQVK+iPNLQf8ZZx53Yduf2gos3qHMiPGY2n4SEa1jYn5FlCS9q
         jTzgkxIKnkIkaf5RfuE4kwTPjJbL1lHcqki+gPPXdCRifGS2BdEy/JssXgEafJPedOAZ
         iDyfShw6i0AKLo3h1Qtdf8SHk7abUSETsmWOl9hUoFQ3Ph9WRnGJtToYHa5dK1w8AgRu
         p6RW9jrm2783OtWxtmmvrlcbnhOEwNNL1oHF9k8Bup33cs2flGUalvMTpCbAeREp8CXE
         rIDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374834; x=1796979634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ggTJGW3/TUj92IyeJjqfq7PkEtiN2u/kYyfMnqY6+oQ=;
        b=QXbolqlD4tvJmQWb40KVDtdTmqn8u/tHCYJ31fKm+gAG7jbHFnGFU25At4c04sSyfO
         W5YBttkqGfHcIOOseJR7rv/3LtWoKIL4y/0+RyBDcSbvgwKbo/E98O9h0VdH1wo2MpQW
         M3gquP4iqSWeqss9BljfvkJpUeu0LtgE2uEhmXojvENYj5ZfoCTAK6bOR9yyZEWK0T1w
         Tmdd+4sWKTQPrwVyWFW/+vwAY5Blff7rtPylLnaAqVWMHYpIgublBfKHZpuLAb6TbZYc
         3EfSN+My3xsIfQzODDg84yw3F5PhC0QwCZwk8WbnxKKAA1n603SlMfkVOjxYnD87gKd4
         C4FA==
X-Forwarded-Encrypted: i=1; AL+hErF7/yJi/Iv6yD/fdKH5GhVd7WkHCu/3KpIyGzA9ZtELQvFkAHcJ17Pus3G5g/tCP0FYNXQRblGdsBWv1A==@lists.infradead.org
X-Gm-Message-State: APuU4Z+9y1hv8tFHEwrjwWhX1UPelyimLeCdi0W4y2ZzUMETJIRlhNDy
	Kj3/2d/CCuZIsdDtkqF/zPpFsCs82VS0MkESnzUEK016B4wBDfganHzZAJAPV2ODkNg=
X-Gm-Gg: AZFdTZdif8rLT6N4U/9pQnzrMSTbz2Q4JNEfSp35NGVWRAYtTNCNrOA/n5ld9DH/3lN
	sjsxwdD07fbNmpEOVq7Qarx5ZQNMYEogPLhyFMpD6eVQlnePGlM+4labUlaYfsFKwcdDv2m8mrr
	1QPUVVMhO2KO/WhXzusmI4Sa+dsXdwI2AlAX/HRE2e1q3ozq5we6fWJ+BBL2MGcqMCx1X016ljo
	HjuTstr26Vjaztf4Hk4RDZlhfoBv6Q+QiUxJ5n5AcVVfItLhpNwfL7NmN47hoBVHkRdOvN0Z6ZA
	s7Htgog46dcH+cuH9vBOL6n1+UADwbXVkvUGnS5u7pY9yJqMNeURCTzPIQy608Cr/X50Yq9GF0d
	QS5nQWcnzkpnZINpL+THK+BRYBE6LCKX76JndRTmkluA4kQQXja/BbNpZ+LhuT9FaU1ph9A84M8
	FjuL3WJE8Tjp5ItDrHJbCeOL3aDTHnz//23NpkNVad7SODnQltTdR6W9rzQveHTnaQEstShIwrr
	IKIgQ1AP3+FawvpKBJEI/9nCm5kozd9pILi0xTHSf+pnVZ47C0tTZ5zlebaDAW83uP7Kwgn+Lh0
	ngiGihNaLY53QnZEaVZxSF9u4S9dkfz6iGoKNZV9fraqv5fpUjlAhJnftoNkSO6SYmw=
X-Received: by 2002:a17:90b:4c88:b0:3a6:e901:e79b with SMTP id 98e67ed59e1d1-3b5e0649952mr1240358a91.15.1796374834168;
        Fri, 04 Dec 2026 01:00:34 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.00.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:00:33 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	dennis@kernel.org,
	tj@kernel.org,
	cl@gentwo.org,
	oleg@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bjorn@kernel.org,
	pulehui@huawei.com,
	puranjay@kernel.org,
	broonie@kernel.org,
	cuiyunhui@bytedance.com,
	dave@stgolabs.net,
	david.laight.linux@gmail.com,
	jszhang@kernel.org,
	tglx@kernel.org,
	conor.dooley@microchip.com,
	thuth@redhat.com,
	ajones@ventanamicro.com,
	ben.dooks@codethink.co.uk,
	rkrcmar@ventanamicro.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	debug@rivosinc.com,
	seanwascoding@gmail.com,
	andybnac@gmail.com,
	menglong8.dong@gmail.com,
	cyrilbur@tenstorrent.com,
	wangruikang@iscas.ac.cn,
	atishp@rivosinc.com,
	apatel@ventanamicro.com,
	arnd@arndb.de,
	nathan@kernel.org,
	nick.desaulniers+lkml@gmail.com,
	morbo@google.com,
	justinstitt@google.com,
	qingfang.deng@siflower.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-arch@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH v12 03/10] riscv: add common helpers for preemptible this_cpu operations
Date: Fri,  4 Dec 2026 16:58:51 +0800
Message-Id: <20261204085859.42277-4-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261204085859.42277-1-cuiyunhui@bytedance.com>
References: <20261204085859.42277-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_010048_140840_E91338F5 
X-CRM114-Status: GOOD (  10.78  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Void RMW and add-return operations need the same atomic updates, while
exchange operations can share the AMO execution. Provide common
helpers for these paths to avoid separate implementations of the
same address handling and atomic instructions.

Link: https://lore.kernel.org/r/20261112120928.24145d44@pumpkin
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 131 ++++++++++++++++++++++++++++++++
 1 file changed, 131 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 4d88c6830a7e5..6fc4cfd6b679e 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -4,12 +4,15 @@
 #define __ASM_PERCPU_H
 
 #include <linux/bits.h>
+#include <linux/compiler.h>
 #include <linux/stringify.h>
 #include <linux/thread_info.h>
 
 #include <asm/asm.h>
+#include <asm/cpufeature-macros.h>
 #include <asm/current.h>
 #include <asm/gpr-num.h>
+#include <asm/hwcap.h>
 
 #ifdef CONFIG_SMP
 #define __my_cpu_offset (((struct thread_info *)current)->pcpu_offset)
@@ -57,6 +60,134 @@
 #define __PCPU_GPRS_END(gprs)						\
 	"sh zero, %[" __stringify(gprs) "]\n"
 
+#define __PCPU_OP_CONTEXT()						\
+	struct thread_info *__ti = (struct thread_info *)current;	\
+	unsigned long __off, __addr
+
+#define PERCPU_8_16_GET_SHIFT(pcp)					\
+	(((__force unsigned long)(pcp) & 0x3) * BITS_PER_BYTE)
+#define PERCPU_8_16_GET_MASK(sz)	GENMASK((sz) - 1, 0)
+#define PERCPU_8_16_GET_PCP32(pcp)					\
+	((void __percpu *)((__force unsigned long)(pcp) & ~0x3UL))
+
+#ifdef CONFIG_AS_HAS_OPTION_ARCH
+#define __PCPU_AMO_OPTION(isa)					\
+	".option push\n"					\
+	".option arch, +" isa "\n"
+#define __PCPU_AMO_OPTION_END					\
+	".option pop\n"
+#else
+#define __PCPU_AMO_OPTION(isa)
+#define __PCPU_AMO_OPTION_END
+#endif
+
+/*
+ * Keep address generation and the AMO in one recoverable region. A real
+ * output register is required even when the caller discards the old value,
+ * to favor execution near the CPU for CPU-local data.
+ */
+#define __PERCPU_AMO(insn, isa, ret_arg, pcp_arg, val_arg)		\
+do {									\
+	__PCPU_OP_CONTEXT();						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)		\
+		__PCPU_AMO_OPTION(isa)					\
+		insn " %[ret], %[val], 0(%[addr])\n"			\
+		__PCPU_AMO_OPTION_END				\
+		__PCPU_GPRS_END(gprs)					\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [ret] "=&r" (ret_arg)					\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp_arg), [val] "r" (val_arg)		\
+		: "memory");						\
+									\
+} while (0)
+
+/* Generate RMW helpers returning the new value; void interfaces discard it. */
+#define __PERCPU_AMO_OP_CASE(name, sz, sfx, op)				\
+static __always_inline unsigned long					\
+__percpu_##name##_amo_case_##sz(void __percpu *pcp, unsigned long val)	\
+{									\
+	u##sz tmp;							\
+									\
+	__PERCPU_AMO("amo" #name #sfx, "a", tmp, pcp, (u##sz)val);	\
+									\
+	tmp = tmp op val;						\
+	return tmp;							\
+}
+
+#define __PERCPU_8_16_OP_CASE(name, sz, sfx, op)			\
+static __always_inline unsigned long					\
+__percpu_##name##_amo_case_##sz(void __percpu *pcp, unsigned long val)	\
+{									\
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZABHA) &&			\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA)) {	\
+		u##sz tmp;						\
+									\
+		__PERCPU_AMO("amo" #name #sfx, "zabha",			\
+			     tmp, pcp, (u##sz)val);			\
+									\
+		tmp = tmp op val;					\
+		return tmp;						\
+	}								\
+									\
+	__PCPU_OP_CONTEXT();						\
+	const u32 field_mask = PERCPU_8_16_GET_MASK(sz);		\
+	const unsigned long shift = PERCPU_8_16_GET_SHIFT(pcp);		\
+	const u32 mask = field_mask << shift;				\
+	const u32 val_trunc = val & field_mask;				\
+	void __percpu *pcp32 = PERCPU_8_16_GET_PCP32(pcp);		\
+	u32 old, new, field;						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)		\
+		"0: lr.w %[old], 0(%[addr])\n"				\
+		"and %[field], %[old], %[mask]\n"			\
+		"srl %[field], %[field], %[shift]\n"			\
+		#name " %[field], %[field], %[val]\n"			\
+		"and %[field], %[field], %[field_mask]\n"		\
+		"sll %[field], %[field], %[shift]\n"			\
+		"and %[new], %[old], %[inv_mask]\n"			\
+		"or %[new], %[new], %[field]\n"				\
+		"sc.w %[new], %[new], 0(%[addr])\n"			\
+		"bnez %[new], 0b\n"					\
+		__PCPU_GPRS_END(gprs)					\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [old] "=&r" (old), [new] "=&r" (new),			\
+		  [field] "=&r" (field)					\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp32), [mask] "r" (mask),			\
+		  [shift] "r" (shift), [val] "r" (val_trunc),		\
+		  [field_mask] "r" (field_mask),			\
+		  [inv_mask] "r" (~mask)				\
+		: "memory");						\
+									\
+	return (u##sz)(field >> shift);					\
+}
+
+#define _pcp_wrap(op, pcp, ...)						\
+({									\
+	(void)op(&(pcp), __VA_ARGS__);					\
+})
+
+#define _pcp_wrap_return(op, pcp, args...)				\
+({									\
+	__auto_type __pcp_ptr = &(pcp);					\
+									\
+	(__force TYPEOF_UNQUAL(*__pcp_ptr))op(__pcp_ptr, ##args);	\
+})
+
+#undef __PERCPU_AMO
+#undef __PERCPU_AMO_OP_CASE
+#undef __PCPU_AMO_OPTION
+#undef __PCPU_AMO_OPTION_END
+#undef __PERCPU_8_16_OP_CASE
+#undef PERCPU_8_16_GET_SHIFT
+#undef PERCPU_8_16_GET_MASK
+#undef PERCPU_8_16_GET_PCP32
+#undef __PCPU_OP_CONTEXT
+
 #endif /* CONFIG_SMP */
 
 #include <asm-generic/percpu.h>
-- 
2.39.5


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
