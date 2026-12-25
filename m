Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D90606A320
	for <linux-riscv@archiver.kernel.org>; Fri, 25 Dec 2026 04:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fQVf1twt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=f/FN+/vk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Oy+oZzlG9+w0aTkpbI0leNnMhcGq+VPdWMMDQ398Sew=; b=fQVf1twtkwYiyYPBKMkctsktwE
	y7BHo0iXMTLkdcubS+wUXLVCN6TN/+md9BlsCyt800UDr6Vjs16UfVRwATG2OrPE01Vyy7nKXCOOf
	nBm/maLqbCyxl1M+TxmbrAgVngvGMZk+oNIj+tlBi99WezF02J/uSAP89PqnffmwwmspTi4+Na1yy
	9OyYw0kNfSSh86/QQieg5XSfFZZfoT1qFJJ5rnATxft7f5E2ZeySOJHrrrTC9hibxhblZ2OdHcfft
	TFQ894m/n162a8lnB0o1VlAoAEs0Ijf2Y1I8E25rLbTBWTLR5lIcMTpAuI+CWYZlUeGRMtfa2qzss
	wxlh0wbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgxJ5-0000000G17g-2Dx0;
	Fri, 25 Dec 2026 04:53:33 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgxJ2-0000000G16W-2HBh
	for linux-riscv@lists.infradead.org;
	Fri, 25 Dec 2026 04:53:29 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-387486ad5abso5978141eec.0
        for <linux-riscv@lists.infradead.org>; Thu, 24 Dec 2026 20:53:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798174408; x=1798779208; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XFyKyQ2Od9DxCtwGX8YWLO562+Jkg95UagH8Figo1ak=;
        b=f/FN+/vk6OUH4bSPWYAifq0kuAuNLq51W+fCv+OYlZu+b4jTueALpCfhPRgm2vpaNt
         F/IoLJsJXc3/p4gXlFvhYdLX4rR3lGb6a8kdYAVlJWT+m2mOjwmkQiam9Sl7S6eeN4LU
         a6CCPtsG0fUudA4l1GtSo2bfS0L5pCVBTseT8mVrHop5Ds1Zl1Zm08z63eGbtnHgZB5W
         Bhn0cAD2949o3fNZQnQPI/HrRxWRiQw85aQlpzK61M40ptq+nBVhFW/pIPOYPRZv6dc8
         Q6+FxEkZxb3rW36s2pRt+agASv+ieAZAkrEAZoEynDkreQC19dBekWxVSJEsO/Y6vt8D
         8qgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798174408; x=1798779208;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XFyKyQ2Od9DxCtwGX8YWLO562+Jkg95UagH8Figo1ak=;
        b=RHNgpdXh/ch0H5ztE7c7d+E2TJFUz3iqeapQ68cDmqrG3qO92JApLo8O8IXYgI7vVt
         F4jWAdlUtw/96sRTAXZrh017igobJOwU2L43X2HeROiOO4+DznK4a9x2f43bfGs90eZ2
         taRbxmSi6PhuCHJrgHo08X90uMhGrIIzfAq1oNmREMMObgQBfpZajbZExtrxQa9sNhN3
         /jhTsrND2GH6XjPxSXYN3BCZILKrOLWLub7JnV3sVtcgXg7BpJLQ2u9401s0g0j8oKvN
         fRWx0mhBX5mDhYkx5IOfnHHliJj4cFI++I8bewTgz6y7gAIzp+jjuvPr70SBn2Ucdp68
         oPUg==
X-Forwarded-Encrypted: i=1; AL+hErEPEXtQStK7WXw1fYk829zObmNIZ2NY89fGFa58D3XjEiqJ6ipbq+wY4f/DeVA1irqfBYm5eh9mWSBBNA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFUCKoMSJFMHKEHtb0O9yWYYUAWiPQwol3UZsqq78uQIgwe4VqN
	IoBbzNiUxKJPM62pWXuGo1gPRc+v012lswlQbg1X0r5H5vliSbgUqbmavlNINT9UVDs=
