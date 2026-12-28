Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60ABF606A31F
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 08:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QQAEcOtl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=S1k2Sqvd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=u+Zvgg8xlO4P1eFAKzFvnWVzdtu13ziLoLRuVghYiK8=; b=QQAEcOtl6txqHFdxUr4HQHeYYS
	ozs+ffZppAWXEfzewVBC5zR+18Bkvlua1vUKWVu3gEw6q4g2P/QB0GUMWNLY/5IpbvnixpwQBbiwq
	KGn0RqE3bkbT0ELnECCAX9KjtV/9PXYaRf/oRdcANyQDR00plEi7tThei21kVVMb/pb3oFxBDElQV
	r5o2w+cY9OSNmH1b5ZlDAvEPel94dOF5Q8q6+UJ/+vboDnpix8kFyY/xJsKGR09QPOdj8dzA67dvM
	tOpnn6B5lpnDKz3PPfmk3MVhttro/rj4Mg9xugPk9Id0m7nE7Nv1VxY4PJAW/SoCYDpa2bkALzFH8
	63SjexiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi6Rb-00000001pee-3rys;
	Mon, 28 Dec 2026 08:51:03 +0000
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi6RY-00000001pci-2wrc
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 08:51:02 +0000
Received: by mail-pg1-x52f.google.com with SMTP id 41be03b00d2f7-ce1525052a1so1782951a12.2
        for <linux-riscv@lists.infradead.org>; Mon, 28 Dec 2026 00:51:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798447860; x=1799052660; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ki4N9RxA+wCxq/ddkiW7vQmxkkHo5Bru7bRDNyLl3UQ=;
        b=S1k2Sqvdn6IAf1zfgUtidvg92iRMwCFcvZ9Mr/wp0l6aMyZFqBoEgfM2WPlonLswUz
         qsGaTRU71nYc+4q1qzOrT/Dzpvi/kx6EyFSKW01r8tVDnxr+Ck66unwVG/b5Upu4Ngps
         Xi9IWzZ1AIipnFXxCwz1pBoqNqyanv+APt8G8qjZQGAjVmVXhDoy1HStrCz2Sa5Qlxat
         aUeQ9YdznwhxTmQIGHKVjo7+axRRx9LsOuiQ0rYY5azcNNQRGbdVEUuZWW+I6ukBe9Tl
         Zlw3opGoRtGHcxucZILoerArHB9ppBZwjNY4mOf2xi/c3c1zw1fCG+EAlzafckWmJRw7
         UDrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447860; x=1799052660;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ki4N9RxA+wCxq/ddkiW7vQmxkkHo5Bru7bRDNyLl3UQ=;
        b=kw6kWKhl3gj2nTNx6FRMCGUmgWZR7I+nriunMphlsyD5eh004XI9ByK6QqyBZ5e6Y4
         eJLc5hTuzMAbL+rDuSwTVP0HlakRNVX9PQJbhFAXXjOjeWg6D25HDSybzIq/r9VSg1B4
         OVBkp5oVr3oK2itkciZgEqNhJFA/inCTMHHDT6u3dDhF/zZ0wGheTK/aeqpTAboIeT1y
         oBN13NMxOOWiU5JO6FxQjnF2/rAM1EHGxVkBnKjh9w/fReTbbEQQg9+uVg/U24e70ljj
         LhNsc0Qcb59tUdbpsHcweh/8lLAfpySVC5i8bTJuIITyWjoUcaYSakUEEe4olH4D5ws0
         s42Q==
X-Gm-Message-State: AB4q+uEX/bgp9Locz8dHZLsEUhkYsnWgQCOA6RpbvFrBLPiBC7zGjeYr
	AKJfFigQLj+Ubo0iIuRoWbgN91FwBQtea0Eijzvx4/rbWXxDGcATK4xIX+M2avwoqzQ=
