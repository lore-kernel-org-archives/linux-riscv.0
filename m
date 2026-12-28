Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76B51606A335
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 20:50:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0WrXQMoL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9Kgx+6k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:Cc:To:From:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=UE/XXa9ImugxwXWVblwk5vmNFWYrcRS7f3z3JUC6T+E=; b=0WrXQMoLfS1EAs1Jm7UnSsJkSu
	QAB3DEIw0qtgeuxGUg8D4g/7oPu5N8f121FpjvnvGiQbTH3TsxfvF5xFcv3/8K1H3PSqCXagBhK1o
	tk8Gwz8ZCtV9SkIFpEWa5KGmMCUYIZQvCgkp6XzpqjLI5MC2pXWZcYrw2HjOBEe7C8pLXniwJhR6r
	JnsAv9SBpa1VBme4yeNOlScFMolKtLH5JrC6v23qT/4JObdZhJm9tUsj6SHSqdy1J077yph+J9FtE
	n7ZbIIEa+3GstCqNu8ihT5DR4fhMYTWseXbVdzqm1NebbX+1BDbNg0mEeGxtc058xZ32Cj23K08Rp
	0FsdXLQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHfm-00000002rOT-2RGO;
	Mon, 28 Dec 2026 20:50:26 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHfk-00000002rNy-0hXd
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 20:50:25 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso50625455e9.3
        for <linux-riscv@lists.infradead.org>; Mon, 28 Dec 2026 12:50:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491022; x=1799095822; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:subject:cc:to:from
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=S9djNh1dTmGnbMkCo4OlTIq0GONPF5rF1n1ETu8fJMs=;
        b=L9Kgx+6kTzPpV8QSdwdJ1Pdl3swJ4bqE1qnWyEg+kOhwvdVmpFT6Nz7C7UqRqfkbhO
         ZuWk/dQqC7UGCxXnWJLTWZtanqQZY8N5zc2DJuNiFmNhVhdw6bJnHrGIQP9SXQLbcBXk
         v5U2YFOaiPE4xN3Oz4+vaE29g42/SglNiy6zNh7i+KEr7UsYaUrn0KZd/q21yU3wqAqV
         Ln+eOIxHn4Smf+cnFhUfVrANL7IGHsFbkaIQa6NFuk69cJuQkJ+O0miK3VOSLzlrqknT
         1NP5wSw+BfW5zVywqmZk/qp8vMu/qykkMo6wlaFruC39OHdlCg3WVSzYic4a6o+lysb4
         jBYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491022; x=1799095822;
        h=content-transfer-encoding:content-type:subject:cc:to:from
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=S9djNh1dTmGnbMkCo4OlTIq0GONPF5rF1n1ETu8fJMs=;
        b=18aPPa6l4aay+Bq5FPj7EQKyWdDPaqg9G6fOg9Z4QvDQ9VDZIb5VW16YCj94KdWfLv
         PQgODpdlo451VPO9ZVs4z3kjY44ggecVMo0HHPl7UqWaOLSavJqiaPKRwQKp53xBax2G
         vXyjMC+BzTWS5gklCkOt6yWX0ZEjb+/E2+1gxQW5C8NH/u2WGjW3un7l0VWsNcty8rYD
         u8/LdOjkV6IMPp45c9obMqjfvC0kIihdMKUk4A7K2Yzw1SJdF7udi9TwakP81hP+orj1
         4HIFHjlSZwasTA08pBLkbRepLhVnXRdQXJfn1M8cKcHZXL9IgnRN8LErOB49WZDjDZul
         2D8Q==
X-Forwarded-Encrypted: i=1; AL+hErG3dqwN4VFJC1uib2SCLmSjDVlhv8TDHSM+9WXs2dYTSHj8Fc1hBpx4Mx8a5aJ95csGfZVy6HvodPcR/g==@lists.infradead.org
X-Gm-Message-State: AB4q+uEJX0WfQTnd3nIJS8vDEH7S+s2wwzntlIJHc65F2Sn6RZQjzrt5
	VJVpV2aFvt3WforhIpax/ILOVQtq2dPaHfI/6TD2BabPkqecCb4EYmPF
