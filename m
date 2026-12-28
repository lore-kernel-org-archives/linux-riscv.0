Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAEA3606A31F
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 19:38:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ljGc8l/o;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jc+Hwk/+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:Cc:To:From:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=S07erGGzznSMT9/0CgBQAws/0lLxUFVxDPQU4CC7EHc=; b=ljGc8l/oKuk/6+XxH9uhogX8HP
	wPtZSihx+iSBJ1LrdYKW2i61aw+mKW15Li19CS3cood+IYwRV6zWU9Lu1q4bjrjg0VkgED+PQ7fWV
	CZ9lY32Ttr8ti9pdG2JWrcpmloERqNHjjK9dKc+NivrnM7kLVddQ3RHDNHAKlTer1tgo8VTfYRuTi
	vk8GZxrYugytH+j2hq3NspkXWrIN3nbCAH0k5GtYthOooDwpPKuScqsqsvhbTg/hBTW7BPOSkww8O
	30fOgUiOFYlB0HXnX+eXn/GlQir00TbpHf2glHlxnwceBMzOXleMWe46hmoQcuFRnc+Vo8cuuyMKd
	jOmNr6Dw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiGYD-00000002myP-1Hg1;
	Mon, 28 Dec 2026 19:38:33 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiGY9-00000002mxn-2hVo
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 19:38:31 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c525b413cceso922104166b.1
        for <linux-riscv@lists.infradead.org>; Mon, 28 Dec 2026 11:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798486708; x=1799091508; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:subject:cc:to:from
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j+OwVgITvbYV3ccfyjnwcP2d4pBHiJ6Detw+FMiX3cY=;
        b=jc+Hwk/+CqLnsOmKy/h1KE9W7QX1y/cRP5wvDvW8XYmQ9VS/Y6aytVz/mosYNC3O8B
         wxJ1sIPLSXIKSgtwU75blIP8D0OpRkay4CzdztUyo7BRvfi32UGJ+EAr7UqoJZf3RUMU
         MO0ezL70Rqg0rnhn7xkxILZm8zCR5BOBx0W1XMeq1uZ5IjGU6FPz9HCCtU+AOPhmJ2lb
         /1XPqe1ZLOBT0Y+TBJCEutYGnLAYa1LE9usHtSDw0MnIg1gVstw/VIyXzUQlPDv66dv8
         loodW6539eb6BMoGwJx7Lhb/XvWWhHxIBixYOdcMURHfaxlLbp7AvxKtv101E+ZC1y0n
         GvVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798486708; x=1799091508;
        h=content-transfer-encoding:content-type:subject:cc:to:from
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=j+OwVgITvbYV3ccfyjnwcP2d4pBHiJ6Detw+FMiX3cY=;
        b=mjw8cOkj2TyHQu5lsHc/H7OUKABEXKx2MHuD7pyyMzwHIF59QZq5GqZTPipuHyl9Md
         L5trvTMPkDiE8zdANF85zrBegzeeQOK5uysJW0Ii2gSTMib+Cwm3CcENREunl39vj142
         SVc3oCgtmiRjx4YlrJQIfE99DfOwmsnz1ZcU1H3Zm3YyCPxx8p7giqdxNYeTuRyJ1ST6
         5p3ICkHRXqCb0tijM3r9WlHJ2xHEydH2fpQLGE8Oy1/AAOZwvPa4BC4DyKIokbd7u+Jd
         hpEImXd2tfbhr1attQIpI69l3PfRnWSmMptkchXww4YAYByJrJyX6gz9f4xzuP0f0kcq
         vIdA==
X-Forwarded-Encrypted: i=1; AL+hErEgv4hacIReQWyJMJIeHL29ss0QftArHPN1mQ1i4abhC+Ff4JG4uoqnTlHKxLUntG1BvbK38QAbVJJCJA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHmS3l3ZkDOWYsDu/Rk6UlliJJk3qwrOaNEmlAS8a57Mg4PPcjL
	53wWQ5TcXLkSwSOUqyvTFcYPQBc4eVhdTe6AjuUzbNctn/CZBJLUqkeVZhQHIZ2v
X-Gm-Gg: AZFdTZcN5ZcwiPzmXCysvb6bnF8y4JZY7ff5dZ9DcROnvJ/5eHygo4fK/ThmRr59a6f
	xed7/bulEepohUDB0VQ5URZiKfe5GQfV1nGf8SI0CiwvuFazNY3gcw5kyzvAAt1J2SgWoVnpJ0z
	L9mTvCklO1gMPZcwEi1kdsP5uFpeNwtjOZ5fHiUzDR3krk5PwFZJbZCsk0uotAb1AYyytuGIjwy
	ejyg6nNXe3c35xP9X22UxJ9+S4bGOQfVC9WQMt+UXTe7UmVxCJY8XyBoWH2EcbIl4SH7GQTgw3+
	mr3TsTKWcaGgDDabfZNsI7uZ+obNaoEy/8VYKplr7Ze7H9VXorQ7CJUElmOJ6SudyOybOo/kUAB
	hCZ6h07bby2E1WTeVTyncWg4kv3Y5pIdVZIQGAP0Iw/ckid3LwIcmV5Nf1a9gAU9IO/+oSSN7/J
	IFx7nWKbPuHY34uWP798qaTBikBG198/B4AzkE2DfKguegNfnhuG3QmCZNMPMB6lvuHNep7J0Q4
	lfzH3W22+EJgyaTfn1GfyY+/3WL5upOjVYRWuonyftUTq85cZicGzNgdT9yeqnAyI/fUvTu1ZOM
	wHp6zsYSkbCY6fGAwAGtyq5CoBjJyAVGkM6rUSdu3xyK66doyfByVxBsO18hBUVO0kd6R0QLZPX
	Y1978s8lEIX7oix37bg==
