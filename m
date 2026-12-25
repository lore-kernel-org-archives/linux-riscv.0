Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F5F5606A31A
	for <linux-riscv@archiver.kernel.org>; Fri, 25 Dec 2026 04:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0NazUfBN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=kEtMc6Nm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Xh+aEGjWs9lXgWVqjb7nZvq2INszXIyZXB4FLxsed/c=; b=0NazUfBNIySiuJM0q1a169aw5o
	SlZh3yf2ccSot11TKi5buLtLFs9CGycY3nh68CURkgXM+AWL3fyO4fNZknVO0jhVh6BVgU+qPdZKH
	TPCufkQeYmDvHdOevm7CQJ7vgSCio4cKe69qEmPtgT1oqY0iRI4tZ/8M8Nxe5mybmwsvrF5yWpK//
	VnMuCL0d3ACeDm9wd8fs8tEbn9jSmwbQocbIBiaHL4NKUz4pF5rd/Nskukg6Ftc69gkMY/WmV3ZMb
	EE9CcYw1tt30AP1qeaYw+Z6DLmOIzhRTDb1Mp0780RbudeIpVKvK1C8cyLJ5yQj5EUxrbrcxoNX4g
	lXXCf8og==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgxJE-0000000G1Bu-2pk1;
	Fri, 25 Dec 2026 04:53:40 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgxJC-0000000G19z-1oXu
	for linux-riscv@lists.infradead.org;
	Fri, 25 Dec 2026 04:53:39 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-38abd922fc3so5118827eec.0
        for <linux-riscv@lists.infradead.org>; Thu, 24 Dec 2026 20:53:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798174417; x=1798779217; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WH5E0xbBjC1g95jpN0TYZC2rVAHrGd2SdZ011LyL8F8=;
        b=kEtMc6Nm//TZHTidalq88T867YTAP0a1BsdXg0R2KJH6kaqiMvVDGMp5wTi12TteKs
         8Iqt1Unwym85z58ICRSQfUTPridWj6RuwQ/qHMAwIbxwADrTxesrsLdRqWAacBPkVLwC
         NbeAOITDt1Td/kxIN0Weg3HMEhr605waH4AuRyi4xRGRftCEbVthdFbAn3b/9pnYjfdy
         pg/AlfxniYhJTiWNW3C8BWFqcd+6RXd4MUMQ+a0d26QWdm5GJveoJ5ucgP/2YSTqntkC
         eEENfxykEWMtRXOdXAq0DV1oa7mLiIw/EY3iO4aIfKGEdevei1PZoHD6VPiO/JPD+StK
         AWBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798174417; x=1798779217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WH5E0xbBjC1g95jpN0TYZC2rVAHrGd2SdZ011LyL8F8=;
        b=Qt6+CuMkJ06T4CzBhuGRX9yLsIq2TBUuL7n4TsZ0TprFGTEhiBIMRkONksHcpU/1ju
         ykuowo8IKWaZWbtiOgmgV90iyWAL6kKrFTJ0TxR/0fitBShVkWXBdvW6cKcUBIoVeRof
         wbmDnNy4/tf+oI30y3VK1bUCsQO2LHu+Ug2WMKwSrOxDrWZDKKMNhbTmIn2Z6mmbYVLX
         9zcAiTPCZxs39yKbJY3JzWSY6np3i+DYjTuDp/ir544wcWilUU5vsQ0oiyP3umN6jpYW
         MiWqs7vDjw2m0kf1+RDsXBHJLj2bc6igLoo4BvyqqRFWDvQ+g0IL0RXw9T1vDNrJH8YK
         cVeA==
X-Forwarded-Encrypted: i=1; AL+hErEO4BuxPufOKa6IdCB51uHGw9w6AQ6NmDV8xQaTt6jkeGJPf53oxX5l+dcWYS2ICQIPrTWmJ2fq9EW5bg==@lists.infradead.org
X-Gm-Message-State: AB4q+uF8UuJnY01LCpzbLp7lTsyBGglctfm0IEZH702tiKt5KZfN8PVW
	6UC7msstxgNSl+qYATRxY4Za+nXc7K2XHdH81/91d2+ge4Wqj6Bvmi6+4MQVMJkIkRmpohfdcud
	rgTbYxStSGw==
