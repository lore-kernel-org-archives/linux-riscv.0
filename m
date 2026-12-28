Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2891B606A31F
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 08:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=efhTIJpR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=dC/nQFIE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OlaYk49BsOI7vLrV1O2zmPR5H8BP2e5Dif8QgW2z2Ag=; b=efhTIJpRuXi2LO+p3zIDUOOv4q
	bsuV4azbgZZNwH3P3eLSvtAaehu8veTKrc1ao/c+rq5ExzGaVXCJ/aGdBOxqEEqoQJzN6bwSM6NDb
	T5KQ29Rkp0ZKEmoQJnEwBAgXxCEJF3s8oO7Yv1jqIZAYLGlBORqSyV091ZmMDgacpC21HYEcEsfYj
	NRQpjNGRy/RpcrmsQHLjwHSPRN4zxlfeBp3a+JLHpikC+WJ/OaZfPZ46aTbeYwV4oYUtyrR1p9Qjd
	mIdM/ITNhpbGrDHsd4Dg1PZWRNXh8rLTV0H7n0IlhdNg9NmYGEUu0yrP0LA79p/9Fj7gVxRyuhufl
	lchfz40Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi6RI-00000001pUc-2hYa;
	Mon, 28 Dec 2026 08:50:44 +0000
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi6RG-00000001pU7-2yBg
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 08:50:43 +0000
Received: by mail-pg1-x534.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so1946788a12.0
        for <linux-riscv@lists.infradead.org>; Mon, 28 Dec 2026 00:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798447842; x=1799052642; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1t6k82KVPL4gpK/u3x0KHQ9uBnumvUIf/mqZaLPZ8l0=;
        b=dC/nQFIEagpPM72XxuXB85b53UksSsr71g8AFXTP4dtbLI6BO4u9LIyQRlL55wvRPB
         PbA/lNQcz43qLsuB2Cu6/FSQbuf9RkJ8LdDNgqxWInq5tfdzwaw/3FxQTyjgWrctwNLH
         WWhDbnQ3Kdk1g5bGhT2nAgc2KfCPgEvqYmPPw3odklS4tbSXgqdzKQ+pAULeZ/cSBU3U
         Oq2qJkl+h6pCNbQjHoJ1z4Ax3b80//KNYA6Pix9q4knTpu55zXmUEWUikGdgUmBl/zwx
         fwpspmJkUON7W543UzRaGxnxkc8q61s4g9DqlBJT3AVDL4uD8dQss1P98YhwAUNltEmj
         BAtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447842; x=1799052642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1t6k82KVPL4gpK/u3x0KHQ9uBnumvUIf/mqZaLPZ8l0=;
        b=fFUoE/uk4QdC1z9mvx26xUte8eQryka7FBfdruq/AREbjKQrYwsZ7kz6OA8eWcxf4l
         96hASQthotzwLGG67Ri6LkLBoFktBZwmhLOlPOC/em+iOXyTt0S3glV9uRn+HhdM+78h
         xfeKWh6hCi1yvz4tjUE8YX/07A3oqRSX18VLYcH8gbrUA/5ejk0TG2ATbmGA+Ftgbyfy
         5JahZjHtABWu63dEg2yNHbXlj226KeOE6fW/HAEYyIhlrL8yIXsupWzpqwtQSm+bDqnv
         uOwLiKG2XpO8lXuNF6M6FLQO6ceA57axz9JNaBB+HWBrQWV8IihEl+cFmNpJhjOCgHw8
         2d9A==
X-Gm-Message-State: AB4q+uHG/BhV3J7M5kUSNjeJJ3fXXMRMiLWoEwNpG2/d8zK80yMVQvSj
	8ap6KjcaKcEGiRBiIRg4onLTpuZVpqp8DW1NG2zYGa5WGHhbfMO97FIb02n2B+Xj96btbVGzDA2
	WfMDY