X-Received: by 2002:a17:907:1991:b0:c2e:2252:6ddb with SMTP id a640c23a62f3a-c59ea7be66amr1175334466b.10.1798486707649;
        Mon, 28 Dec 2026 11:38:27 -0800 (PST)
Received: from DESKTOP-KDM0M95 ([2a02:8109:9e24:6300:208e:43:539d:4fcc])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4a6sm813845366b.14.2026.12.28.11.38.27
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 11:38:27 -0800 (PST)
Message-ID: <6b32bab3.41e00365.2c7bc2.63fb@mx.google.com>
Date: Mon, 28 Dec 2026 11:38:27 -0800 (PST)
X-Google-Original-Date: 28 Dec 2026 20:32:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: "Arash Razban" <arash.razban68@gmail.com>
To: "Eric Biggers" <ebiggers@kernel.org>
Cc: Jason@zx2c4.com, ardb@kernel.org, linux-crypto@vger.kernel.org,
 linux-riscv@lists.infradead.org
Subject: [PATCH] lib/crypto: curve25519: Hide remaining secret masks from
 compilers
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_113829_722435_6C75397C 
X-CRM114-Status: UNSURE (   8.11  )
X-CRM114-Notice: Please train this message.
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

GCC 16.2.0 turns cmovznz32() in fe_freeze() (curve25519-fiat32.c) into 2
conditional branches at -O2 and 3 at -Os, on riscv32, 32-bit powerpc and
big-endian ppc64.  They depend on the borrow of the last subtraction,
and so on the result of the scalar multiplication.  For example, on
riscv32 at -O2, with one unrelated instruction left out:

	srli	t2,a6,0x1f
	li	t4,0
	beqz	t2,1f
	lui	t4,0x2000
	addi	t4,t4,-1
1:

GCC sees that the mask -!!t is either 0 or all ones, and simplifies
"mask & C" to "borrow ? C : 0".  GCC 13.4.0, 14.2.0 and 15.2.0 and
Clang 21.1.8 and 23.1.8 do not generate these branches.

This is hardening.  The borrow is 0 only when the value is at least
p = 2^255 - 19, which practically never happens, so the branches go the
same way for practically every key.

format_fcontract_trim() in curve25519-hacl64.c also applies a secret
mask in the last reduction.  None of the compilers above turns it into a
branch on riscv64, arm64 or x86_64.  Hide it as well, as a precaution
against future compiler optimizations.

Use OPTIMIZER_HIDE_VAR() for both masks, as already done for the swap
masks.  With GCC 16.2.0 on riscv32 and riscv64, no conditional branch in
the two files depends on the scalar or the point any more.  This was
checked in an emulator that tracks all values derived from them.  The
curve25519 KUnit tests pass in QEMU on both architectures.

Suggested-by: Eric Biggers <ebiggers@kernel.org>
Signed-off-by: Arash Razban <arash.razban68@gmail.com>
---
 lib/crypto/curve25519-fiat32.c |  1 +
 lib/crypto/curve25519-hacl64.c | 13 ++++++++-----
 2 files changed, 9 insertions(+), 5 deletions(-)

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
index de820a5..40afcb5 100644
--- a/lib/crypto/curve25519-hacl64.c
+++ b/lib/crypto/curve25519-hacl64.c
@@ -703,11 +703,14 @@ static __always_inline void format_fcontract_trim(u64 *input)
 	u64 mask3 = u64_eq_mask(a3, 0x7ffffffffffffLLU);
 	u64 mask4 = u64_eq_mask(a4, 0x7ffffffffffffLLU);
 	u64 mask = (((mask0 & mask1) & mask2) & mask3) & mask4;
-	u64 a0_ = a0 - (0x7ffffffffffedLLU & mask);
-	u64 a1_ = a1 - (0x7ffffffffffffLLU & mask);
-	u64 a2_ = a2 - (0x7ffffffffffffLLU & mask);
-	u64 a3_ = a3 - (0x7ffffffffffffLLU & mask);
-	u64 a4_ = a4 - (0x7ffffffffffffLLU & mask);
+	u64 a0_, a1_, a2_, a3_, a4_;
+
+	OPTIMIZER_HIDE_VAR(mask);
+	a0_ = a0 - (0x7ffffffffffedLLU & mask);
+	a1_ = a1 - (0x7ffffffffffffLLU & mask);
+	a2_ = a2 - (0x7ffffffffffffLLU & mask);
+	a3_ = a3 - (0x7ffffffffffffLLU & mask);
+	a4_ = a4 - (0x7ffffffffffffLLU & mask);
 	input[0] = a0_;
 	input[1] = a1_;
 	input[2] = a2_;
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
