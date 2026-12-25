Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1650606A31F
	for <linux-riscv@archiver.kernel.org>; Fri, 25 Dec 2026 04:53:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j/buPrgl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=fRiX0zRk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2lvHq5/aNDwmOaPa3WGfjU49yOV0O4INZN1K9VO3uhA=; b=j/buPrglpKFFXmqWaMy7X1u4kF
	AVAfH1uYCecoC+V9L86TYuIIaDTbi74oFLtFHrov6nHeK5gx/s+BivRn1dAuYuZKepvUlOC3ihH+T
	ACt8HNbBoi+SKK8dk3orZOyZ4JcpN89wOpZZfvyHiamzAD0LTONActvaQUlJLjluEpGgRCZ0nEuRv
	MRnO7s4F/Cxlsmy6Eingzw8Ae68ihMuojXYFDyDxPhuQiu0Xk383whGl33HALGCGxKupx2+3tXz6N
	sTUVLWm7TFhzYP+14uPbGwdNsGBHeDBVTqvAHfmlyxIOJkmH9OvjW4vTTJei+qeOMLoic7tC9dvvl
	zwTE/f2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgxJB-0000000G19i-2TPm;
	Fri, 25 Dec 2026 04:53:37 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgxJ8-0000000G18i-3eeC
	for linux-riscv@lists.infradead.org;
	Fri, 25 Dec 2026 04:53:35 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-3282db206d3so3485258eec.0
        for <linux-riscv@lists.infradead.org>; Thu, 24 Dec 2026 20:53:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798174414; x=1798779214; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ulvmOB5AB26rOruJaMNKBkF2xf8SVdZqHTFr7lyvtPI=;
        b=fRiX0zRk8gtDs8S7UDEIC9govn+8t3JDalsI9PPR17mqbe4poUiszQbtoy2+bc7b2g
         nfd4R96ptysK8FNet7acrXsij87vGWCPxOC+SiyfTDCyvCR3ae0Dbg8PM6Cm3xEeoA4X
         3ZsOATgZR9Wj950hMbsdxEHCdu7MNAHEDLcXIMhxdtOhaJ08eyLK/xaOrhsb+ko7AMvG
         gOdu6dzpAl1TdUNHAbS+RcyYTlRZvvqf8StJS4KSwVjUZ1hKKAgFbLZn7YIJTTiN0QEK
         txtqxd2E87JWcYx2JGNXjc2cdmdJyom3NP9yqMX0eN1bh/a6A3ekoljfwtrbp01riWMs
         nuUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798174414; x=1798779214;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ulvmOB5AB26rOruJaMNKBkF2xf8SVdZqHTFr7lyvtPI=;
        b=ml57w9ZaSTsrYzU2iXY89PBodmrfF+qjrXpKj+FffJfp6TZ4mW8hVuxooSvmg+KH4v
         u/bIdNbr727Ig45f29NsAotOzQZelXf6ENyEYmeaySR3fAOtijYVxWZmmCnDV8PJeTxR
         9j42dx/Iy37ptzdyZin/1UiT8ctL8EOWVy5v54pb+jCkWNx0KcG5ftTGtlIXhQ31lU9Z
         TRtVeFPYPmx/liWRB/zbtwmwpjgAhLmc7KG89cOMyBRLJ9AoAnOb+q37cF+fcdrCLgSL
         N/HTlo4AR7ZFHyNPpyziweBfjH+lQC7oGOB/686ttISmaGT7sEtd4foS9EnnX1eHuA/n
         QUYA==
X-Forwarded-Encrypted: i=1; AL+hErGGsZN4aNST7dqnogw+dvtD0gvaMbR7/PRSYAhcdBaBr9UZ6fTu5p8CHegbkxFUh1Uuy8S5a0VR2y0Gdg==@lists.infradead.org
X-Gm-Message-State: AB4q+uF8Ep+3O5h/HbgIwG6MsFFR4K9L/JhCiStFPCwj+TrOJ1ksHyT4
	aI2lNrYk2+Cv7ZV5RrtpaEMwvZlF7G3xBAdZIFUzy3kBlRMlAWpiJt227Frid90g7Bk=
