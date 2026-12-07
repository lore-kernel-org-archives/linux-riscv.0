Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D3EC606A335
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 02:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3oGkW4ke;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=USjBjF0C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wEMXVyXwJUIVeKnzZQpiqWjaPG61QtoerV3aFCGa9EE=; b=3oGkW4keA2BDRImkBenmv7oChz
	XLY3KlBkMVJ7poWQ99TVDXCvnjy5qARVqWLjXL1kTGxNmrNT5+dBLZsGpCoPTGVoJIOOWeLldQ7Io
	Hqj++qihyYJRNKmNnfBMvXxlqjrN7Brr13SULW/KiJsTyi1tRPyLQXTDovjkjpTiHF9w1CmoanXx6
	z97P4axmCGzdQGfkQ3HirxC7fIqsDYVAgtbzrtNZri9yzBqRzmrb8VHVDxkrHcOan8dFoWaMjyWN6
	URM8Pkl/qv3mZ7NZjYi4AsCwfGaA4jRZ0gPOImvvSce+he0PoJYDhl6V1NJ33+ufKy+vJT+MB4QjO
	kKIKtpyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOcb-00000004RIR-3pYe;
	Mon, 07 Dec 2026 02:38:33 +0000
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOcZ-00000004REd-1nc0
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 02:38:33 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-385d8a00598so3998686eec.1
        for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 18:38:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611110; x=1797215910; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Y+F84IGlLam0LTDBzidwp2YkebC6vlGllXq+SjLHolM=;
        b=USjBjF0CV262MujWH4JFYRO1CjCvalBXkOtyz6frmRXBLKHhjZ0RvkTd9Rx3dWBn/A
         0e4JwL5Sc3dOpwpib9VmJIi7cfNYqRR19jFyDybcvMB+jZG9MPpHydmGf3K651Il4xhQ
         llq6sPkWy/qP5f1PPpYjcEKigvuTqCLwKJQ2Uvri3fwnMUul7pJVY4AkqcexY8sAXzlG
         UpkcYyZV2AYnXI6vUR/2gTLX1+GVTKRE4ecpOfYqE/iq42be+PxSj5uaPaYPTrEKaFR2
         K+JdnnfusgqpEDHoF1oh2MDyy5w30ORzGclNR1mfA9yRmUmAySCRCqERwGEy5lInRElW
         y/7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611110; x=1797215910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Y+F84IGlLam0LTDBzidwp2YkebC6vlGllXq+SjLHolM=;
        b=dLeHP+Nr63ZI2hfVtc3OmnE3MIEJ4uzP3Ep60s/D6oEKrBhoeI4jYujSoKeljoTAYh
         zgb8omcO8aV0z4G5r602WVkrZAKKGQalnLAikwjvygvO5DFupbEs0ZCW17zUolg7RX4E
         G7ExHdiwff30uMWXukumPCQ1HELtTy5aWOgCEkS8BpCAECloo4IG/3dQQ77zxtcveiZA
         U59uc4GWUWzcLEZ0mTBLtKSujQVRJDkvNzBv8MJU1y35VR5adHxdUckOWsfQ/s1Be+lF
         RpEkRPmhAUoOzu+XimG93wad8LnyVEHYyU71sYLeoU+UXbzTRPHS33g8E0wCZp+UwHOZ
         3YWg==
X-Forwarded-Encrypted: i=1; AL+hErGiUQf6XVS4VwbVdp1ZGi8prdLXdOLpL5Xl2rB1Qz8jYHUvNeLxd5pEtRrie4RJzibZzMffa4pytbjB6Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uGElOc5AgxPfTYypuKQ+QHXR6J81ikK5EO50BneXKCn5kbO8RSk
	Ew8581MF1NoAaq87vZb8+0ccBq4u3EGK3f6sbP9/BlFjB73+IpKMzPoXCr2AV2IAjW4=
X-Gm-Gg: AZFdTZefOfoLoMQFdqjOsnvV0uKFta/caBkrYFeY8tYs2q9rtg8d2B5bkRLOFuFWM0D
	mLDLxXKxadvT51Te5OxfXeLeQHy/tTV3eLwCtlwxS/JeWf6e2GLXJQjepcYOo+7sE6HO8y34ePG
	byuC8A9zTa7nSkZQzihJUgndazFjUcI4dvFpERGZS91GffysRSBua1dl4xZFQBe+UZp8GSytYHM
	X066nYDbXFeIA13Cb2QHCougVRbsy/M9FtHuAU6IC8UVDenPG3QymGw2K+0HZSe2dktqy9Gb61T
	wrrrgOlzz8pppwfpRC3qjYJr2a8GefebqW5IIi30sNKvMUwAF9pM53seT6slNxN2Vd+Uzq8aehN
	SEavIFHvapnYplSxWwlAUbJKpFFJROwXeheEx56xE3I5amkdagGBKi/CCtq/aw2HUuNJdwAtvK3
	IeZoFMTyA/QHuX25mZkkc7h9iE8uegb6F32cweawYGJ/cX8J//S1NZ0tgQWP6MwLxrdjTEewh1G
	brDD8kq4xuyRdRSh+6MklAHFXo3VJCdeqMMRQieRVptKdQcZNiJtyioWReCQfuIul+evsF+mLzX
	pyFwad9b0L/vHWaT9T3USIEYFILFeUswRWJ1bj4zThfBpl/MluEEST0w7sU5GSainds+