X-Gm-Gg: AZFdTZdg7ZOrOhWKLaZZ49Lf3zzHM6AIMbQWjggt2ZgkgKOypmR7xTSFxQ+lFvpRfU1
	/MlfrD2EQRxWOXoUPh9uksOS7fzor9h0QL0tp5ZXPO+7H9wIK1/U+4sw+OIMDutVrN2GTsJFdG8
	1btx7P02NBJ1HSgjTmVarfPeGZO0CgR8L99RLmTSmM5q5u/w0kmrsFoU/7/99YUVm4wyvtFAmp2
	OgJlT0QfVot/ayCDgJVV5hS8oBTmJi8or5tG1+mLC3VAFuSW/T6wan52e0ePT3gmaRyoV+3ugd9
	ishw+ouYCaeUqRdhgOR5Qe5R7Nsry71QhXf0Lh/osaUm7OnIEcO2MUuoLak9dn3BXGgyRfTIfFI
	fo8Hj6RjGmawFCRlJo2c94ZRhuVuykaZrqjjy9fM4Au+1sJXG9OERNbZ5kNlkBciNMVHYL3NTO+
	Bz8wEra2R7TEnggQKwDCChN/tQAAH/CSocn+zl6jw97RMChNh+WA5MRC5bR1izFNA3EAAsfsfBX
	1luTNeVfc8NeZ+o4aLgLvyopEgI2PJ/Pw5ir9XFFZOZZrz0sFi7oJ1/njNZYgwR+E8I0OaBypfr
	5s6N01546VbLnIw2WBwSZ7vuTyK8otl/4w8iWMwSpJGRrRRUFk75qWf1gHxxlW7dSFfQ/tFPBYY
	4FPxxUfRvx6ovf3o=
X-Received: by 2002:a05:7300:8c2c:b0:383:f646:9feb with SMTP id 5a478bee46e88-38b181e6c60mr14111466eec.2.1798174417348;
        Thu, 24 Dec 2026 20:53:37 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm56322467eec.17.2026.12.24.20.53.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 20:53:37 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu
Cc: alex@ghiti.fr,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [PATCH 4/4] riscv: lib: Optimize strchr() and strrchr() with Zbb
Date: Fri, 25 Dec 2026 12:53:09 +0800
Message-Id: <20261225045309.91635-5-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261225045309.91635-1-cuiyunhui@bytedance.com>
References: <20261225045309.91635-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_205338_478981_48E8D0D9 
X-CRM114-Status: UNSURE (   8.82  )
X-CRM114-Notice: Please train this message.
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

Use a Zbb word scan in strchr() for aligned inputs and in strrchr()
after a bytewise alignment prefix. On RV64, misses on aligned
64-byte and 1 KiB strings took about 80% less time in strchr() and
about 85% less time in strrchr().

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/lib/strchr.S  | 57 +++++++++++++++++++++++++--
 arch/riscv/lib/strrchr.S | 83 ++++++++++++++++++++++++++++++++++++++--
 2 files changed, 133 insertions(+), 7 deletions(-)

diff --git a/arch/riscv/lib/strchr.S b/arch/riscv/lib/strchr.S
index 48c3a9da53e3f..2c596a81b0038 100644
--- a/arch/riscv/lib/strchr.S
+++ b/arch/riscv/lib/strchr.S
@@ -5,7 +5,9 @@
  */
 
 #include <linux/linkage.h>
+#include <asm/alternative-macros.h>
 #include <asm/asm.h>
+#include <asm/hwcap.h>
 
 /* char *strchr(const char *s, int c) */
 SYM_FUNC_START(strchr)
@@ -16,11 +18,20 @@ SYM_FUNC_START(strchr)
 	 *
 	 * Returns
 	 *   a0 - Address of first occurrence of 'c' or 0
-	 *
-	 * Clobbers
-	 *   t0
 	 */
 	andi	a1, a1, 0xff
+#if defined(CONFIG_RISCV_ISA_ZBB) && defined(CONFIG_TOOLCHAIN_HAS_ZBB)
+	/* A match in the first byte needs no word setup. */
+	lbu	t0, 0(a0)
+	beq	t0, a1, 2f
+	beqz	t0, .Lstrchr_miss
+	andi	t1, a0, SZREG-1
+	bnez	t1, .Lstrchr_byte_next
+	ALTERNATIVE("nop", "j .Lstrchr_zbb", 0, RISCV_ISA_EXT_ZBB,
+		    CONFIG_RISCV_ISA_ZBB)
+.Lstrchr_byte_next:
+	addi	a0, a0, 1
+#endif
 1:
 	lbu	t0, 0(a0)
 	beq	t0, a1, 2f
@@ -29,6 +40,46 @@ SYM_FUNC_START(strchr)
 	li	a0, 0
 2:
 	ret