X-Gm-Gg: AZFdTZfUOrOXjJ/DvEZtMFggb3ZPbfJEHq00s5yPveYG5kT/as9NJAy66nJ1PYh/zeo
	fnw/xvJvCcXzPfZpGZhkIHg8OaFFpvb2CN8UH/dLmpukx/KRbrbX9Nqr/GM+I2BzmeC+/Gz2a9j
	yETcYsKoESYl9mSde/hPGgrjeyEJfW9DA7kHML29HSLhySerpMnwutfebOjGFICcULB5gKGoGnf
	WGQS9WoJIZA+y4dxIq7Hmn7Zjcnyf9PPBiw2QRl/CrzWVez48DsBxrzZQe/Jj/feLTn3V93Q4mk
	t1md1bDAA41fLA+PuNIwdTFsKdKsCZXA5Sf+qnmRTF/UDHqvqnrsKw9vTrEd4nFP+IZx0V2PB9f
	NWuFd7Kg053Hf4U08QI1EqNpA53D92FCl7CZp7GuZN/4JlY6fWt8cl/NNAZo5qWD/Rbn7skXB7d
	e1aWxXTncWVyulKhIuXQVEc9KjW/C6aUKm6U62fJhLZnWpzRF5uzD7o/yX/jduU2NMXxqsC4wxr
	LFcCAwqFTCq/D94yKTqgKg5iwcBWd/i7+BgXQ7bcUyy5trKS3zzUXn/YHLS3+KSmnX0GzvdlWu7
	0xHkhTv/WUAoIE7GY1s1/YS29tww07NSHZbnVFEE2/uh0cXl/ak+S7FxlOhZrqiAmUx4VxOV13D
	2aikmrpOqIuq06A==
X-Received: by 2002:a05:7300:6c2b:b0:389:cbb7:257f with SMTP id 5a478bee46e88-38b27aa668cmr15835594eec.26.1798174414138;
        Thu, 24 Dec 2026 20:53:34 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm56322467eec.17.2026.12.24.20.53.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 20:53:33 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu
Cc: alex@ghiti.fr,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [PATCH 3/4] riscv: lib: Optimize large memmove() copies
Date: Fri, 25 Dec 2026 12:53:08 +0800
Message-Id: <20261225045309.91635-4-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261225045309.91635-1-cuiyunhui@bytedance.com>
References: <20261225045309.91635-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_205334_924485_7FC35C96 
X-CRM114-Status: UNSURE (   9.78  )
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

Copy four words per iteration when the length is at least 128
bytes and both addresses have the same byte offset within a
machine word. Align the shift loops to fit within a fetch block.
With direct calls to the RV64 assembly, a 4 KiB overlapping copy
with an 8-byte offset took about 70% less time forward and about
40% less time backward.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/lib/memmove.S | 82 +++++++++++++++++++++++++++++++++++++++-
 1 file changed, 80 insertions(+), 2 deletions(-)

diff --git a/arch/riscv/lib/memmove.S b/arch/riscv/lib/memmove.S
index 410e598d46773..2ee9e87fdf770 100644
--- a/arch/riscv/lib/memmove.S
+++ b/arch/riscv/lib/memmove.S
@@ -5,6 +5,7 @@
 
 #include <linux/linkage.h>
 #include <asm/asm.h>
+#include <asm/cache.h>
 
 SYM_FUNC_START(__memmove)
 	/*
@@ -129,6 +130,9 @@ SYM_FUNC_START(__memmove)
 	 * store_ptr = store_ptr_end;
 	 */
 
+	j	.Lmisaligned_load_forward
+	.balign L1_CACHE_BYTES
+.Lmisaligned_load_forward:
 	REG_L t0, (0 * SZREG)(a1)
 	1:
 	REG_L t1, (1 * SZREG)(a1)
@@ -191,6 +195,9 @@ SYM_FUNC_START(__memmove)
 	 * store_ptr = store_ptr_end;
 	 */
 
+	j	.Lmisaligned_load_reverse
+	.balign L1_CACHE_BYTES
+.Lmisaligned_load_reverse:
 	REG_L t1, ( 0 * SZREG)(a4)
 	1:
 	REG_L t0, (-1 * SZREG)(a4)
@@ -222,11 +229,18 @@ SYM_FUNC_START(__memmove)
  * data at their terminations.
  */
 .Lcoaligned_copy:
+	/* Save the four-word setup for copies of at least 128 bytes. */
+	srli t0, a2, 7
+	bnez t0, .Lcoaligned_bulk_copy
 	bltu a1, a0, .Lcoaligned_copy_reverse
 
 .Lcoaligned_copy_forward:
-	jal t0, .Lbyte_copy_until_aligned_forward
+	beq t3, t5, .Lcoaligned_word_forward
+	jal t0, .Lalign_bytes_forward
+	j .Lcoaligned_word_forward
 
+	.balign (L1_CACHE_BYTES / 2)
+.Lcoaligned_word_forward:
 	1:
 	REG_L t1, ( 0 * SZREG)(a1)
 	addi  a1, a1, SZREG