X-Gm-Gg: AZFdTZf3ef9sYLssha4Zc6EE6pXs36LhfaRgQApQTrZndZGGkxBMCCVSORtgQtJS90S
	PyBCyYD+jm01LdmdiRE2APY9qALoECThkIRevnbgdTAvV6GarBy3SM+adfiguk2OCu6CjWTGueF
	Il8GJjZxAN9vZgQDtL39GW/e5/VWR3aALTvT8zNuCdg3zkPL2E+GPQHe5nU226iNEBu9CPEhPUC
	4BnC4RpMIcUSmiDuAau1JnNAYUWi9oVqKlmyjbnvhtLqlrmAyStnu9eROQlj08P8mJzBj27QICD
	Zzz4sWtQiAko2qKTJSSvzcy5glcb5Z1AANx1DHp1Ai3x3JDK6JGCHBLGgT1riKRSdoQ8h0r/gKd
	qtCIPwLvfp52l54HMfEFY4NIhs59O1rcj8Sio1prrRGG6xBpSFKMGslyOtLjQkxQx02lqxOa2Px
	bs8auIPBLNogkuIOWuJCr8BJuo7+UXNFG1pJw+dS6h0ihhFEsfKeBIR7OnKE+E+wSpxYjCCWY8/
	BKkQyttIU3a2jOW3v7NQX2Fm2IwGDja2gMzyemiT7magh0NYCvkP5DO0h3/ghcQdCCDhwthrT5d
	WQasPBehN7vRV68OQAp9ves8su/3RPQY7nSfFBlUdcMeF2LeqrQBmMxB352fJbeCVRRwmdtH0le
	Dz2lE1tlBprSvALSsAsX2sPYD
X-Received: by 2002:a05:6a20:3d07:b0:423:fc03:6a41 with SMTP id adf61e73a8af0-430dd12ba22mr18782190637.13.1798447841931;
        Mon, 28 Dec 2026 00:50:41 -0800 (PST)
Received: from FJ7FR2JRQ3.ramaxel.com ([63.216.146.178])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4533f8d57sm10190731a12.25.2026.12.28.00.50.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 00:50:41 -0800 (PST)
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
Subject: [RFC PATCH 2/5] lib/crypto: riscv/chacha: Use Zbb for single-block ChaCha20
Date: Mon, 28 Dec 2026 16:50:19 +0800
Message-ID: <20261228085016.2822-9-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
References: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_005042_759372_95179A6F 
X-CRM114-Status: GOOD (  22.65  )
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

The kernel RNG calls chacha20_block() directly.  It bypasses the
stream cipher implementation and needs the block function built in
even when CRYPTO_LIB_CHACHA is disabled or built as a module.

Add CRYPTO_LIB_RISCV_ZBB as a hidden build condition independent of
the stream cipher.  Enable it on RV64 when RISCV_ISA_ZBB and
TOOLCHAIN_HAS_ZBB are set and KMSAN is disabled.

Compile the existing block code a second time with Zbb and a fixed
count of 20 rounds so the compiler can use roriw.  Exclude this
object from LTO and keep the dispatcher in the generic object.
Use the generic path until alternatives enable both Zbb and Zkt.

Add a KUnit test that compares the output and final state with
chacha_block_generic(), including counter wrap.  Offset the output
by one byte from a four-byte boundary to exercise unaligned stores.

Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 include/crypto/chacha.h           |  5 +++
 lib/crypto/Kconfig                |  4 +++
 lib/crypto/Makefile               |  5 +++
 lib/crypto/chacha-block-generic.c | 51 +++++++++++++++++++++++--------
 lib/crypto/riscv/zbb.h            | 13 ++++++++
 lib/crypto/tests/chacha_kunit.c   | 19 ++++++++++++
 6 files changed, 85 insertions(+), 12 deletions(-)
 create mode 100644 lib/crypto/riscv/zbb.h