X-Gm-Gg: AZFdTZd8gMnVukwDjyWk9ZRSiV/QA5xAkyolV+BB1kZAZ/ktfCuKX2n4CGTDFfIUuji
	5eCQEmswu+wSw3SffX2qSUWkzL4jolDPCzAYJOGBswkOA4dgsTuF2s9YGBUYni9L6fkdhZgK3hK
	3qCGHd92VuQy21HGtfCqIuxQXIqzlx5NuAL3YaEAiAgtq2ZC2fcCtHdaReeBtGB1H8vee6HGNgn
	Hloznx+LianHYfzNcmeSYun4327dBORbj22YNQ4FeiVz1TEy9tIdvE80oqzGR7Zmpa7rvZJo/Aq
	QUqJzJvLUv5kADx5Yp7WFd9I2JMCwc/DhcstSyG9vUKA1pwBYAw3jV6AIQRN7ZH6WSt3VWxpMss
	26CCTQAS/7OQeh5TzKpdi20/lpHk/HTQF0eScvB4A/9CRPNxldSd3fYPWFJMWQVBgqLdfwHMfpS
	aGbnuozzYTinkQLZqQoh4Pf6Y7ZBJzrEyS5or/YeFfqaZRy6HLZB2XYL3m9pu7f57UXhsniKvI/
	qCpqzLOAOjId3T6h+jAZpOmNEDvPKpnohN0+BL2WZnY86z7UbWv+NlYMVSngHMqVy5QfhOfU5PX
	cpuBUMbS9Oqp/M+PGIc9hzJtC22eQZOtUJAh2xlVDU3TQJ/1Dw9bwXuWoopYDQDtb+6t89QVBaS
	MZRZkuEhtzKzbPKABeHWn3OV0
X-Received: by 2002:a05:6a21:8b08:b0:40a:50b4:2a4e with SMTP id adf61e73a8af0-430df0da772mr16175648637.34.1798447859663;
        Mon, 28 Dec 2026 00:50:59 -0800 (PST)
Received: from FJ7FR2JRQ3.ramaxel.com ([63.216.146.178])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4533f8d57sm10190731a12.25.2026.12.28.00.50.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 00:50:59 -0800 (PST)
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
Subject: [RFC PATCH 5/5] lib/crypto: riscv/sha256: Use Zbb when vector SHA-2 is unavailable
Date: Mon, 28 Dec 2026 16:50:22 +0800
Message-ID: <20261228085016.2822-12-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
References: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_005100_749278_A5633560 
X-CRM114-Status: GOOD (  15.23  )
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

SHA-256 uses fixed word rotates in both the message schedule and the
compression rounds.  When the CPU lacks vector SHA-2 or the caller
cannot use vector state, Zbb can still implement these rotates with
roriw.

Allow either CRYPTO_LIB_RISCV_VECTOR or CRYPTO_LIB_RISCV_ZBB to
enable CRYPTO_LIB_SHA256_ARCH on RV64.  Build the vector assembly
and the Zbb block loop independently so a scalar build needs no
vector crypto toolchain.  Share the round constants and keep the
message schedule wipe in the common block code.

Prefer the existing vector implementation when usable, then the
Zbb variant on CPUs with Zbb and Zkt, and otherwise fall back to
the generic code.

Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 lib/crypto/Kconfig        |  3 +--
 lib/crypto/Makefile       |  7 ++++++-
 lib/crypto/riscv/sha256.h | 20 ++++++++++++++++++--
 lib/crypto/riscv/zbb.h    |  5 +++++
 lib/crypto/sha256.c       | 29 ++++++++++++++++++++++++-----
 5 files changed, 54 insertions(+), 10 deletions(-)

diff --git a/lib/crypto/Kconfig b/lib/crypto/Kconfig
index 3321e5ac6c49..7c4948e5f148 100644
--- a/lib/crypto/Kconfig
+++ b/lib/crypto/Kconfig
@@ -258,8 +258,7 @@ config CRYPTO_LIB_SHA256_ARCH
 	default y if ARM64
 	default y if MIPS && CPU_CAVIUM_OCTEON && CPU_BIG_ENDIAN
 	default y if PPC && SPE
-	default y if RISCV && 64BIT && TOOLCHAIN_HAS_VECTOR_CRYPTO && \
-		     RISCV_EFFICIENT_VECTOR_UNALIGNED_ACCESS
+	default y if CRYPTO_LIB_RISCV_VECTOR || CRYPTO_LIB_RISCV_ZBB
 	default y if S390
 	default y if SPARC64
 	default y if X86_64
