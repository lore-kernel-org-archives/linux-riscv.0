Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DCA0606A31F
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 14:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cvfI09qd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ItO7OuJw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Bo69AnH0Rn/BcrN8pUcBLrAphOo+YqR0q4pu73R2ZY0=; b=cvfI09qd0YMKJNnIDD0UbLVF0L
	JYI9MtKL1eP04fsO+alYdaf9LhdN1CVh0EvHq+KgvdF6bd/nyk2xSJtGJhCf2aaV895QmwuahtAi8
	BqF7JUZRZDlIPEu0He61vQwqDwDHs+Gr6kDcxG13XsmvIakNjh5jSXyesToJlwQjQG3HX+SYHVG03
	elpycBWdwPMXDpCn8LEZUcuFwyITxccIIHZSKuHj49DkkT/5KdUCvwGO9V0m5I1xGUUTsOdedFRqD
	GgC81T8u115t+WsTPzlQk9NT9cd/zCW33FsEHX0a4/pE4oCWIkoMzRLoSHBvdm3YUeeDGRPxJl3zO
	MNcJ90gw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBqU-00000002Sj9-3rge;
	Mon, 28 Dec 2026 14:37:06 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBqS-00000002SiW-04AY
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 14:37:05 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c599178442fso786954566b.2
        for <linux-riscv@lists.infradead.org>; Mon, 28 Dec 2026 06:37:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798468622; x=1799073422; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fGBLj93pLBnq/Z2IiewQ7QPUfg+3Krwe6rxJvS40H9U=;
        b=ItO7OuJwylrEjZEg/An2lcuNO+1POYiCTmPqgRrQJAGf+j61NNof9CEmNNIraywdgb
         VA388+BqNU1g5pn/xyOZ+0PQkDMvg+IIe3vGL9ywWy2FWIkPYLaNLMkM88gpQgkQeQ/W
         GubeqEIIDs2Kg8jC9jheWZjMouvr9e+gd8xyxGiQTmxS48hw7vPEXscJvKGq8izWThLX
         /g1uQJnBhqHfv6IQ/kGhuuJ1alFu1lm31bztrEGTtNDrGobjb3KW1Fl2OFlttYUm24jA
         PIlHXUlzvlcnLan1MjZtInfJbvhz+phijkXX6ibeqFTBOO58sB57mcyxRGnTPjJ135Qk
         PxhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798468622; x=1799073422;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fGBLj93pLBnq/Z2IiewQ7QPUfg+3Krwe6rxJvS40H9U=;
        b=KgloU+D32m0NGQ78pFWAlaKuVbZiKtUCEcWkhqpfmWuu8/icC0ebXApyOjB6Ahc3dj
         QsVBdVVVTQ7q3910kpJqoStFfr7csQHN8sq0tnIbllzahyDDWf7uYU1lzSU7Z8gn7qp0
         lXPuk4uL7OOVyYKNTpVqfXL0ajzict5aWmhbf9cgML8vv1v3CtMKTVJu9hsO3wXtN5eE
         TpONcPRBG0zIYXj6mk5x7x9JYbben5GW10xA6mRoSHQkykoha16cq5i17Mt7XtuzfNtA
         /JebKkSl+qZBRSpZw/ptsOQK1+lIgZLbqm/Lrhtpr9v9heA2wMoVDVnqSzz33HeugT0t
         3Kxg==
X-Forwarded-Encrypted: i=1; AL+hErExMco8xzwXf3MzqaGelvMqN86hWtF4n4GAGOgUeE0NX0Iemv0f6TVoMYxZkM44r5A/ZKzuHm1pN6t+lQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uH/50ckN77Gax16GTPb7gok/QCS6oSoEwmWZo48CniZEYs7ce9a
	ZDmf6g6lChaWKvsLlN7rtT2VS9bhppLxaNNSgwUEup60kOggKfn6od8x
X-Gm-Gg: AZFdTZehrXA3X83dsGQM4eV02Y/BKWHtB+rTYuVj0XXaaYwrJ1mDbrSfFvIOuKY0Gjw
	B1RXYCcJVaN3nYh4ly8z+CNyn1WoD3GZpGXrGRohjYcBJTwXSPc/u8ajakWkVuVV3r6gL32GznS
	Ew79I4eSyPZ8OADdteOmDGLw3K7tm0JMUHnE40A36Y4HQP66uXdxXqXvt371P/o0xk2xT6X7VFo
	eUYzv3/R0F+ZB6HO1xL18tTC1Ogm2yMxtQIIivWmm61mhw2HiJAFkgcnf4NfnXTQXea9CokX1Cs
	x5JPhEK+/Sf9UCGwYAt4OWsgbfIdBP5nCN2gOxHuNokWFDhTVQGVzPWTZp+9vDqGjmP3qEgBZdj
	msq/l/45WnqglCnODdEeDg/K+vT/jOOTVFb9GPa7OsQRcxWz2tSAfVA4Ds428rMoeMYK5xalw1t
	jWfm+5yUIYVdU0JT8AxRSSwu+MMuq+vhyFElaZl7CWHF+63Rdh2f9SkxtREzWfztct/nNabi71a
	LgMYCBepSfh/ZkBSEK3vthz3AsoFTGCv+hqv/xoN40yUS9pVmBriYF7Vv+7yC4e5s2kVNAlSqiO
	+lOtxGwxYaEWlx0hRQmI226go8+CbCESZtJA5MeVQdI9jDmJifDnOE2p+ynUYFucp9rRqizlZCX
	GoRpbPUPhVT8Oa2Vt3xw0ofRb