X-Gm-Gg: AZFdTZc+kw0DlOlud84eenBQjxYPNhVXXY/OgxyaA7xIFjedp7xE8g6bz8cs25Kd9Mr
	QyF+fp44Jvkq/o1yGNI7ZGOp0muNthe/jF1uMiWZVFODC/ZUGu+i3T/UN2K9NCX6eOc6DOG8CbV
	pyA3ftyDFC816p9PoJDd2e0A3d5kZ/NtgHrjuEtUrsmsNTtaGcULSIK3w2Ec+ckBj/II4INnwFK
	RHuWNac70PVTsgSoxdpfRPwvzXBPUVk6BgYhg0DD2o0xUHLcr7TAscu79rWWhy91WHBbbMomwQe
	zzqX+/35qEDet8lDa+JJEorpIu2Veah49NA8Dohrl5a+yujslzZNg7b+Di1K5bJdKzVbRR+v95z
	e9KHrFG8ipp8dy2TGFv10XFKGh2hzohruS+pjky6p2BnVts8CCZMnDaXKjybqvel41yW02rZQiQ
	FkB5oWhp4gZ5fE+L1l6JS0CodttQHmZG9uWkBK1TRP4WncuIj3Xt//iZ0n7tnf4olNxhg4S6LIb
	AJ2dy9SzzRdOFYd+Gf3rlL9vRMdBWSkH8LdVoQtI08GP9CpWqGIic9CTrZN07+jDJj24kT+kTP8
	17sehTA4Bu33unC5/fcP47Z+swyfyrMTVi7DkPf5Jiu/DZOd/Lq0QmIwktMzgbxu8CfPCBnjv8v
	NKuP2tP4eWNR9ev6AzA==
X-Received: by 2002:a05:600d:1a:b0:4bd:c6db:18a5 with SMTP id 5b1f17b1804b1-4bdcf80d1a5mr275968255e9.0.1798491021988;
        Mon, 28 Dec 2026 12:50:21 -0800 (PST)
