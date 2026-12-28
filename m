Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB0C606A692
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 08:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4GwlagIH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=AXMPxWG3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HjV90kYJnMuRzLD2TT/1YaLBtmd5MTAEzN9pHUFtars=; b=4GwlagIHoDSdXSg9QvDf5nBKzJ
	odjEq9tYDZvtRvWDME3CSsVF4oMXxBD6dVfPRLMbRe0XSTIslhGtQfdyHWXyjTiS8Pe6AZRPytj0d
	8PDeNgd37XIUjlfhziDW6V1OakXpI+47Q3p1gPoAXPuJ57a0ksMdp5jHCJlnJAq1OkGzoeCOe+DMM
	NAmuUPF5vWuD5Fy4wPYA6t8qxcmYvdgMyzcQFyPZeG7eO/Wy8Z/zcmoe40S0mUOIjWPabe+2GqLF1
	8FGCs3HL28wWATTJcEPrQ4hHSsc2dwAZezLS0JPnC483nTaXI4eGfQfpm2LBfcnL8SN/CxsxuQLAz
	OlbHYP3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi6RQ-00000001pXI-34I7;
	Mon, 28 Dec 2026 08:50:52 +0000
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi6RM-00000001pV4-3ce9
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 08:50:50 +0000
Received: by mail-pg1-x536.google.com with SMTP id 41be03b00d2f7-ce1b324c772so2777047a12.2
        for <linux-riscv@lists.infradead.org>; Mon, 28 Dec 2026 00:50:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798447848; x=1799052648; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gXJsIdAXGr2jsjhnDF8F7BaRdJ56/1NFP7o4hu0OvxE=;
        b=AXMPxWG3qb7GZcrpd7rap29JM81vOgYKio7Jk+IYyKWvJ9k/OcqiXZTSBul840jR55
         2occFK/FxHvpjZg3bax3TBZbTinC0edcwiLh2XfomapAw0WPvHCRivPkiCGXUW6UeAgg
         Xj8h0FX37xdb3HOM+kE2OmeeOZTW3ucDoSUzDdiKn9yCqo+iwpzUsl6OVUaGLoWM+fhg
         sVKJAFof6M8WRwHIaxfAvMvDJETO1LRkan1aPO0s3LJJ1eT5lCg4D8lPmRQooLCFZD7g
         9+ZKjZs9VapBRMAp7RCec6LGs9X2FDq0hQwm3FQ+MAoRpuBQptmbIlsfsnR8vAek5H3U
         99cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447848; x=1799052648;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gXJsIdAXGr2jsjhnDF8F7BaRdJ56/1NFP7o4hu0OvxE=;
        b=lKYMvqsQLSefseemp2nnvUNBNKw6JFc0TtrEvmdxSh93SlESaeJyydx+jXcwluvGFS
         NP5hPf09khVh6Y87FD4IDvV0VNBW+LKs+lBN+NTyGsitx746V5uoUYHugqwy+P/H5J0t
         9ZCe72FBEArLF+kyy2J21EBlHzFzkNDkopf1HQW2o3hvYkCSY6zdSeO9jzWehBb1IdGv
         yynMwuRj6b4KuRAqTUp8ikKvlbx7wTWSw0SdTgpgJm+A9J2+CO4MuwiJbo5ptJpbNBAC
         mFEoriv/52a2RPuiao1R4b6MmTq14YPAFuA2sMgAKk4vT+NaLLyc6OfVYPIe+15d7oxf
         NxhQ==
X-Gm-Message-State: AB4q+uFLPA0DCxAQKdDK306ciBsjzqn3fe13+Tt/h0OXhF+CihN78imO
	ejG7I/Kzxl4OdGSRyPsPddtoiEwDhfT4GJFtX+mSc6p2dRL9vpmISp3RXfH6GOVq2pI=