X-Received: by 2002:a17:907:3f0a:b0:c54:db09:c7c6 with SMTP id a640c23a62f3a-c59ea804358mr1166754266b.9.1798468621825;
        Mon, 28 Dec 2026 06:37:01 -0800 (PST)
Received: from DESKTOP-KDM0M95 ([2a02:8109:9e24:6300:208e:43:539d:4fcc])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440385sm785990566b.11.2026.12.28.06.37.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:37:01 -0800 (PST)
From: Arash Razban <arash.razban68@gmail.com>
To: ebiggers@kernel.org,
	Jason@zx2c4.com,
	ardb@kernel.org
Cc: linux-crypto@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Arash Razban <arash.razban68@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH RESEND] lib/crypto: curve25519: Hide the swap mask from compilers
Date: Mon, 28 Dec 2026 15:27:07 +0100
Message-ID: <20261228142707.1709-1-arash.razban68@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_063704_068054_1A662475 
X-CRM114-Status: GOOD (  13.95  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When GCC 14 or later has no conditional move instruction to use, it
compiles the conditional swap in the generic X25519 code to branches
that depend on the private key, so the run time depends on the key too.
WireGuard uses this code on riscv64 when a private key is set and in
every handshake.

point_swap_conditional() in curve25519-hacl64.c and fe_cswap() in
curve25519-fiat32.c compute a mask from one bit of the scalar,
mask = 0 - bit, and swap with a ^= (a ^ b) & mask.  GCC 14 extended the
simplification "X & -Y -> X * Y", for Y in {0, 1}, to unsigned types
(GCC r14-1654-g7ceed7e3e29c).  An older rule then turns
A ^ ((A ^ B) * Y) into Y ? B : A.

On riscv64 (v7.4 defconfig with WireGuard), ladder_cmult() has 29
conditional branches with GCC 14.2.0 and 15.2.0, and 26 of them depend
on the scalar.  With GCC 13.4.0 it has 3, and none depends on the
scalar.  This was found by comparing builds with different compilers and
the number of instructions that they execute in QEMU for different
scalars.

The effect on time was measured on a 64-bit Rocket core in an FPGA,
without an operating system.  Built with GCC 15.2.0,
curve25519_generic() takes between 7394702 and 7396781 cycles, depending
on the scalar.  Built with GCC 13.4.0, it always takes 7494797 cycles.
No key recovery was attempted.

With GCC 14.2.0, fe_cswap() has the same problem on riscv32, 32-bit
powerpc and big-endian ppc64.  This was only checked in the machine
code.

Use OPTIMIZER_HIDE_VAR(), so that the compiler cannot see that the mask
is either 0 or all ones.  Commit d1c7fb53ac6d ("lib/crypto: poly1305:
Hide the mask value from compilers") did the same for Poly1305 as a
precaution.  With this change no conditional branch depends on the
scalar any more, and the measurement with GCC 15.2.0 gives 7362729
cycles for every scalar.  The curve25519 KUnit tests pass on riscv64 and
riscv32 in QEMU (GCC 14.2.0).

An AI assistant (Claude) helped to find and analyze this problem, and
with the test programs and this patch.

Fixes: 0ed42a6f431e ("crypto: curve25519 - generic C library implementations")
Cc: stable@vger.kernel.org
Signed-off-by: Arash Razban <arash.razban68@gmail.com>
---
 lib/crypto/curve25519-fiat32.c | 1 +
 lib/crypto/curve25519-hacl64.c | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/lib/crypto/curve25519-fiat32.c b/lib/crypto/curve25519-fiat32.c
index 2e0ba63..e503d8b 100644
--- a/lib/crypto/curve25519-fiat32.c
+++ b/lib/crypto/curve25519-fiat32.c
@@ -623,6 +623,7 @@ static noinline void fe_cswap(fe *f, fe *g, unsigned int b)
 {
 	unsigned i;
 	b = 0 - b;
+	OPTIMIZER_HIDE_VAR(b);
 	for (i = 0; i < 10; i++) {
 		u32 x = f->v[i] ^ g->v[i];
 		x &= b;
diff --git a/lib/crypto/curve25519-hacl64.c b/lib/crypto/curve25519-hacl64.c
index c420413..de820a5 100644
--- a/lib/crypto/curve25519-hacl64.c
+++ b/lib/crypto/curve25519-hacl64.c
@@ -464,6 +464,8 @@ static __always_inline void point_swap_conditional5(u64 *a, u64 *b, u64 swap1)
 static __always_inline void point_swap_conditional(u64 *a, u64 *b, u64 iswap)
 {
 	u64 swap1 = 0 - iswap;
+
+	OPTIMIZER_HIDE_VAR(swap1);
 	point_swap_conditional5(a, b, swap1);
 	point_swap_conditional5(a + 5, b + 5, swap1);
 }
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
