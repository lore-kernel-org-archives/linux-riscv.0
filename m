Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C03606A682
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 08:51:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dTTqN8Q4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=BDpeunuW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ESKtdOhTUJR4y73xqALHEFHAEI2gikaRiRk39JTAsvA=; b=dTTqN8Q49ILhEqN5jc0VG32HPm
	BFSTiyV3Dmu1U0kTWl6RNCEXZB2t0LVkHxNLl1oiTU14Ku+2c2HLW2pwNnh8Meg6zwlU3iSH7poxk
	pLSuL86jgJNRIs+hddOi2LCaKH8SKVzxj8SIidEUUPXxBvybdnXVFvaAUbB2hSaYptIDSwq6Et5OR
	r3s9gGehw2xc9Jnk6tyIqql5WUYZPBg7RKn1/Gc8O/NqxbRU7XcAKcxI8ekur+gZD1IxbPIaqt+l8
	2ABCXf+mBOLbyJ8x2Ei2l8+PCZM9Yl0D8rKiTiSO5NqO/EUW/fY2fQznGmCGoyFKdH4qimv8TSlMd
	fHDrc5jQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi6RU-00000001pZq-3Rzt;
	Mon, 28 Dec 2026 08:50:56 +0000
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi6RS-00000001pY1-2ZTr
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 08:50:56 +0000
Received: by mail-pg1-x529.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so1946836a12.0
        for <linux-riscv@lists.infradead.org>; Mon, 28 Dec 2026 00:50:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798447854; x=1799052654; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fBfLEKm7LMCq/P/WNKP8eHJWefoVXOfQupCiMb1SbYI=;
        b=BDpeunuWNuwDC4hRccM5LTEDlW0AB/Q7gVvqWR/rxEH9mk2Bv1lK/0FCz6f33aEItV
         G6Wu2fN6N5dajlOLGKzLUDOqAgUVjpX9kjQkAlsWrlep0RIuGOLRone6ADGJEoa7L2hx
         dbNiw7n8u2hSDEmO0/deH2VW1NsDH4E0UyUytR42jkto2kpKRD4PHdcMr0O5rduK3whR
         I8wtwqf/7/20DSZ3qFN0Y1SVowkv6EiJrCd9XIsVD2YnwBV+LgykLIYFrOTNm3vhm4Ef
         A1BxbvsFse6307FCKd95xWW+ugx5l820jjDzAT2Ulj1Xbhfcw9rm93UiHw7sa3gidobu
         yv/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447854; x=1799052654;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fBfLEKm7LMCq/P/WNKP8eHJWefoVXOfQupCiMb1SbYI=;
        b=QsZ+Eak0kxGDzKeIpHkMooqaFKNTuYvhcPyMETjzaf8JcAJNhANbq9RZGD90qKcuUQ
         QHLnAaHnhNkvyJoL4i9rkdR+igFs4+d+rKTNfJ0j8BBvdPX72fZ4EMNXZ0VQhdUjGd4V
         91CAqvwbdHKjBjdn98JTB8hS4aUMdRgMn2HhwuUk7qopBwcXR+e/xzqAhblkaZqjqt+k
         bkx1CmCSntgpyAuODOQ8v9SvEKm7Y4ZnEAU6q1rDrZ18nqqTQTIIFL97grbk2xRVu/iN
         x9xlLYcz2ELhTlQ+lrZYnkkrkwm3qgq47ck4Q7zLZjwPtOBVjxIuH8UtCHjQWlWNMnFZ
         ByMw==
X-Gm-Message-State: AB4q+uGTA6xJq12DNeO/szRYQXuXGvuACTxH6n3UFTqkMXMtV14sba+W
	azrwWjg3DdvpOJyrsInXaYNpwiTED7zn/t93omOnNXx/5lZ+Gz5TzLUs1XIao+4HMZ2/l5Wcfvz
	oHhJ3
X-Gm-Gg: AZFdTZc11ZONB8Hl3JcC2Qgb4qF8EAshiDPl9RXaeaZKlphVeCuUgZSRObFucKJt7FJ
	rK5RsEo9vlWlnBe1gjbXsfE2+Ym8Nmd99D/+znUNDz+3ehrsg+M/NfsX+yP8Z/u/lD1DrD491C1
	LQx3EAZbNGmC+gZ9PUhT3jf6vzCAgCokGT7AnePwk5fUjaX7avMj+0L7M6BCbMXgjwihp5w1sFW
	VMExtbTve7DtCp6dSTUSGrw/1e9fZ7mvSqOWpf08c7Bpqu5rlp5xM0yBPybot55v0iqg2LwSsAn
	ZQ7Lqn1XBzEU/5pUjPVzFxIL7zdm2Xm/XOzAaJ9+r9tk3n+zZtemdr6cxB07aQ3KNpjKYuaZB5e
	c3HMJxLZL2jH7B046AbLutZGWbZAA0ocHr4YLBCo961USCZ2GQbWvkH6uPvISu9T0aaVTrCfc81
	7x4bfldyk5SJ8ScZ4JARLXRSQwcSyaLYc0SkczbZhyAWWzvCImj68WaJHA8pSXldECj5RzMhpMS
	22mygqk+FboBeDk9yr3hWN6ATPASZa6LsgKPQBtcSh3jP7o5X8Sl4TWNYyQ06crfF2T5OpYT+/H
	vGyjaxxQrsGxSQJ5wcM9GFz2bUlVyANuF01Mze8AKELePtWZrjPlnY2cb0Yg4dPLn6MVtWZjAE4
	nrUnUBN7iE//TAvqjwEP7OfZ9
