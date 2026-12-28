Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F11606A686
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 08:50:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3EF14tEy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=dIenwiDG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RTjHPN002qh1UJUS3E1z5pmn705WXmPexmd7/ZYidLo=; b=3EF14tEyHmTZjw8JNAOOaU5ts/
	93luSofnzlF2IN4FdBOLw1/4gcdm23N1g1D+jiZn8rHu8TIbyXhip5cEZvBQed7fVFnwRo9H3qKG6
	JpH53A65rph5x6/WJgKnS6uFZMeBdoprHd5MSZkVWOPQkUFqWEeGLVrBcXRhZOu+VF90yh/qzAd73
	EZ2pRkJfnIRUCuOyR7DloKSxcGcVq+ydrT/MO9oE2f6dHyWxBrBC9qTnUdXmqkFYwwCTQB61GE6aR
	MKxI4sWhFYNAgNO+AGT+JG1Uw9sm8TDv8jkLD/DcOBXD0dNfMxFnjD4mX78l4TIvd5ZK61YQilNnj
	z5d9gSfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi6RD-00000001pTZ-2KJf;
	Mon, 28 Dec 2026 08:50:39 +0000
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi6RB-00000001pSl-0VQL
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 08:50:38 +0000
Received: by mail-pg1-x534.google.com with SMTP id 41be03b00d2f7-cc758830601so3723242a12.2
        for <linux-riscv@lists.infradead.org>; Mon, 28 Dec 2026 00:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798447836; x=1799052636; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cr/xJdn456hF4LshlQnSlw8nm8UucpqdzLbKR8h1b1I=;
        b=dIenwiDG61varXapl5MjFsmYyrEMEM4UQKFpwtUxkVOh9M9j74xr3L8OWPqJ+kJooM
         EgUmWcHU5bEKsj/gskmPwq/aqJcjMzCPy4wT4is/FdAnDhiy8/a5yAyNT4a56EBMNcoz
         DtKy1DLewx0y7J/1rCmK41t8u2t+LiyRO0ph0AZBuVeDm50AsBfYxbBxqvXJkbvG9tyw
         3o1FkRio7KzumYIq/skMpA/IiQIBDFfOue36nlXBckVto5Ks/rpf/JwiC4Kl1kmFC2ro
         QfPYLQWyvibLfIbYxfmXMcjfq0PCQ6xbatY0zcI1HX8pQlVuqj7qvIQ5hB2rlBSpicue
         +cIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447836; x=1799052636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cr/xJdn456hF4LshlQnSlw8nm8UucpqdzLbKR8h1b1I=;
        b=nbVz4Jshsu7KYVwWKKfULNHMBBoJN/7z/qBOaAmjZRmFjGqoD/k4daf1b0U1pNIoRi
         uCBaPpoLkmBVNs0ojxSOq4nK1mWkNIcRFklh4K1a4yCx8Qi0lXJnejhT57aTmGUCBe2T
         6sCAuLT4Nq3icW/+5slprQuANJxUPRF5J/bm93wVqWfFXH332pBMdAZIldVTfHR+k1hc
         XKA8m64jcUXs1Eal/bp+kDYx+HIBgNT0u4jaTzIcCClCMq7Q6ryHYnrcmcT1PuEt3JM4
         6/4IJgQqvm5Lu9DLztg2Qd9jUrb3p9r+WvEgHaeKxnetKSxf1vN6e5YGC2N3FPRZ2Li+
         vh2Q==
X-Gm-Message-State: AB4q+uGglstmHVyAKUae2pra0xWDkHx/10YM7HTgGzkjJfQVpMc1YssB
	Nz4UtMFXcRCMk/6URtEstwwM7JnVJbHDH6xzHY1JdI1Fo15ocHbkjYkpBIZbv1YF+z8=