diff --git a/include/crypto/chacha.h b/include/crypto/chacha.h
index 80b0c337b99e..e4e25539e876 100644
--- a/include/crypto/chacha.h
+++ b/include/crypto/chacha.h
@@ -40,11 +40,16 @@ struct chacha_state {
 
 void chacha_block_generic(struct chacha_state *state,
 			  u8 out[at_least CHACHA_BLOCK_SIZE], int nrounds);
+
+#ifdef CONFIG_CRYPTO_LIB_RISCV_ZBB
+void chacha20_block(struct chacha_state *state, u8 out[at_least CHACHA_BLOCK_SIZE]);
+#else
 static inline void chacha20_block(struct chacha_state *state,
 				  u8 out[at_least CHACHA_BLOCK_SIZE])
 {
 	chacha_block_generic(state, out, 20);
 }
+#endif
 
 void hchacha_block_generic(const struct chacha_state *state,
 			   u32 out[at_least HCHACHA_OUT_WORDS], int nrounds);
diff --git a/lib/crypto/Kconfig b/lib/crypto/Kconfig
index 1a5ca6409756..99bddf3b2806 100644
--- a/lib/crypto/Kconfig
+++ b/lib/crypto/Kconfig
@@ -6,6 +6,10 @@ config CRYPTO_HASH_INFO
 config CRYPTO_LIB_UTILS
 	tristate
 
+# chacha20_block() is built in even when the stream cipher is a module.
+config CRYPTO_LIB_RISCV_ZBB
+	def_bool RISCV && 64BIT && RISCV_ISA_ZBB && TOOLCHAIN_HAS_ZBB && !KMSAN
+
 config CRYPTO_LIB_AES
 	tristate
 	# Select dependencies of modes that are part of libaes.
diff --git a/lib/crypto/Makefile b/lib/crypto/Makefile
index ccd702f58f3d..1ef622fa85ee 100644
--- a/lib/crypto/Makefile
+++ b/lib/crypto/Makefile
@@ -141,6 +141,11 @@ endif
 
 # chacha20_block() is used by the /dev/random driver which is always builtin
 obj-y += chacha-block-generic.o
+obj-$(CONFIG_CRYPTO_LIB_RISCV_ZBB) += riscv/chacha20-zbb.o
+CFLAGS_riscv/chacha20-zbb.o += $(KBUILD_BASE_ISA)_zbb -DRISCV_ZBB_VARIANT
+CFLAGS_REMOVE_riscv/chacha20-zbb.o += $(CC_FLAGS_LTO)
+$(obj)/riscv/chacha20-zbb.o: $(src)/chacha-block-generic.c FORCE
+	$(call if_changed_rule,cc_o_c)
 
 obj-$(CONFIG_CRYPTO_LIB_CHACHA) += libchacha.o
 libchacha-y := chacha.o
diff --git a/lib/crypto/chacha-block-generic.c b/lib/crypto/chacha-block-generic.c
index 4a6d627580cb..d5304bcb5ab4 100644
--- a/lib/crypto/chacha-block-generic.c
+++ b/lib/crypto/chacha-block-generic.c
@@ -12,6 +12,9 @@
 #include <linux/kernel.h>
 #include <linux/string.h>
 #include <linux/unaligned.h>
+#ifdef CONFIG_CRYPTO_LIB_RISCV_ZBB
+#include "riscv/zbb.h"
+#endif
 
 static void chacha_permute(struct chacha_state *state, int nrounds)
 {
@@ -64,18 +67,8 @@ static void chacha_permute(struct chacha_state *state, int nrounds)
 	}
 }
 