X-Received: by 2002:a05:6372:45a4:b0:42e:331a:b9ed with SMTP id adf61e73a8af0-430ddb12d60mr19586874637.41.1798447853534;
        Mon, 28 Dec 2026 00:50:53 -0800 (PST)
Received: from FJ7FR2JRQ3.ramaxel.com ([63.216.146.178])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4533f8d57sm10190731a12.25.2026.12.28.00.50.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 00:50:53 -0800 (PST)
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
Subject: [RFC PATCH 4/5] lib/crypto: riscv/sha3: Use Zbb for the Keccak-f permutation
Date: Mon, 28 Dec 2026 16:50:21 +0800
Message-ID: <20261228085016.2822-11-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
References: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_005054_662677_99E4C51F 
X-CRM114-Status: GOOD (  19.77  )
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

Keccak-f uses fixed rotations in the rho step and bitwise AND with
an inverted operand in the chi step.  Zbb provides rori and andn
for these operations.

Use CRYPTO_LIB_RISCV_ZBB to enable CRYPTO_LIB_SHA3_ARCH on RV64
when the SHA-3 library is built.  Compile just the permutation a
second time and inline the round in the Zbb variant.  Pass in the
existing round constants so both implementations share one table.

Use the new permutation for standalone calls and full-block
absorption when both Zbb and Zkt are present.  For full blocks,
select the implementation once before the loop and absorb each
block with crypto_xor().

Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 lib/crypto/Kconfig      |  1 +
 lib/crypto/Makefile     |  5 +++++
 lib/crypto/riscv/sha3.h | 25 +++++++++++++++++++++++++
 lib/crypto/riscv/zbb.h  |  4 ++++
 lib/crypto/sha3.c       | 29 +++++++++++++++++++++++------
 5 files changed, 58 insertions(+), 6 deletions(-)
 create mode 100644 lib/crypto/riscv/sha3.h

diff --git a/lib/crypto/Kconfig b/lib/crypto/Kconfig
index 7822eab3d38c..3321e5ac6c49 100644
--- a/lib/crypto/Kconfig
+++ b/lib/crypto/Kconfig
@@ -293,6 +293,7 @@ config CRYPTO_LIB_SHA3_ARCH
 	bool
 	depends on CRYPTO_LIB_SHA3 && !UML
 	default y if ARM64
+	default y if CRYPTO_LIB_RISCV_ZBB
 	default y if S390
 
 config CRYPTO_LIB_SM3
diff --git a/lib/crypto/Makefile b/lib/crypto/Makefile
index bd6cb3da7240..47fd17c441c6 100644
--- a/lib/crypto/Makefile
+++ b/lib/crypto/Makefile
@@ -377,6 +377,11 @@ endif # CONFIG_CRYPTO_LIB_SHA512_ARCH
 
 obj-$(CONFIG_CRYPTO_LIB_SHA3) += libsha3.o
 libsha3-y := sha3.o
+libsha3-$(CONFIG_CRYPTO_LIB_RISCV_ZBB) += riscv/sha3-zbb.o
+CFLAGS_riscv/sha3-zbb.o += $(KBUILD_BASE_ISA)_zbb -DRISCV_ZBB_VARIANT
+CFLAGS_REMOVE_riscv/sha3-zbb.o += $(CC_FLAGS_LTO)
+$(obj)/riscv/sha3-zbb.o: $(src)/sha3.c FORCE
+	$(call if_changed_rule,cc_o_c)
 
 ifeq ($(CONFIG_CRYPTO_LIB_SHA3_ARCH),y)
 CFLAGS_sha3.o += -I$(src)/$(SRCARCH)
diff --git a/lib/crypto/riscv/sha3.h b/lib/crypto/riscv/sha3.h
new file mode 100644
index 000000000000..47c3c7ab8fae
--- /dev/null
+++ b/lib/crypto/riscv/sha3.h
@@ -0,0 +1,25 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+#include "zbb.h"
+
+static void sha3_keccakf(struct sha3_state *state)
+{
+	if (riscv_use_zbb())
+		sha3_keccakf_zbb(state, sha3_keccakf_rndc);
+	else
+		sha3_keccakf_generic(state);
+}
+
+static void sha3_absorb_blocks(struct sha3_state *state, const u8 *data,
+			       size_t nblocks, size_t block_size)
+{
+	if (!riscv_use_zbb()) {
+		sha3_absorb_blocks_generic(state, data, nblocks, block_size);
+		return;
+	}
+
+	do {
+		crypto_xor(state->bytes, data, block_size);
+		sha3_keccakf_zbb(state, sha3_keccakf_rndc);
+		data += block_size;
+	} while (--nblocks);
+}
diff --git a/lib/crypto/riscv/zbb.h b/lib/crypto/riscv/zbb.h
index aa4b56afcbad..143a72f9787d 100644
--- a/lib/crypto/riscv/zbb.h
+++ b/lib/crypto/riscv/zbb.h
@@ -11,3 +11,7 @@ static __always_inline bool riscv_use_zbb(void)
 struct chacha_state;
 
 void chacha20_block_zbb(struct chacha_state *state, u8 *out);