X-Gm-Gg: AZFdTZf0CNkfVPK3oy+gPXhIP2B4yM8O98581uxcIN8DupJo5b+ZTO2exDcQZMUDD3W
	BGD1c1B/cVq4Gt9HQrtF97fc+FfcCilREeWsCi2DB1HTiYAD/Fr0DHbs32PrQZRkKlSrCVvXWU5
	m7fcLKJjzT2COya9XrlntbjT4Xea+YGN1QeKnHOornGX0yTGG5cKrMbwsnq6y35cxVeO9cyfy5J
	IHMCh25Nn3I8edFnjBJQiLcxhqV+9x+U9XuI2UqC8GJyaDZ0YoeGAVLy/7APHyq8/yJQqRFzKfl
	2nJvKJ9/Rp+N//Yo9qsjQmA8tIX2cAqw8NtnPgi085avK8J50VODU4Vm2ZvvhP0PpfmYRKM6vA6
	47r/l9TCI+8e5z96co4HsQ0scl69Z2PIhmkcEmeLeoEGz8bVFZKQ7E6PWwbodwX1zEaTDbrTrLg
	Hj8/1H7KkqXPTVM+JYAe1JtKR6GOqv6CZJdUoFbAOF07cEmvl5nIKeK2vrwttBZru432XEKhjt/
	+goGpAvsfMCJ1jYJb9z49lz/OVwzejqj+VBjSaNOhUrgZYxPfRup/8V6w/pclJSkeXK7dpO4yB7
	GrtiYRFEBLwDWG01pRZabpRumGx3W6QtkinmFzqNlYtBBriL4K/ZItlpzq9KQJ6WDkw7UFoKyUt
	STESIV4WvNr7hT9NcdT8+fEyW
X-Received: by 2002:a05:6a21:328b:b0:424:9fc7:c5d6 with SMTP id adf61e73a8af0-430dd51e5e8mr17966288637.28.1798447847747;
        Mon, 28 Dec 2026 00:50:47 -0800 (PST)
Received: from FJ7FR2JRQ3.ramaxel.com ([63.216.146.178])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4533f8d57sm10190731a12.25.2026.12.28.00.50.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 00:50:47 -0800 (PST)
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
Subject: [RFC PATCH 3/5] lib/crypto: riscv/gf128hash: Use clmul for GHASH and POLYVAL
Date: Mon, 28 Dec 2026 16:50:20 +0800
Message-ID: <20261228085016.2822-10-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
References: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_005048_914636_C1D036CC 
X-CRM114-Status: GOOD (  16.22  )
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

RV64 CPUs can provide carry-less multiplication without vector
crypto.  Use clmul and clmulh for the 64-bit products in GHASH and
POLYVAL, keeping the existing field reduction shared.  This covers
the hashes used by AES-GCM and HCTR2.

CRYPTO_LIB_GF128HASH_ARCH used to imply that the Zvkg implementation
could be built on RISC-V.  Factor its vector crypto toolchain and
fast unaligned vector access requirements into the hidden symbol
CRYPTO_LIB_RISCV_VECTOR.  Use it to guard the assembly, the vector
dispatch and the extra raw GHASH key.  With RISCV_ISA_ZBC enabled,
RV64 builds can now include the scalar backend independently.

Reuse the same condition for AES, ChaCha, SHA-512 and SM3.  This
keeps their existing build requirements in one place without
changing which implementations they build.

Prefer Zvkg for GHASH when usable.  Select the scalar product on
CPUs with Zkt and either Zbc or Zbkc, both of which provide the two
instructions.  Keep the feature checks outside the block loops.

Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 include/crypto/gf128hash.h   |  2 +-
 lib/crypto/Kconfig           | 19 +++++------
 lib/crypto/Makefile          |  2 +-
 lib/crypto/gf128hash.c       | 19 +++++++----
 lib/crypto/riscv/gf128hash.h | 65 ++++++++++++++++++++++++++++++++++--
 5 files changed, 86 insertions(+), 21 deletions(-)