-/**
- * chacha_block_generic - generate one keystream block and increment block counter
- * @state: input state matrix
- * @out: output keystream block
- * @nrounds: number of rounds (20 or 12; 20 is recommended)
- *
- * This is the ChaCha core, a function from 64-byte strings to 64-byte strings.
- * The caller has already converted the endianness of the input.  This function
- * also handles incrementing the block counter in the input matrix.
- */
-void chacha_block_generic(struct chacha_state *state,
-			  u8 out[CHACHA_BLOCK_SIZE], int nrounds)
+static void chacha_block_core(struct chacha_state *state,
+			      u8 out[CHACHA_BLOCK_SIZE], int nrounds)
 {
 	struct chacha_state permuted_state = *state;
 	int i;
@@ -90,8 +83,41 @@ void chacha_block_generic(struct chacha_state *state,
 
 	chacha_zeroize_state(&permuted_state);
 }
+
+#ifdef RISCV_ZBB_VARIANT
+void chacha20_block_zbb(struct chacha_state *state, u8 *out)
+{
+	chacha_block_core(state, out, 20);
+}
+#else
+/**
+ * chacha_block_generic - generate one keystream block and increment block counter
+ * @state: input state matrix
+ * @out: output keystream block
+ * @nrounds: number of rounds (20 or 12; 20 is recommended)
+ *
+ * This is the ChaCha core, a function from 64-byte strings to 64-byte strings.
+ * The caller has already converted the endianness of the input.  This function
+ * also handles incrementing the block counter in the input matrix.
+ */
+void chacha_block_generic(struct chacha_state *state,
+			  u8 out[CHACHA_BLOCK_SIZE], int nrounds)
+{
+	chacha_block_core(state, out, nrounds);
+}
 EXPORT_SYMBOL(chacha_block_generic);
 
+#ifdef CONFIG_CRYPTO_LIB_RISCV_ZBB
+void chacha20_block(struct chacha_state *state, u8 out[CHACHA_BLOCK_SIZE])
+{
+	if (riscv_use_zbb())
+		chacha20_block_zbb(state, out);
+	else
+		chacha_block_generic(state, out, 20);
+}
+EXPORT_SYMBOL(chacha20_block);
+#endif
+
 /**
  * hchacha_block_generic - abbreviated ChaCha core, for XChaCha
  * @state: input state matrix
@@ -116,3 +142,4 @@ void hchacha_block_generic(const struct chacha_state *state,
 	chacha_zeroize_state(&permuted_state);
 }
 EXPORT_SYMBOL(hchacha_block_generic);
+#endif /* !RISCV_ZBB_VARIANT */
diff --git a/lib/crypto/riscv/zbb.h b/lib/crypto/riscv/zbb.h
new file mode 100644
index 000000000000..aa4b56afcbad
--- /dev/null
+++ b/lib/crypto/riscv/zbb.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+#include <asm/cpufeature.h>
+
+/* Unpatched alternatives select the generic path during early boot. */
+static __always_inline bool riscv_use_zbb(void)
+{
+	return riscv_has_extension_likely(RISCV_ISA_EXT_ZBB) &&
+	       riscv_has_extension_likely(RISCV_ISA_EXT_ZKT);
+}
+
+struct chacha_state;
+
+void chacha20_block_zbb(struct chacha_state *state, u8 *out);
diff --git a/lib/crypto/tests/chacha_kunit.c b/lib/crypto/tests/chacha_kunit.c
index 2e002e46976e..00cfb782cead 100644
--- a/lib/crypto/tests/chacha_kunit.c
+++ b/lib/crypto/tests/chacha_kunit.c
@@ -252,7 +252,26 @@ static void benchmark_chacha(struct kunit *test)
 	}
 }
 
+static void test_chacha20_block(struct kunit *test)
+{
+	struct chacha_state state, ref;
+	u8 out[CHACHA_BLOCK_SIZE + 1] __aligned(4);
+	u8 expected[CHACHA_BLOCK_SIZE];
+
+	for (int i = 0; i < 64; i++) {
+		rand_state(&state);
+		if (i == 0)
+			state.x[12] = U32_MAX;
+		ref = state;
+		chacha_block_generic(&ref, expected, 20);
+		chacha20_block(&state, out + 1);
+		KUNIT_ASSERT_MEMEQ(test, expected, out + 1, sizeof(expected));
+		KUNIT_ASSERT_MEMEQ(test, &ref, &state, sizeof(ref));
+	}
+}
+
 static struct kunit_case chacha_test_cases[] = {
+	KUNIT_CASE(test_chacha20_block),
 	KUNIT_CASE(test_chacha_rfc7539),
 	KUNIT_CASE(test_chacha_all_lengths),
 	KUNIT_CASE(test_chacha_random),

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