X-Gm-Gg: AZFdTZeAWuYFg8luW9YRYfwq2xT69TJzaqEKX8gPVlTuFLavoN+7baDiok1nah5hjKp
	jfDu3evIg4uUD7Ypm1luOFSOyJf3jl1tS59H3NVKladLdoa8+Tkv8Bl0hdCFB4fUx7sg6thxJaD
	kyNnL0KKTfkq6lBxHlSHa1GOPajMtujGMKWC4GGwQkk3+Pr0MxmDj47hZ8EdQ1axLcaOWbdzqe2
	miS3yhU1DkLfRiNwFsvGQ0RW5AC+Uyj8LMdNY1HQGEjc5E+D9uSaUOIIt/GeMlGuOibNTvBhSKY
	YwOvhLMAMD/p5iY6GFxdL4nCBTuVcptvToorntJYH7+2j3wYXsJqaXJEIq9S7rkGdTahWnY3Emr
	AxcArXfw/AEJ2/USwJ7Xpz9WaMKGz7V+phW+ZzzvZGCNyACwY4IM20dtj+jDU+UjSzHA8HMSw18
	RpTCrQ2cU6nQPnfG7+0+m1M6AaMvVdmmpsdKNYj7P7xUHS/ku7+xGwswg9BbtDUSpfFYRWeHZqf
	Vds+i1k4D1w3QWV9W+BNQsHcv6jeFH/gpMHTd26QsZ/Aq1nxLJ5NW94UGqJXNcHpzd1uviASG+P
	YTCURJAfuRUKkaqM3Tw7DJUk/8L0Y1JbDS4KhQz37lTv+LMDesCxX9aKZeZAZ2ttoZIT7QF/rJZ
	wkSBW/sZPcNojrBpJbaZH297X
X-Received: by 2002:a05:6a20:7f8f:b0:3e2:8114:12e3 with SMTP id adf61e73a8af0-430dd91cf10mr18010286637.41.1798447836089;
        Mon, 28 Dec 2026 00:50:36 -0800 (PST)
Received: from FJ7FR2JRQ3.ramaxel.com ([63.216.146.178])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4533f8d57sm10190731a12.25.2026.12.28.00.50.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 00:50:35 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: linux-crypto@vger.kernel.org,
	ebiggers@kernel.org,
	Jason@zx2c4.com,
	ardb@kernel.org
Cc: linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	tytso@mit.edu,
	herbert@gondor.apana.org.au,
	yuanzhu@bytedance.com,
	cuiyunhui@bytedance.com,
	davem@davemloft.net
Subject: [RFC PATCH 1/5] riscv: vdso: Use Zbb rotates in the getrandom() ChaCha20 loop
Date: Mon, 28 Dec 2026 16:50:18 +0800
Message-ID: <20261228085016.2822-8-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
References: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_005037_184949_62CEA6B6 
X-CRM114-Status: GOOD (  10.33  )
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The vDSO has its own ChaCha20 implementation.  Each double round
performs 32 word rotates, each using two shifts and an OR.  Zbb
can do each rotate with a single roriw.

Generate both loops from the same macro and use two alternatives
before the first round.  Enter the roriw loop only when the CPU
provides both Zbb and Zkt, which guarantees data-independent latency
for roriw.  Keep the counter update and register cleanup common to
both loops.

The extra loop grew the RV64 vDSO file from 5632 to 6144 bytes in a
test build.  It still fits in two 4 KiB pages.

Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 arch/riscv/kernel/vdso/vgetrandom-chacha.S | 47 +++++++++++++++++-----
 1 file changed, 36 insertions(+), 11 deletions(-)

diff --git a/arch/riscv/kernel/vdso/vgetrandom-chacha.S b/arch/riscv/kernel/vdso/vgetrandom-chacha.S
index 916ab30a88f7..78f603fa621c 100644
--- a/arch/riscv/kernel/vdso/vgetrandom-chacha.S
+++ b/arch/riscv/kernel/vdso/vgetrandom-chacha.S
@@ -9,6 +9,12 @@
 #include <linux/linkage.h>
 #include <asm/assembler.h>
 
