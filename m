Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC67E606A31A
	for <linux-riscv@archiver.kernel.org>; Fri, 25 Dec 2026 04:53:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q/YojEtT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=gjqSFC7J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dhsERpVBDxU5+PhJNNg/iEAoW97Vuww9VLFMGXbUva8=; b=Q/YojEtTXPHPqxVBCma1c9KdBQ
	viuqgEnbGQNPV17RpA9ChcG7HvbfMnuWH0lI+5fllP+GmQUsVJ+EKYAoVJlPJcq09wtk7tHBuaTY5
	iDQsrT2qx7mJ0lTGOP0OeYItFqRzKkbeQ0msEQwcUlEuIL69s2qtrjnZc89x+Z6vji3ia3lCLB1tk
	pN7NgWTHejzYPERfiMVHCh0mYKKHMMIErxGORHgx2asjHBwmLJdW3bQT67QRdvNK8o0JIkgFSlpeU
	5ovKFlE5eLyWT27z6dEOLfYb7IvnrtCwmwXxWi30rVk0Vbn47fpJwvaA5tp8nWTR+xS5QHH4vhRZ4
	3boKSWqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgxJA-0000000G198-27JO;
	Fri, 25 Dec 2026 04:53:36 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgxJ5-0000000G17f-3Rcf
	for linux-riscv@lists.infradead.org;
	Fri, 25 Dec 2026 04:53:34 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-38ab58f2d41so7600472eec.0
        for <linux-riscv@lists.infradead.org>; Thu, 24 Dec 2026 20:53:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798174411; x=1798779211; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pg0P+pG1Mgne0jbLPrff4Horek+mIFwWP5P34utVIvg=;
        b=gjqSFC7JS0lLOXPbI8l7A4Ts02mCGibHiihGICfprX0JBhTWjE7mpYR7QrvoGnfRgn
         K/JsaEzYnrfkXN6jbftJhj62ZUrKjl2bvo/kc+DhLU/oKZhSHqvUcpIGW3dWuRQlqcUG
         zQrIO8eNHJ5XayQbi7VMHVyOi+4mtrctDtHH0GFd/UwRtmyDg0S/ihDZY5/AQ4LM4Obi
         FTNyKvDiDD8GOjlicu55huRQSqBcSm3P5ZSsAZHS/HlOnUUpyrPUNEQfciXs8gBnc/lA
         J5yUpdYAtybLxAEwR0kRXnPYqMcvhIMufw1GCoh1GVwRI7ewlMBbYjs2yeumymAVwY6O
         E5FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798174411; x=1798779211;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pg0P+pG1Mgne0jbLPrff4Horek+mIFwWP5P34utVIvg=;
        b=ECtb7+4D132WP4vzxdM/BzHYw5Kc9wIVWch68RssSEU+fANIk0NCHHaCnFNryTNedk
         +xFDLXv1o8ld/F1z2bdSGQ3kVGsO/38AjaFZh+zvl6e+nVSs+xu9GWWExnDuCorRP825
         UEBYGfkx4zSCuwYElyJdSkScs1qR4OZuwrCYBEtobTW61ttlv0rSN0NBI1tF/D8bcxCy
         nsNcP0G1g0Joc9U1iLACkhp/TblprOex6ZZZQghRX/jCYaqkTT8KCNhk41E2oroNr5cB
         Q2gCnWrEEYcEv39fFJGAGWX8UtwAIFyyvtgImk4+1eE6H++GSPnXcOKHsQV/q7ZHNBPP
         0m3w==
X-Forwarded-Encrypted: i=1; AL+hErGRfXLf7dfYXEHi5WBM5d8YnGruVjm+8SVz2XX2O7iJHRGeP1APovfYarc2abLnV7BDhbRX34W6ZohDew==@lists.infradead.org
X-Gm-Message-State: AB4q+uG+bUWnQliOMHFlbKl8gHnfrWuC5oJxeaveVg1gt7PbAJd5KSSM
	Tf1m0BMP3hetpZbsKD1OKyWocZN9aquxSzQ+3w3aGS6+xjJQCcLLNdYefFgynt/lKsD0mCPHIVo
	sNsDJm/WpFw==