@@ -237,8 +251,12 @@ SYM_FUNC_START(__memmove)
 	j .Lbyte_copy_forward /* Copy any remaining bytes */
 
 .Lcoaligned_copy_reverse:
-	jal t0, .Lbyte_copy_until_aligned_reverse
+	beq t4, t6, .Lcoaligned_word_reverse
+	jal t0, .Lalign_bytes_reverse
+	j .Lcoaligned_word_reverse
 
+	.balign (L1_CACHE_BYTES / 2)
+.Lcoaligned_word_reverse:
 	1:
 	REG_L t1, (-1 * SZREG)(a4)
 	addi  a4, a4, -SZREG
@@ -259,6 +277,7 @@ SYM_FUNC_START(__memmove)
  */
 .Lbyte_copy_until_aligned_forward:
 	beq  t3, t5, 2f
+.Lalign_bytes_forward:
 	1:
 	lb   t1,  0(a1)
 	addi a1, a1, 1
@@ -270,6 +289,7 @@ SYM_FUNC_START(__memmove)
 
 .Lbyte_copy_until_aligned_reverse:
 	beq  t4, t6, 2f
+.Lalign_bytes_reverse:
 	1:
 	lb   t1, -1(a4)
 	addi a4, a4, -1
@@ -298,6 +318,7 @@ SYM_FUNC_START(__memmove)
 	2:
 	ret
 
+	.balign (L1_CACHE_BYTES / 2)
 .Lbyte_copy_reverse:
 	beq  t4, t3, 2f
 	1:
@@ -311,6 +332,63 @@ SYM_FUNC_START(__memmove)
 .Lreturn_from_memmove:
 	ret
 
+/*
+ * Long co-aligned copies load a whole group before storing it.
+ * Keep this path out of the short-copy loops.
+ */
+.Lcoaligned_bulk_copy:
+	bltu a1, a0, .Lcoaligned_bulk_copy_reverse
+
+.Lcoaligned_bulk_copy_forward:
+	beq t3, t5, .Lcoaligned_bulk_ready_forward
+	jal t0, .Lalign_bytes_forward
+
+.Lcoaligned_bulk_ready_forward:
+	sub   a2, t6, t3
+	andi  a2, a2, -(4 * SZREG)
+	add   a2, t3, a2
+	j	.Lcoaligned_bulk_forward
+	.balign L1_CACHE_BYTES
+.Lcoaligned_bulk_forward:
+	REG_L t1, (0 * SZREG)(a1)
+	REG_L a5, (1 * SZREG)(a1)
+	REG_L a6, (2 * SZREG)(a1)
+	REG_L a7, (3 * SZREG)(a1)
+	REG_S t1, (0 * SZREG)(t3)
+	REG_S a5, (1 * SZREG)(t3)
+	REG_S a6, (2 * SZREG)(t3)
+	REG_S a7, (3 * SZREG)(t3)
+	addi  a1, a1, 4 * SZREG
+	addi  t3, t3, 4 * SZREG
+	bne   t3, a2, .Lcoaligned_bulk_forward
+	beq   t3, t6, .Lbyte_copy_forward
+	j	.Lcoaligned_word_forward
+
+.Lcoaligned_bulk_copy_reverse:
+	beq t4, t6, .Lcoaligned_bulk_ready_reverse
+	jal t0, .Lalign_bytes_reverse
+
+.Lcoaligned_bulk_ready_reverse:
+	sub   a2, t4, t5
+	andi  a2, a2, -(4 * SZREG)
+	sub   a2, t4, a2
+	j	.Lcoaligned_bulk_reverse
+	.balign L1_CACHE_BYTES
+.Lcoaligned_bulk_reverse:
+	REG_L t1, (-1 * SZREG)(a4)
+	REG_L a5, (-2 * SZREG)(a4)
+	REG_L a6, (-3 * SZREG)(a4)
+	REG_L a7, (-4 * SZREG)(a4)
+	REG_S t1, (-1 * SZREG)(t4)
+	REG_S a5, (-2 * SZREG)(t4)
+	REG_S a6, (-3 * SZREG)(t4)
+	REG_S a7, (-4 * SZREG)(t4)
+	addi  a4, a4, -4 * SZREG
+	addi  t4, t4, -4 * SZREG
+	bne   t4, a2, .Lcoaligned_bulk_reverse
+	beq   t4, t5, .Lbyte_copy_reverse
+	j	.Lcoaligned_word_reverse
+
 SYM_FUNC_END(__memmove)
 SYM_FUNC_ALIAS_WEAK(memmove, __memmove)
 SYM_FUNC_ALIAS(__pi_memmove, __memmove)
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