diff --git a/include/crypto/gf128hash.h b/include/crypto/gf128hash.h
index 5c38fc38fd9c..ae148e0c767b 100644
--- a/include/crypto/gf128hash.h
+++ b/include/crypto/gf128hash.h
@@ -85,7 +85,7 @@ struct ghash_key {
 	/** @htable: GHASH key format used by the POWER8 assembly code */
 	u64 htable[4][2];
 #elif defined(CONFIG_CRYPTO_LIB_GF128HASH_ARCH) && \
-	(defined(CONFIG_RISCV) || defined(CONFIG_S390))
+	(defined(CONFIG_CRYPTO_LIB_RISCV_VECTOR) || defined(CONFIG_S390))
 	/** @h_raw: The hash key H, in GHASH format */
 	u8 h_raw[GHASH_BLOCK_SIZE];
 #endif
diff --git a/lib/crypto/Kconfig b/lib/crypto/Kconfig
index 99bddf3b2806..7822eab3d38c 100644
--- a/lib/crypto/Kconfig
+++ b/lib/crypto/Kconfig
@@ -10,6 +10,10 @@ config CRYPTO_LIB_UTILS
 config CRYPTO_LIB_RISCV_ZBB
 	def_bool RISCV && 64BIT && RISCV_ISA_ZBB && TOOLCHAIN_HAS_ZBB && !KMSAN
 
+config CRYPTO_LIB_RISCV_VECTOR
+	def_bool RISCV && 64BIT && TOOLCHAIN_HAS_VECTOR_CRYPTO && \
+		 RISCV_EFFICIENT_VECTOR_UNALIGNED_ACCESS
+
 config CRYPTO_LIB_AES
 	tristate
 	# Select dependencies of modes that are part of libaes.
@@ -22,8 +26,7 @@ config CRYPTO_LIB_AES_ARCH
 	default y if ARM
 	default y if ARM64
 	default y if PPC && (SPE || (PPC64 && VSX))
-	default y if RISCV && 64BIT && TOOLCHAIN_HAS_VECTOR_CRYPTO && \
-		     RISCV_EFFICIENT_VECTOR_UNALIGNED_ACCESS
+	default y if CRYPTO_LIB_RISCV_VECTOR
 	default y if S390
 	default y if SPARC64
 	default y if X86
@@ -119,8 +122,7 @@ config CRYPTO_LIB_CHACHA_ARCH
 	default y if ARM64
 	default y if MIPS && CPU_MIPS32_R2
 	default y if PPC64 && CPU_LITTLE_ENDIAN && VSX
-	default y if RISCV && 64BIT && TOOLCHAIN_HAS_VECTOR_CRYPTO && \
-		     RISCV_EFFICIENT_VECTOR_UNALIGNED_ACCESS
+	default y if CRYPTO_LIB_RISCV_VECTOR
 	default y if S390
 	default y if X86_64
 
@@ -158,8 +160,7 @@ config CRYPTO_LIB_GF128HASH_ARCH
 	default y if ARM && KERNEL_MODE_NEON
 	default y if ARM64
 	default y if PPC64 && VSX
-	default y if RISCV && 64BIT && TOOLCHAIN_HAS_VECTOR_CRYPTO && \
-		     RISCV_EFFICIENT_VECTOR_UNALIGNED_ACCESS
+	default y if CRYPTO_LIB_RISCV_VECTOR || (64BIT && RISCV_ISA_ZBC)
 	default y if S390
 	default y if X86_64
 
@@ -276,8 +277,7 @@ config CRYPTO_LIB_SHA512_ARCH
 	default y if ARM && !CPU_V7M
 	default y if ARM64
 	default y if MIPS && CPU_CAVIUM_OCTEON && CPU_BIG_ENDIAN
-	default y if RISCV && 64BIT && TOOLCHAIN_HAS_VECTOR_CRYPTO && \
-		     RISCV_EFFICIENT_VECTOR_UNALIGNED_ACCESS
+	default y if CRYPTO_LIB_RISCV_VECTOR
 	default y if S390
 	default y if SPARC64
 	default y if X86_64
@@ -305,6 +305,5 @@ config CRYPTO_LIB_SM3_ARCH
 	bool
 	depends on CRYPTO_LIB_SM3 && !UML
 	default y if ARM64
-	default y if RISCV && 64BIT && TOOLCHAIN_HAS_VECTOR_CRYPTO && \
-		     RISCV_EFFICIENT_VECTOR_UNALIGNED_ACCESS
+	default y if CRYPTO_LIB_RISCV_VECTOR
 	default y if X86_64
diff --git a/lib/crypto/Makefile b/lib/crypto/Makefile
index 1ef622fa85ee..bd6cb3da7240 100644
--- a/lib/crypto/Makefile
+++ b/lib/crypto/Makefile
@@ -41,7 +41,7 @@ targets += powerpc/ghashp8-ppc.S
 OBJECT_FILES_NON_STANDARD_powerpc/ghashp8-ppc.o := y
 endif
 
-libgf128hash-$(CONFIG_RISCV) += riscv/ghash-riscv64-zvkg.o
+libgf128hash-$(CONFIG_CRYPTO_LIB_RISCV_VECTOR) += riscv/ghash-riscv64-zvkg.o
 libgf128hash-$(CONFIG_X86_64) += x86/gf128hash-pclmul.o \
 				 x86/gf128hash-vpclmul-avx2.o \
 				 x86/gf128hash-vpclmul-avx512.o
diff --git a/lib/crypto/gf128hash.c b/lib/crypto/gf128hash.c
index 5b8ae98cafed..9668eda6c0e9 100644
--- a/lib/crypto/gf128hash.c
+++ b/lib/crypto/gf128hash.c
@@ -170,8 +170,9 @@ static void clmul64(u64 a, u64 b, u64 *out_lo, u64 *out_hi)
 #endif /* !CONFIG_ARCH_SUPPORTS_INT128 */
 
 /* Compute @a = @a * @b * x^-128 in the POLYVAL field. */
-static void __maybe_unused
-polyval_mul_generic(struct polyval_elem *a, const struct polyval_elem *b)
+static __always_inline void
+polyval_mul_core(struct polyval_elem *a, const struct polyval_elem *b,
+		 void (*mul)(u64, u64, u64 *, u64 *))
 {
 	u64 c0, c1, c2, c3, mi0, mi1;
 
@@ -179,10 +180,10 @@ polyval_mul_generic(struct polyval_elem *a, const struct polyval_elem *b)
 	 * Carryless-multiply @a by @b using Karatsuba multiplication.  Store
 	 * the 256-bit product in @c0 (low) through @c3 (high).
 	 */
-	clmul64(le64_to_cpu(a->lo), le64_to_cpu(b->lo), &c0, &c1);
-	clmul64(le64_to_cpu(a->hi), le64_to_cpu(b->hi), &c2, &c3);
-	clmul64(le64_to_cpu(a->lo ^ a->hi), le64_to_cpu(b->lo ^ b->hi),
-		&mi0, &mi1);
+	mul(le64_to_cpu(a->lo), le64_to_cpu(b->lo), &c0, &c1);
+	mul(le64_to_cpu(a->hi), le64_to_cpu(b->hi), &c2, &c3);
+	mul(le64_to_cpu(a->lo ^ a->hi), le64_to_cpu(b->lo ^ b->hi),
+	    &mi0, &mi1);
 	mi0 ^= c0 ^ c2;
 	mi1 ^= c1 ^ c3;
 	c1 ^= mi0;
@@ -220,6 +221,12 @@ polyval_mul_generic(struct polyval_elem *a, const struct polyval_elem *b)
 	a->hi = cpu_to_le64(c3);
 }
 
+static void __maybe_unused
+polyval_mul_generic(struct polyval_elem *a, const struct polyval_elem *b)
+{
+	polyval_mul_core(a, b, clmul64);
+}
+
 static void __maybe_unused ghash_blocks_generic(struct polyval_elem *acc,
 						const struct polyval_elem *key,
 						const u8 *data, size_t nblocks)
diff --git a/lib/crypto/riscv/gf128hash.h b/lib/crypto/riscv/gf128hash.h
index 4301a0384f60..6a03171df22b 100644
--- a/lib/crypto/riscv/gf128hash.h
+++ b/lib/crypto/riscv/gf128hash.h
@@ -1,12 +1,48 @@
 /* SPDX-License-Identifier: GPL-2.0-only */
 /*
- * GHASH, RISC-V optimized
+ * GHASH and POLYVAL, RISC-V optimized
  *
  * Copyright (C) 2023 VRULL GmbH
  * Copyright (C) 2023 SiFive, Inc.
  * Copyright 2026 Google LLC
  */
 
+#include <asm/cpufeature.h>
+
+#ifdef CONFIG_RISCV_ISA_ZBC
+static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_clmul);
+
+static __always_inline void riscv_clmul64(u64 a, u64 b, u64 *lo, u64 *hi)
+{
+	/* The first result must not clobber either input to clmulh. */
+	asm (".option push\n\t"
+	     ".option arch, +zbc\n\t"
+	     "clmul %0, %2, %3\n\t"
+	     "clmulh %1, %2, %3\n\t"
+	     ".option pop"
+	     : "=&r" (*lo), "=r" (*hi) : "r" (a), "r" (b));
+}
+
+#define polyval_blocks_arch polyval_blocks_arch
+static void polyval_blocks_arch(struct polyval_elem *acc,
+				const struct polyval_key *key,
+				const u8 *data, size_t nblocks)
+{
+	if (!static_branch_likely(&have_clmul)) {
+		polyval_blocks_generic(acc, &key->h, data, nblocks);
+		return;
+	}
+
+	do {
+		acc->lo ^= get_unaligned((__le64 *)data);
+		acc->hi ^= get_unaligned((__le64 *)(data + 8));
+		polyval_mul_core(acc, &key->h, riscv_clmul64);
+		data += POLYVAL_BLOCK_SIZE;
+	} while (--nblocks);
+}
+#endif
+
+#ifdef CONFIG_CRYPTO_LIB_RISCV_VECTOR
 #include <asm/simd.h>
 #include <asm/vector.h>
 