X-Gm-Gg: AZFdTZcmM8Go7ia2DFXrwu5IdwHhG/e3YrN1ujXUkbwY00VXDlQaya6KL3CVou7G60c
	CU2n2LiQ9WG7QGblPK4kt08ygqEaCjGuaRjD/f6wPllklNFdiargXIftle4xkQOSLVQIQgXbIY5
	4VbwqGf1aYQUHef93mT4eN4tojHPBtRpL0ZTqipMcMo0SsiX7pciEiMHgpVUWOThxD7UEtBFVAE
	Kv//06rfV2mMV7thp8fQzxZTlzr3LlxoCEdOs0dufi0Oc52ZuFenfAy9HR/D5FK6IdK8vMSnwSB
	Cf6JktYZs7sUxJKG3JbANU8qi6ScNvvC4QJTD8Dwlp0YUUjw2X+fLfU8htR5BXCIbLnVMBMkb5B
	OhTX6S2EAGteMWAhmdW5HQBoWEBFHr9Nrw7qWW3awTl4dUFg8uP/80JWhbPhTivkcqvs2KcmXHa
	Q/3JwTn+/s+uGwWNTFTI/Mfogw/4xp00qPTCj4iJ2lvRSK5em8eeR7WOesxFRyzNwvtwlVNIteg
	AAxB6t8FMP7kdRfLetuiHsL/4xsCNNFxREjrKpplAZl5FyENvNV8vWMId/B8hm4NcTCNH48uOOT
	EZdsMV6ViIcxrPNnvMr9n7fqs7MllepYmFbFGlffiWQdlZv/DpEysOhuyoXETJBNGqU3f1mcHpC
	gYd9sZlCAExcKJlTmF2ke+Co5mFt92RMXc3g=
X-Received: by 2002:a05:7301:9f04:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38b180cde9amr15521732eec.1.1798174407584;
        Thu, 24 Dec 2026 20:53:27 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm56322467eec.17.2026.12.24.20.53.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 20:53:27 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu
Cc: alex@ghiti.fr,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [PATCH 1/4] riscv: lib: Implement memchr() with Zbb word scanning
Date: Fri, 25 Dec 2026 12:53:06 +0800
Message-Id: <20261225045309.91635-2-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261225045309.91635-1-cuiyunhui@bytedance.com>
References: <20261225045309.91635-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_205328_581934_66AFBC56 
X-CRM114-Status: GOOD (  13.21  )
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

Add a Zbb word scan to memchr() for buffers of at least 64 bytes.
With an RV64 C prototype of the scan, time per entry fell by
about 5% when find listed a bindfs mount containing 4,096 entries
with 224-byte names.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/string.h |  6 +++
 arch/riscv/lib/Makefile         |  3 ++
 arch/riscv/lib/memchr.S         | 79 +++++++++++++++++++++++++++++++++
 3 files changed, 88 insertions(+)
 create mode 100644 arch/riscv/lib/memchr.S

diff --git a/arch/riscv/include/asm/string.h b/arch/riscv/include/asm/string.h
index 764ffe8f64797..6d50bec9d5684 100644
--- a/arch/riscv/include/asm/string.h
+++ b/arch/riscv/include/asm/string.h
@@ -20,6 +20,12 @@ extern asmlinkage void *memmove(void *, const void *, size_t);
 extern asmlinkage void *__memmove(void *, const void *, size_t);
 
 #if !(defined(CONFIG_KASAN_GENERIC) || defined(CONFIG_KASAN_SW_TAGS))
+#if defined(CONFIG_RISCV_ISA_ZBB) && defined(CONFIG_TOOLCHAIN_HAS_ZBB) && \
+	!defined(__DISABLE_EXPORTS)
+#define __HAVE_ARCH_MEMCHR
+extern asmlinkage void *memchr(const void *, int, size_t);
+#endif
+
 #define __HAVE_ARCH_STRCMP
 extern asmlinkage int strcmp(const char *cs, const char *ct);
 