+#if defined(CONFIG_RISCV_ISA_ZBB) && defined(CONFIG_TOOLCHAIN_HAS_ZBB)
+#include <asm/alternative-macros.h>
+#include <asm/hwcap.h>
+#define VGETRANDOM_ZBB
+#endif
+
 .text
 
 .macro	ROTRI	rd rs imm
@@ -75,6 +81,7 @@ SYM_FUNC_START(__arch_chacha20_blocks_nostack)
 #define _20		20, 20, 20, 20
 #define _24		24, 24, 24, 24
 #define _25		25, 25, 25, 25
+
 	vdso_lpad
 	/*
 	 * The ABI requires s0-s9 saved.
@@ -127,44 +134,62 @@ SYM_FUNC_START(__arch_chacha20_blocks_nostack)
 	mv		state14, zero
 	mv		state15, zero
 
-	li		i, 10
-.Lpermute:
+.macro	PERMUTE	rotate
+.Lpermute\@:
 	/* odd round */
 	OP_4REG	addw	line0, line1
 	OP_4REG	xor	line3, line0
-	OP_4REG	ROTRI	line3, _16
+	OP_4REG	\rotate	line3, _16
 
 	OP_4REG	addw	line2, line3
 	OP_4REG	xor	line1, line2
-	OP_4REG	ROTRI	line1, _20
+	OP_4REG	\rotate	line1, _20
 
 	OP_4REG	addw	line0, line1
 	OP_4REG	xor	line3, line0
-	OP_4REG	ROTRI	line3, _24
+	OP_4REG	\rotate	line3, _24
 
 	OP_4REG	addw	line2, line3
 	OP_4REG	xor	line1, line2
-	OP_4REG	ROTRI	line1, _25
+	OP_4REG	\rotate	line1, _25
 
 	/* even round */
 	OP_4REG	addw	line0, line1_perm
 	OP_4REG	xor	line3_perm, line0
-	OP_4REG	ROTRI	line3_perm, _16
+	OP_4REG	\rotate	line3_perm, _16
 
 	OP_4REG	addw	line2_perm, line3_perm
 	OP_4REG	xor	line1_perm, line2_perm
-	OP_4REG	ROTRI	line1_perm, _20
+	OP_4REG	\rotate	line1_perm, _20
 
 	OP_4REG	addw	line0, line1_perm
 	OP_4REG	xor	line3_perm, line0
-	OP_4REG	ROTRI	line3_perm, _24
+	OP_4REG	\rotate	line3_perm, _24
 
 	OP_4REG	addw	line2_perm, line3_perm
 	OP_4REG	xor	line1_perm, line2_perm
-	OP_4REG	ROTRI	line1_perm, _25
+	OP_4REG	\rotate	line1_perm, _25
 
 	addi		i, i, -1
-	bnez		i, .Lpermute
+	bnez		i, .Lpermute\@
+.endm
+
+	li		i, 10
+#ifdef VGETRANDOM_ZBB
+	/* Both alternatives must be applied to reach the Zbb loop. */
+	ALTERNATIVE("j .Lgeneric", "nop", 0, RISCV_ISA_EXT_ZBB, CONFIG_RISCV_ISA_ZBB)
+	ALTERNATIVE("j .Lgeneric", "nop", 0, RISCV_ISA_EXT_ZKT, CONFIG_RISCV_ISA_ZBB)
+	.option	push
+	.option	arch, +zbb
+	PERMUTE	roriw
+	.option	pop
+	j	.Ladd
+.Lgeneric:
+#endif
+	PERMUTE	ROTRI
+#ifdef VGETRANDOM_ZBB
+.Ladd:
+#endif
 
 	/* output[0,1,2,3] = copy[0,1,2,3] + state[0,1,2,3] */
 	OP_4REG	addw	line0, copy

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