+
+struct sha3_state;
+
+void sha3_keccakf_zbb(struct sha3_state *state, const u64 *rc);
diff --git a/lib/crypto/sha3.c b/lib/crypto/sha3.c
index 286a2373c156..c9b74622d3f1 100644
--- a/lib/crypto/sha3.c
+++ b/lib/crypto/sha3.c
@@ -22,12 +22,15 @@
 /*
  * On some 32-bit architectures, such as h8300, GCC ends up using over 1 KB of
  * stack if the round calculation gets inlined into the loop in
- * sha3_keccakf_generic().  On the other hand, on 64-bit architectures with
+ * sha3_permute().  On the other hand, on 64-bit architectures with
  * plenty of [64-bit wide] general purpose registers, not inlining it severely
  * hurts performance.  So let's use 64-bitness as a heuristic to decide whether
  * to inline or not.
  */
-#ifdef CONFIG_64BIT
+#ifdef RISCV_ZBB_VARIANT
+#include "riscv/zbb.h"
+#define SHA3_INLINE __always_inline
+#elif defined(CONFIG_64BIT)
 #define SHA3_INLINE inline
 #else
 #define SHA3_INLINE noinline
@@ -35,6 +38,7 @@
 
 #define SHA3_KECCAK_ROUNDS 24
 
+#ifndef RISCV_ZBB_VARIANT
 static const u64 sha3_keccakf_rndc[SHA3_KECCAK_ROUNDS] = {
 	0x0000000000000001ULL, 0x0000000000008082ULL, 0x800000000000808aULL,
 	0x8000000080008000ULL, 0x000000000000808bULL, 0x0000000080000001ULL,
@@ -45,11 +49,12 @@ static const u64 sha3_keccakf_rndc[SHA3_KECCAK_ROUNDS] = {
 	0x000000000000800aULL, 0x800000008000000aULL, 0x8000000080008081ULL,
 	0x8000000000008080ULL, 0x0000000080000001ULL, 0x8000000080008008ULL
 };
+#endif
 
 /*
  * Perform a single round of Keccak mixing.
  */
-static SHA3_INLINE void sha3_keccakf_one_round_generic(u64 st[25], int round)
+static SHA3_INLINE void sha3_keccakf_one_round_generic(u64 st[25], u64 rc)
 {
 	u64 t[5], tt, bc[5];
 
@@ -152,11 +157,11 @@ static SHA3_INLINE void sha3_keccakf_one_round_generic(u64 st[25], int round)
 	st[24] ^= bc[ 4];
 
 	/* Iota */
-	st[0] ^= sha3_keccakf_rndc[round];
+	st[0] ^= rc;
 }
 
 /* Generic implementation of the Keccak-f[1600] permutation */
-static void sha3_keccakf_generic(struct sha3_state *state)
+static void sha3_permute(struct sha3_state *state, const u64 *rc)
 {
 	/*
 	 * Temporarily convert the state words from little-endian to native-
@@ -168,12 +173,23 @@ static void sha3_keccakf_generic(struct sha3_state *state)
 		state->native_words[i] = le64_to_cpu(state->words[i]);
 
 	for (int round = 0; round < SHA3_KECCAK_ROUNDS; round++)
-		sha3_keccakf_one_round_generic(state->native_words, round);
+		sha3_keccakf_one_round_generic(state->native_words, rc[round]);
 
 	for (int i = 0; i < ARRAY_SIZE(state->words); i++)
 		state->words[i] = cpu_to_le64(state->native_words[i]);
 }
 
+#ifdef RISCV_ZBB_VARIANT
+void sha3_keccakf_zbb(struct sha3_state *state, const u64 *rc)
+{
+	sha3_permute(state, rc);
+}
+#else
+static void sha3_keccakf_generic(struct sha3_state *state)
+{
+	sha3_permute(state, sha3_keccakf_rndc);
+}
+
 /*
  * Generic implementation of absorbing the given nonzero number of full blocks
  * into the sponge function Keccak[r=8*block_size, c=1600-8*block_size].
@@ -409,3 +425,4 @@ module_exit(sha3_mod_exit);
 
 MODULE_DESCRIPTION("SHA-3 library functions");
 MODULE_LICENSE("GPL");
+#endif /* !RISCV_ZBB_VARIANT */

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