X-Gm-Gg: AZFdTZfRgs3U6y+wkWa7RcwEmToea2GRS7ytWcdGVr5wsVmQ4N6u/DW65C8WIF2fcDg
	Rzz11O9HbB+8O1b/Vp8Ce+36tFFmr5hOPlzqBqgv+AqQhSRlG7BBMmyGbLljugOkVUUTDoiroC+
	5TwzRhmfx8KAdxITcKMUwU/4bP+1b5Bg1k7bQAbP+jXbDTTxKFAxEzOHa1lbRO6kDT69QqVvDKS
	X+tdSdoSoj8WM2uL1YLUQKGGBcQ38kMCKlz4BkVxxC5LASsETmK550Fv7Xbvj0kSql/hjOHlWz3
	w0HJP9yQC1B6zHAZESK8905yVvWf2YS3usWb2c63edOY7iTpUi+D5tYNq3yan+cJU6luWrrAFZf
	a6mSM9NzTYTla8L6y/bNdVLlmfw6a9crg4eTcthpj9qU+MOkfRTjv7qhnPmvPeUlgQHyOVYZZok
	c0tXSvruOofTm7EBwnhlS4J388bjBgE5gvDra8wMGCao2L0jqFklLKZVwVZCElGQFeXhUM2lldN
	q/20ZWYtR/N9YBn16McxFYfRfV3BHYzjdo09fAaeReX8otMKQdWKSVwIhOpI81pVHzlZ2yX+bDa
	XKUQSENjREPZEUUIaYOMBPl1XCpgViSu53ZwlMkhzGdN6Xjga6vx7SA1UJRH7+5OBkJCBgT6fji
	0drUdcDQB88IEAlw3N9/IepmKVMWQ6cgD+tg=
X-Received: by 2002:a05:7301:2f85:b0:38a:abc3:9e67 with SMTP id 5a478bee46e88-38b27967bf8mr16228885eec.27.1798174410899;
        Thu, 24 Dec 2026 20:53:30 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm56322467eec.17.2026.12.24.20.53.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 20:53:30 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu
Cc: alex@ghiti.fr,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [PATCH 2/4] riscv: lib: Implement memcmp() in RV64 assembly
Date: Fri, 25 Dec 2026 12:53:07 +0800
Message-Id: <20261225045309.91635-3-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261225045309.91635-1-cuiyunhui@bytedance.com>
References: <20261225045309.91635-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_205333_441925_35AA3D68 
X-CRM114-Status: GOOD (  12.21  )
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add an RV64 memcmp() that compares two words at a time and uses
Zbb to speed up mismatch handling when available. In a
BPF_MAP_LOOKUP_ELEM benchmark, lookup time for 1 KiB keys fell by
about 28% with this patch.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/string.h |   5 ++
 arch/riscv/lib/Makefile         |   1 +
 arch/riscv/lib/memcmp.S         | 101 ++++++++++++++++++++++++++++++++
 3 files changed, 107 insertions(+)
 create mode 100644 arch/riscv/lib/memcmp.S

diff --git a/arch/riscv/include/asm/string.h b/arch/riscv/include/asm/string.h
index 6d50bec9d5684..e119cbf281bbf 100644
--- a/arch/riscv/include/asm/string.h
+++ b/arch/riscv/include/asm/string.h
@@ -26,6 +26,11 @@ extern asmlinkage void *__memmove(void *, const void *, size_t);
 extern asmlinkage void *memchr(const void *, int, size_t);
 #endif
 
+#if defined(CONFIG_64BIT) && !defined(__DISABLE_EXPORTS)
+#define __HAVE_ARCH_MEMCMP
+extern asmlinkage int memcmp(const void *, const void *, size_t);
+#endif
+
 #define __HAVE_ARCH_STRCMP
 extern asmlinkage int strcmp(const char *cs, const char *ct);
 
diff --git a/arch/riscv/lib/Makefile b/arch/riscv/lib/Makefile
index 288a70a14bad0..a94357d5d2ae7 100644
--- a/arch/riscv/lib/Makefile
+++ b/arch/riscv/lib/Makefile
@@ -7,6 +7,7 @@ ifeq ($(CONFIG_KASAN_GENERIC)$(CONFIG_KASAN_SW_TAGS),)
 ifeq ($(CONFIG_RISCV_ISA_ZBB)$(CONFIG_TOOLCHAIN_HAS_ZBB),yy)
 lib-y			+= memchr.o
 endif