@@ -26,12 +62,14 @@ static void ghash_preparekey_arch(struct ghash_key *key,
 	/* Save key in GHASH format for zvkg */
 	memcpy(key->h_raw, raw_key, GHASH_BLOCK_SIZE);
 }
+#endif
 
 #define ghash_blocks_arch ghash_blocks_arch
 static void ghash_blocks_arch(struct polyval_elem *acc,
 			      const struct ghash_key *key,
 			      const u8 *data, size_t nblocks)
 {
+#ifdef CONFIG_CRYPTO_LIB_RISCV_VECTOR
 	if (static_branch_likely(&have_zvkg) && likely(may_use_simd())) {
 		u8 ghash_acc[GHASH_BLOCK_SIZE];
 
@@ -43,15 +81,36 @@ static void ghash_blocks_arch(struct polyval_elem *acc,
 
 		ghash_acc_to_polyval(ghash_acc, acc);
 		memzero_explicit(ghash_acc, sizeof(ghash_acc));
-	} else {
-		ghash_blocks_generic(acc, &key->h, data, nblocks);
+		return;
+	}
+#endif
+#ifdef CONFIG_RISCV_ISA_ZBC
+	if (static_branch_likely(&have_clmul)) {
+		do {
+			acc->lo ^= cpu_to_le64(get_unaligned_be64(data + 8));
+			acc->hi ^= cpu_to_le64(get_unaligned_be64(data));
+			polyval_mul_core(acc, &key->h, riscv_clmul64);
+			data += GHASH_BLOCK_SIZE;
+		} while (--nblocks);
+		return;
 	}
+#endif
+	ghash_blocks_generic(acc, &key->h, data, nblocks);
 }
 
 #define gf128hash_mod_init_arch gf128hash_mod_init_arch
 static void gf128hash_mod_init_arch(void)
 {
+#ifdef CONFIG_RISCV_ISA_ZBC
+	/* Zbkc provides both halves of the product too. */
+	if ((riscv_isa_extension_available(NULL, ZBC) ||
+	     riscv_isa_extension_available(NULL, ZBKC)) &&
+	    riscv_isa_extension_available(NULL, ZKT))
+		static_branch_enable(&have_clmul);
+#endif
+#ifdef CONFIG_CRYPTO_LIB_RISCV_VECTOR
 	if (riscv_isa_extension_available(NULL, ZVKG) &&
 	    riscv_vector_vlen() >= 128)
 		static_branch_enable(&have_zvkg);
+#endif
 }

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