diff --git a/arch/riscv/lib/Makefile b/arch/riscv/lib/Makefile
index f668b98970bda..288a70a14bad0 100644
--- a/arch/riscv/lib/Makefile
+++ b/arch/riscv/lib/Makefile
@@ -4,6 +4,9 @@ lib-y			+= memcpy.o
 lib-y			+= memset.o
 lib-y			+= memmove.o
 ifeq ($(CONFIG_KASAN_GENERIC)$(CONFIG_KASAN_SW_TAGS),)
+ifeq ($(CONFIG_RISCV_ISA_ZBB)$(CONFIG_TOOLCHAIN_HAS_ZBB),yy)
+lib-y			+= memchr.o
+endif
 lib-y			+= strcmp.o
 lib-y			+= strlen.o
 lib-y			+= strncmp.o
diff --git a/arch/riscv/lib/memchr.S b/arch/riscv/lib/memchr.S
new file mode 100644
index 0000000000000..d7ac3f1643965
--- /dev/null
+++ b/arch/riscv/lib/memchr.S
@@ -0,0 +1,79 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+
+#include <linux/linkage.h>
+#include <asm/alternative-macros.h>
+#include <asm/asm.h>
+#include <asm/hwcap.h>
+
+#if __riscv_xlen == 64
+#define REPEAT_BYTE_01	0x0101010101010101
+#else
+#define REPEAT_BYTE_01	0x01010101
+#endif
+
+/* void *memchr(const void *s, int c, size_t n) */
+SYM_FUNC_START(memchr)
+	andi	a1, a1, 0xff
+	li	t0, 64
+	bltu	a2, t0, .Lbytes
+	ALTERNATIVE("nop", "j .Lzbb", 0, RISCV_ISA_EXT_ZBB,
+		    CONFIG_RISCV_ISA_ZBB)
+
+.Lbytes:
+	beqz	a2, .Lnot_found
+.Lbyte_loop:
+	lbu	t0, 0(a0)
+	beq	t0, a1, .Lreturn
+	addi	a0, a0, 1
+	addi	a2, a2, -1
+	bnez	a2, .Lbyte_loop
+.Lnot_found:
+	li	a0, 0
+.Lreturn:
+	ret
+
+	.option push
+	.option arch,+zbb
+.Lzbb:
+	/* Align the pointer using bytes from the start of the buffer. */
+	neg	t0, a0
+	andi	t0, t0, SZREG-1
+	beqz	t0, .Lword_setup
+	sub	a2, a2, t0
+.Lprefix:
+	lbu	t1, 0(a0)
+	beq	t1, a1, .Lreturn
+	addi	a0, a0, 1
+	addi	t0, t0, -1
+	bnez	t0, .Lprefix
+
+.Lword_setup:
+	li	t1, REPEAT_BYTE_01
+	mul	t1, a1, t1
+	srli	t2, a2, LGREG
+	andi	a2, a2, SZREG-1
+	li	t3, -1
+.Lword_loop:
+	REG_L	t0, 0(a0)
+	xor	t0, t0, t1
+	orc.b	t0, t0
+	bne	t0, t3, .Lmatch
+	addi	a0, a0, SZREG
+	addi	t2, t2, -1
+	bnez	t2, .Lword_loop
+	j	.Lbytes
+
+.Lmatch:
+	/* A matching byte is zero in the ORC.B result. */
+	not	t0, t0
+#ifdef CONFIG_CPU_BIG_ENDIAN
+	clz	t0, t0
+#else
+	ctz	t0, t0
+#endif
+	srli	t0, t0, 3
+	add	a0, a0, t0
+	ret
+	.option pop
+SYM_FUNC_END(memchr)
+EXPORT_SYMBOL(memchr)
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