+lib-$(CONFIG_64BIT)	+= memcmp.o
 lib-y			+= strcmp.o
 lib-y			+= strlen.o
 lib-y			+= strncmp.o
diff --git a/arch/riscv/lib/memcmp.S b/arch/riscv/lib/memcmp.S
new file mode 100644
index 0000000000000..d77e189f61922
--- /dev/null
+++ b/arch/riscv/lib/memcmp.S
@@ -0,0 +1,101 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+
+#include <linux/linkage.h>
+#include <asm/alternative-macros.h>
+#include <asm/hwcap.h>
+
+/* int memcmp(const void *s1, const void *s2, size_t n) */
+SYM_FUNC_START(memcmp)
+	li	t0, 8
+	bltu	a2, t0, .Lbytes
+
+#ifndef CONFIG_HAVE_EFFICIENT_UNALIGNED_ACCESS
+	/* Align both pointers when their offsets within a word match. */
+	andi	t0, a0, 7
+	andi	t1, a1, 7
+	bne	t0, t1, .Lbytes
+	beqz	t0, .Lwords
+	li	t1, 8
+	sub	t0, t1, t0
+	sub	a2, a2, t0
+.Lprefix:
+	lbu	t1, 0(a0)
+	lbu	t2, 0(a1)
+	bne	t1, t2, .Lbyte_diff
+	addi	a0, a0, 1
+	addi	a1, a1, 1
+	addi	t0, t0, -1
+	bnez	t0, .Lprefix
+#endif
+
+.Lwords:
+	srli	a3, a2, 4
+	andi	a2, a2, 15
+	beqz	a3, .Ltail
+.Lword_loop:
+	ld	a4, 0(a0)
+	ld	a5, 0(a1)
+	bne	a4, a5, .Lword_diff
+	ld	a4, 8(a0)
+	ld	a5, 8(a1)
+	bne	a4, a5, .Lsecond_word_diff
+	addi	a0, a0, 16
+	addi	a1, a1, 16
+	addi	a3, a3, -1
+	bnez	a3, .Lword_loop
+
+.Ltail:
+	li	t4, 8
+	bltu	a2, t4, .Lbytes
+	ld	a4, 0(a0)
+	ld	a5, 0(a1)
+	bne	a4, a5, .Lword_diff
+	addi	a0, a0, 8
+	addi	a1, a1, 8
+	addi	a2, a2, -8
+
+.Lbytes:
+	beqz	a2, .Lequal
+.Lbyte_loop:
+	lbu	t1, 0(a0)
+	lbu	t2, 0(a1)
+	bne	t1, t2, .Lbyte_diff
+	addi	a0, a0, 1
+	addi	a1, a1, 1
+	addi	a2, a2, -1
+	bnez	a2, .Lbyte_loop
+.Lequal:
+	li	a0, 0
+	ret
+.Lbyte_diff:
+	sub	a0, t1, t2
+	ret
+
+.Lsecond_word_diff:
+	addi	a0, a0, 8
+	addi	a1, a1, 8
+.Lword_diff:
+#if defined(CONFIG_RISCV_ISA_ZBB) && defined(CONFIG_TOOLCHAIN_HAS_ZBB)
+	ALTERNATIVE("nop", "j .Lword_diff_zbb", 0, RISCV_ISA_EXT_ZBB,
+		    CONFIG_RISCV_ISA_ZBB)
+#endif
+	li	a2, 8
+	j	.Lbyte_loop
+
+#if defined(CONFIG_RISCV_ISA_ZBB) && defined(CONFIG_TOOLCHAIN_HAS_ZBB)
+	.option push
+	.option arch,+zbb
+.Lword_diff_zbb:
+	/* Put the earliest byte at the most significant end for SLTU. */
+#ifndef CONFIG_CPU_BIG_ENDIAN
+	rev8	a4, a4
+	rev8	a5, a5
+#endif
+	sltu	a0, a4, a5
+	neg	a0, a0
+	ori	a0, a0, 1
+	ret
+	.option pop
+#endif
+SYM_FUNC_END(memcmp)
+EXPORT_SYMBOL(memcmp)
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