diff --git a/lib/crypto/Makefile b/lib/crypto/Makefile
index 47fd17c441c6..5e9c399b549f 100644
--- a/lib/crypto/Makefile
+++ b/lib/crypto/Makefile
@@ -323,6 +323,11 @@ endif # CONFIG_CRYPTO_LIB_SHA1_ARCH
 
 obj-$(CONFIG_CRYPTO_LIB_SHA256) += libsha256.o
 libsha256-y := sha256.o
+libsha256-$(CONFIG_CRYPTO_LIB_RISCV_ZBB) += riscv/sha256-zbb.o
+CFLAGS_riscv/sha256-zbb.o += $(KBUILD_BASE_ISA)_zbb -DRISCV_ZBB_VARIANT
+CFLAGS_REMOVE_riscv/sha256-zbb.o += $(CC_FLAGS_LTO)
+$(obj)/riscv/sha256-zbb.o: $(src)/sha256.c FORCE
+	$(call if_changed_rule,cc_o_c)
 ifeq ($(CONFIG_CRYPTO_LIB_SHA256_ARCH),y)
 CFLAGS_sha256.o += -I$(src)/$(SRCARCH)
 
@@ -340,7 +345,7 @@ $(obj)/arm64/sha256-core.S: $(src)/arm64/sha2-armv8.pl
 endif
 
 libsha256-$(CONFIG_PPC) += powerpc/sha256-spe-asm.o
-libsha256-$(CONFIG_RISCV) += riscv/sha256-riscv64-zvknha_or_zvknhb-zvkb.o
+libsha256-$(CONFIG_CRYPTO_LIB_RISCV_VECTOR) += riscv/sha256-riscv64-zvknha_or_zvknhb-zvkb.o
 libsha256-$(CONFIG_SPARC) += sparc/sha256_asm.o
 libsha256-$(CONFIG_X86) += x86/sha256-ssse3-asm.o \
 			   x86/sha256-avx2-asm.o \
diff --git a/lib/crypto/riscv/sha256.h b/lib/crypto/riscv/sha256.h
index 1def18b0a4fb..9d3951b68c6d 100644
--- a/lib/crypto/riscv/sha256.h
+++ b/lib/crypto/riscv/sha256.h
@@ -9,6 +9,11 @@
  * Author: Jerry Shih <jerry.shih@sifive.com>
  */
 
+#ifdef CONFIG_CRYPTO_LIB_RISCV_ZBB
+#include "zbb.h"
+#endif
+
+#ifdef CONFIG_CRYPTO_LIB_RISCV_VECTOR
 #include <asm/simd.h>
 #include <asm/vector.h>
 
@@ -17,19 +22,29 @@ static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_extensions);
 asmlinkage void
 sha256_transform_zvknha_or_zvknhb_zvkb(struct sha256_block_state *state,
 				       const u8 *data, size_t nblocks);
+#endif
 
 static void sha256_blocks(struct sha256_block_state *state,
 			  const u8 *data, size_t nblocks)
 {
+#ifdef CONFIG_CRYPTO_LIB_RISCV_VECTOR
 	if (static_branch_likely(&have_extensions) && likely(may_use_simd())) {
 		kernel_vector_begin();
 		sha256_transform_zvknha_or_zvknhb_zvkb(state, data, nblocks);
 		kernel_vector_end();
-	} else {
-		sha256_blocks_generic(state, data, nblocks);
+		return;
+	}
+#endif
+#ifdef CONFIG_CRYPTO_LIB_RISCV_ZBB
+	if (riscv_use_zbb()) {
+		sha256_blocks_zbb(state, data, nblocks, sha256_K);
+		return;
 	}
+#endif
+	sha256_blocks_generic(state, data, nblocks);
 }
 
+#ifdef CONFIG_CRYPTO_LIB_RISCV_VECTOR
 #define sha256_mod_init_arch sha256_mod_init_arch
 static void sha256_mod_init_arch(void)
 {
@@ -40,3 +55,4 @@ static void sha256_mod_init_arch(void)
 	    riscv_vector_vlen() >= 128)
 		static_branch_enable(&have_extensions);
 }