X-Received: by 2002:a05:693c:41d3:20b0:386:aa60:d560 with SMTP id 5a478bee46e88-38752139c2bmr9999566eec.8.1796611109899;
        Sun, 06 Dec 2026 18:38:29 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.38.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:38:29 -0800 (PST)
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
Subject: [PATCH v13 03/10] riscv: add common helpers for preemptible this_cpu operations
Date: Mon,  7 Dec 2026 10:35:46 +0800
Message-Id: <20261207023553.4591-4-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-1-cuiyunhui@bytedance.com>
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_183831_480257_4E45E00A 
X-CRM114-Status: GOOD (  10.59  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 arch/riscv/include/asm/percpu.h | 134 ++++++++++++++++++++++++++++++++
 1 file changed, 134 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 008533fba57ff..5f5ea62566350 100644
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
@@ -57,6 +60,137 @@
 #define __PCPU_GPRS_END(gprs)						\
 	REG_S " zero, %[" __stringify(gprs) "]\n"
 
+#define __PCPU_OP_CONTEXT()						\
+	struct thread_info *__ti = (struct thread_info *)current;	\
+	unsigned long __off, __addr
+
+#define __PCPU_8_16_LRSC_CONTEXT(sz, pcp, mask_type)			\
+	const unsigned long __pcpu_addr = (__force unsigned long)(pcp);	\
+	const unsigned long shift = (__pcpu_addr & 0x3) * BITS_PER_BYTE;\
+	const mask_type field_mask = GENMASK((sz) - 1, 0),		\
+			mask = field_mask << shift;			\
+	void __percpu *pcp32 = (void __percpu *)(__pcpu_addr & ~0x3UL)
+
+#ifdef CONFIG_AS_HAS_OPTION_ARCH
+#define __PCPU_AMO_OPTION(isa)					\
+	".option arch, +" isa "\n"
+#else
+#define __PCPU_AMO_OPTION(isa)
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
+		".option push\n"					\
+		__PCPU_AMO_OPTION(isa)					\
+		insn " %[ret], %[val], 0(%[addr])\n"			\
+		".option pop\n"					\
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
+/* The body begins with LR and may branch to 1 to skip SC. */
+#define __PERCPU_8_16_LRSC(body, ret_arg, tmp_arg, pcp_arg, ...)	\
+do {									\
+	__PCPU_OP_CONTEXT();						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr,		\
+					pcpu_offset)			\
+		"0:\n"							\
+		body							\
+		"sc.w %[tmp], %[tmp], 0(%[addr])\n"			\
+		"bnez %[tmp], 0b\n"					\
+		"1:\n"							\
+		__PCPU_GPRS_END(gprs)					\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [ret] "=&r" (ret_arg), [tmp] "=&r" (tmp_arg)		\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp_arg), __VA_ARGS__			\
+		: "memory");						\
+} while (0)
+
+/* Generate RMW helpers returning the new value; void interfaces discard it. */
+#define __PERCPU_AMO_OP_CASE(name, sz, sfx, op)				\
+static __always_inline unsigned long					\
+__percpu_##name##_case_##sz(void __percpu *pcp, unsigned long val)	\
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
+__percpu_##name##_case_##sz(void __percpu *pcp, unsigned long val)	\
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
+	__PCPU_8_16_LRSC_CONTEXT(sz, pcp, u32);				\
+	const u32 val_trunc = val & field_mask;				\
+	u32 field, tmp;							\
+									\
+	__PERCPU_8_16_LRSC("lr.w %[tmp], 0(%[addr])\n"			\
+		"and %[ret], %[tmp], %[mask]\n"				\
+		"srl %[ret], %[ret], %[shift]\n"			\
+		#name " %[ret], %[ret], %[val]\n"			\
+		"and %[ret], %[ret], %[field_mask]\n"			\
+		"sll %[ret], %[ret], %[shift]\n"			\
+		"and %[tmp], %[tmp], %[inv_mask]\n"			\
+		"or %[tmp], %[tmp], %[ret]\n",				\
+		field, tmp, pcp32,					\
+		[mask] "r" (mask), [shift] "r" (shift),			\
+		[val] "r" (val_trunc), [field_mask] "r" (field_mask),	\
+		[inv_mask] "r" (~mask));				\
+									\
+	return (u##sz)(field >> shift);					\
+}
+
+#define _pcp_wrap(op, pcp, val)						\
+({									\
+	(void)op(&(pcp), (__force unsigned long)(val));			\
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
+#undef __PERCPU_8_16_OP_CASE
+#undef __PCPU_8_16_LRSC_CONTEXT
+#undef __PCPU_OP_CONTEXT
+#undef __PERCPU_8_16_LRSC
+
 #endif /* CONFIG_SMP */
 
 #include <asm-generic/percpu.h>
-- 
2.39.5


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