+
+#if defined(CONFIG_RISCV_ISA_ZBB) && defined(CONFIG_TOOLCHAIN_HAS_ZBB)
+	.option push
+	.option arch,+zbb
+.Lstrchr_zbb:
+#ifdef CONFIG_64BIT
+	li	t2, 0x0101010101010101
+#else
+	li	t2, 0x01010101
+#endif
+	mul	t2, a1, t2
+	li	t3, -1
+
+	/* Stop at the first matching byte or NUL. */
+	.p2align 3
+.Lstrchr_words:
+	REG_L	t0, 0(a0)
+	xor	t1, t0, t2
+	orc.b	t1, t1
+	orc.b	t0, t0
+	and	t1, t1, t0
+	bne	t1, t3, .Lstrchr_match
+	addi	a0, a0, SZREG
+	j	.Lstrchr_words
+.Lstrchr_match:
+	not	t1, t1
+#ifdef CONFIG_CPU_BIG_ENDIAN
+	clz	t1, t1
+#else
+	ctz	t1, t1
+#endif
+	srli	t1, t1, 3
+	add	a0, a0, t1
+	lbu	t0, 0(a0)
+	beq	t0, a1, 2b
+.Lstrchr_miss:
+	li	a0, 0
+	ret
+	.option pop
+#endif
 SYM_FUNC_END(strchr)
 
 SYM_FUNC_ALIAS_WEAK(__pi_strchr, strchr)
diff --git a/arch/riscv/lib/strrchr.S b/arch/riscv/lib/strrchr.S
index ac58b20ca21d1..a9c8adff0538b 100644
--- a/arch/riscv/lib/strrchr.S
+++ b/arch/riscv/lib/strrchr.S
@@ -5,22 +5,25 @@
  */
 
 #include <linux/linkage.h>
+#include <asm/alternative-macros.h>
 #include <asm/asm.h>
+#include <asm/hwcap.h>
 
 /* char *strrchr(const char *s, int c) */
 SYM_FUNC_START(strrchr)
 	/*
 	 * Parameters
 	 *	a0 - The string to be searched
-	 *	a1 - The character to seaerch for
+	 *	a1 - The character to search for
 	 *
 	 * Returns
 	 *	a0 - Address of last occurrence of 'c' or 0
-	 *
-	 * Clobbers
-	 *	t0, t1
 	 */
 	andi	a1, a1, 0xff
+#if defined(CONFIG_RISCV_ISA_ZBB) && defined(CONFIG_TOOLCHAIN_HAS_ZBB)
+	ALTERNATIVE("nop", "j .Lstrrchr_zbb", 0, RISCV_ISA_EXT_ZBB,
+		    CONFIG_RISCV_ISA_ZBB)
+#endif
 	mv	t1, a0
 	li	a0, 0
 1:
@@ -31,6 +34,78 @@ SYM_FUNC_START(strrchr)
 	addi	t1, t1, 1
 	bnez	t0, 1b
 	ret
+
+#if defined(CONFIG_RISCV_ISA_ZBB) && defined(CONFIG_TOOLCHAIN_HAS_ZBB)
+	.option push
+	.option arch,+zbb
+.Lstrrchr_zbb:
+	li	a2, 0
+	addi	t1, a0, SZREG-1
+	andi	t1, t1, -SZREG
+	beq	a0, t1, .Lstrrchr_setup
+.Lstrrchr_prefix:
+	lbu	t0, 0(a0)
+	bne	t0, a1, 3f
+	mv	a2, a0
+3:
+	beqz	t0, .Lstrrchr_return
+	addi	a0, a0, 1
+	bne	a0, t1, .Lstrrchr_prefix
+.Lstrrchr_setup:
+#ifdef CONFIG_64BIT
+	li	t2, 0x0101010101010101
+#else
+	li	t2, 0x01010101
+#endif
+	mul	t2, a1, t2
+	li	t6, SZREG-1
+
+	.p2align 3
+.Lstrrchr_words:
+	REG_L	t0, 0(a0)
+	xor	t1, t0, t2
+	orc.b	t1, t1
+	orc.b	t3, t0
+	not	t1, t1
+	not	t3, t3
+	bnez	t3, .Lstrrchr_end
+	beqz	t1, .Lstrrchr_next
+.Lstrrchr_record:
+#ifdef CONFIG_CPU_BIG_ENDIAN
+	ctz	t1, t1
+#else
+	clz	t1, t1
+#endif
+	srli	t1, t1, 3
+	sub	t1, t6, t1
+	add	a2, a0, t1
+	bnez	t3, .Lstrrchr_return
+.Lstrrchr_next:
+	addi	a0, a0, SZREG
+	j	.Lstrrchr_words
+
+.Lstrrchr_end:
+	/* Ignore matches after the first NUL in the final word. */
+	li	t4, -1
+#ifdef CONFIG_CPU_BIG_ENDIAN
+	clz	t0, t3
+	srl	t4, t4, t0
+#else
+	ctz	t0, t3
+	sll	t4, t4, t0
+#endif
+	beqz	a1, .Lstrrchr_nul
+	andn	t1, t1, t4
+	bnez	t1, .Lstrrchr_record
+.Lstrrchr_return:
+	mv	a0, a2
+	ret
+.Lstrrchr_nul:
+	srli	t0, t0, 3
+	add	a0, a0, t0
+	ret
+	.option pop
+#endif
 SYM_FUNC_END(strrchr)
 
 SYM_FUNC_ALIAS_WEAK(__pi_strrchr, strrchr)
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