+#endif
diff --git a/lib/crypto/riscv/zbb.h b/lib/crypto/riscv/zbb.h
index 143a72f9787d..64c8eb123539 100644
--- a/lib/crypto/riscv/zbb.h
+++ b/lib/crypto/riscv/zbb.h
@@ -15,3 +15,8 @@ void chacha20_block_zbb(struct chacha_state *state, u8 *out);
 struct sha3_state;
 
 void sha3_keccakf_zbb(struct sha3_state *state, const u64 *rc);
+
+struct sha256_block_state;
+
+void sha256_blocks_zbb(struct sha256_block_state *state, const u8 *data,
+		       size_t nblocks, const u32 *k);
diff --git a/lib/crypto/sha256.c b/lib/crypto/sha256.c
index e8c346f563c5..2fd326d4d4ed 100644
--- a/lib/crypto/sha256.c
+++ b/lib/crypto/sha256.c
@@ -19,6 +19,9 @@
 #include <linux/wordpart.h>
 #include "fips-sha.h"
 
+#ifdef RISCV_ZBB_VARIANT
+#include "riscv/zbb.h"
+#else
 static const struct sha256_block_state sha224_iv = {
 	.h = {
 		SHA224_H0, SHA224_H1, SHA224_H2, SHA224_H3,
@@ -53,6 +56,7 @@ static const u32 sha256_K[64] = {
 	0x5b9cca4f, 0x682e6ff3, 0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208,
 	0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2,
 };
+#endif
 
 #define Ch(x, y, z) ((z) ^ ((x) & ((y) ^ (z))))
 #define Maj(x, y, z) (((x) & (y)) | ((z) & ((x) | (y))))
@@ -74,14 +78,14 @@ static inline void BLEND_OP(int I, u32 *W)
 #define SHA256_ROUND(i, a, b, c, d, e, f, g, h)                    \
 	do {                                                       \
 		u32 t1, t2;                                        \
-		t1 = h + e1(e) + Ch(e, f, g) + sha256_K[i] + W[i]; \
+		t1 = h + e1(e) + Ch(e, f, g) + k[i] + W[i];        \
 		t2 = e0(a) + Maj(a, b, c);                         \
 		d += t1;                                           \
 		h = t1 + t2;                                       \
 	} while (0)
 
 static void sha256_block_generic(struct sha256_block_state *state,
-				 const u8 *input, u32 W[64])
+				 const u8 *input, u32 W[64], const u32 *k)
 {
 	u32 a, b, c, d, e, f, g, h;
 	int i;
@@ -143,19 +147,33 @@ static void sha256_block_generic(struct sha256_block_state *state,
 }
 
 static void __maybe_unused
-sha256_blocks_generic(struct sha256_block_state *state,
-		      const u8 *data, size_t nblocks)
+sha256_blocks_core(struct sha256_block_state *state, const u8 *data,
+		   size_t nblocks, const u32 *k)
 {
 	u32 W[64];
 
 	do {
-		sha256_block_generic(state, data, W);
+		sha256_block_generic(state, data, W, k);
 		data += SHA256_BLOCK_SIZE;
 	} while (--nblocks);
 
 	memzero_explicit(W, sizeof(W));
 }
 
+#ifdef RISCV_ZBB_VARIANT
+void sha256_blocks_zbb(struct sha256_block_state *state, const u8 *data,
+		       size_t nblocks, const u32 *k)
+{
+	sha256_blocks_core(state, data, nblocks, k);
+}
+#else
+static void __maybe_unused
+sha256_blocks_generic(struct sha256_block_state *state,
+		      const u8 *data, size_t nblocks)
+{
+	sha256_blocks_core(state, data, nblocks, sha256_K);
+}
+
 #if defined(CONFIG_CRYPTO_LIB_SHA256_ARCH) && !defined(__DISABLE_EXPORTS)
 #include "sha256.h" /* $(SRCARCH)/sha256.h */
 #else
@@ -513,3 +531,4 @@ module_exit(sha256_mod_exit);
 
 MODULE_DESCRIPTION("SHA-224, SHA-256, HMAC-SHA224, and HMAC-SHA256 library functions");
 MODULE_LICENSE("GPL");
+#endif /* !RISCV_ZBB_VARIANT */

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