Received: from DESKTOP-KDM0M95 ([2a02:8109:9e24:6300:208e:43:539d:4fcc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm39024421f8f.55.2026.12.28.12.50.21
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 12:50:21 -0800 (PST)
Message-ID: <6b32cb8d.877f6ce7.27b06c.6c17@mx.google.com>
Date: Mon, 28 Dec 2026 12:50:21 -0800 (PST)
X-Google-Original-Date: 28 Dec 2026 21:44:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: "Arash Razban" <arash.razban68@gmail.com>
To: "Eric Biggers" <ebiggers@kernel.org>
Cc: Jason@zx2c4.com, ardb@kernel.org, linux-crypto@vger.kernel.org,
 linux-riscv@lists.infradead.org
Subject: [PATCH v2] lib/crypto: curve25519: Hide remaining secret masks from
 compilers
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_125024_235392_47FCCDBB 
X-CRM114-Status: GOOD (  10.00  )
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two more places in the generic X25519 code can get conditional branches
that depend on the result of the scalar multiplication.  This happens
when the compiler sees that a mask is either 0 or all ones, and has no
conditional move instruction to use.

cmovznz32() in curve25519-fiat32.c turns the borrow of the last
subtraction in fe_freeze() into a mask.  GCC 16.2.0 compiles it to
branches on riscv32, 32-bit powerpc, big-endian ppc64 and s390x with
-march=z10.  On riscv32 there are 2 branches at -O2 and 3 at -Os.  This
is one of them at -O2, with one unrelated instruction left out:

	srli	t2,a6,0x1f
	li	t4,0
	beqz	t2,1f
	lui	t4,0x2000
	addi	t4,t4,-1
1:

format_fcontract_trim() in curve25519-hacl64.c combines five masks from
u64_gte_mask() and u64_eq_mask().  Clang 21.1.8 and 23.1.8 compile them
to 3 branches on s390x with -march=z10.

Both places belong to the last reduction modulo p = 2^255 - 19.  For a
random result, the chance that one of these branches changes direction
is below 2^-46, so they go the same way for practically every key.

Use OPTIMIZER_HIDE_VAR() on the masks in cmovznz32(), u64_eq_mask() and
u64_gte_mask().  Hiding only the combined mask in
format_fcontract_trim() is not enough.  The compiler then still knows
that each of the five masks is either 0 or all ones, and compiles the
ANDs between them to the same 3 branches.

lib/crypto/x86/curve25519.h has copies of the two functions, eq_mask()
and gte_mask(), which store_felem() uses in the same way.  None of the
compilers tested creates branches there, but nothing prevents it.  Hide
their return values as well.

With this change, no conditional branch in the three files depends on
the scalar or the point in any build tested: riscv32, riscv64, arm64,
x86_64 and s390x (z10), with GCC 13.4.0, 14.2.0, 15.2.0 and 16.2.0 and
Clang 21.1.8 and 23.1.8.  An emulator tracked all values derived from
them.  On powerpc only the machine code was inspected, and the branches
are gone there too.  The curve25519 KUnit tests pass in QEMU on riscv32,
riscv64, x86_64 (generic and BMI2/ADX code) and s390x.

Suggested-by: Eric Biggers <ebiggers@kernel.org>
Signed-off-by: Arash Razban <arash.razban68@gmail.com>
---
Changes since v1:
- Hide the return values of u64_eq_mask() and u64_gte_mask() instead of
  the combined mask in format_fcontract_trim().  With v1, the branches
  with Clang on s390x (-march=z10) were still there.
- Make the same change in the copies in lib/crypto/x86/curve25519.h.
- Describe the branches on s390x in the commit message, and no longer
  call the change for format_fcontract_trim() a precaution.

 lib/crypto/curve25519-fiat32.c |  1 +
 lib/crypto/curve25519-hacl64.c |  4 ++++
 lib/crypto/x86/curve25519.h    | 10 ++++++++--
 3 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/lib/crypto/curve25519-fiat32.c b/lib/crypto/curve25519-fiat32.c
index e503d8b..4a12544 100644
--- a/lib/crypto/curve25519-fiat32.c
+++ b/lib/crypto/curve25519-fiat32.c
@@ -102,6 +102,7 @@ subborrow_u26(u8 /*bool*/ c, u32 a, u32 b, u32 *low)
 static __always_inline u32 cmovznz32(u32 t, u32 z, u32 nz)
 {
 	t = -!!t; /* all set if nonzero, 0 if 0 */
+	OPTIMIZER_HIDE_VAR(t);
 	return (t&nz) | ((~t)&z);
 }
 
diff --git a/lib/crypto/curve25519-hacl64.c b/lib/crypto/curve25519-hacl64.c
index de820a5..801fe20 100644
--- a/lib/crypto/curve25519-hacl64.c
+++ b/lib/crypto/curve25519-hacl64.c
@@ -21,6 +21,8 @@ static __always_inline u64 u64_eq_mask(u64 a, u64 b)
 	u64 x_or_minus_x = x | minus_x;
 	u64 xnx = x_or_minus_x >> (u32)63U;
 	u64 c = xnx - (u64)1U;
+
+	OPTIMIZER_HIDE_VAR(c);
 	return c;
 }
 
@@ -35,6 +37,8 @@ static __always_inline u64 u64_gte_mask(u64 a, u64 b)
 	u64 x_xor_q = x ^ q;
 	u64 x_xor_q_ = x_xor_q >> (u32)63U;
 	u64 c = x_xor_q_ - (u64)1U;
+
+	OPTIMIZER_HIDE_VAR(c);
 	return c;
 }
 
diff --git a/lib/crypto/x86/curve25519.h b/lib/crypto/x86/curve25519.h
index 5c0b840..9ab8125 100644
--- a/lib/crypto/x86/curve25519.h
+++ b/lib/crypto/x86/curve25519.h
@@ -17,7 +17,10 @@ static __always_inline u64 eq_mask(u64 a, u64 b)
 	u64 minus_x = ~x + (u64)1U;
 	u64 x_or_minus_x = x | minus_x;
 	u64 xnx = x_or_minus_x >> (u32)63U;
-	return xnx - (u64)1U;
+	u64 c = xnx - (u64)1U;
+
+	OPTIMIZER_HIDE_VAR(c);
+	return c;
 }
 
 static __always_inline u64 gte_mask(u64 a, u64 b)
@@ -30,7 +33,10 @@ static __always_inline u64 gte_mask(u64 a, u64 b)
 	u64 q = x_xor_y | x_sub_y_xor_y;
 	u64 x_xor_q = x ^ q;
 	u64 x_xor_q_ = x_xor_q >> (u32)63U;
-	return x_xor_q_ - (u64)1U;
+	u64 c = x_xor_q_ - (u64)1U;
+
+	OPTIMIZER_HIDE_VAR(c);
+	return c;
 }
 
 /* Computes the addition of four-element f1 with value in f2
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
