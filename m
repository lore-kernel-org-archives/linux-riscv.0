Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 195C6606A31A
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 05:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fnFScDYy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqA9GFVo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=esR/WMb2JNqc1f4nL99GkhkI61oSeAZ6iUT5RTQqTs4=; b=fnFScDYysYRNsh8lY8bz86MVEa
	rP03wrPDW9X6ZeqKGUChnoEWKL63L9+FHqg2RqdZRQpwONzQXUJjCAoZnUhaiSTLS4n+86/qnsJ/s
	wnJx5Y4Sq/S7Am7u9ATBORPrYcOhhh0PCkFwzs6XUd6tH04/5PyD09SIG41HhMJQuVnTrZuu58CcJ
	TsajWkbfeq7wQlOzeWH/qvc0ddxfCDFlv7EeSROD8iborRXoVvt7607ecnxHb6zR+8Oe/+wCYkSbh
	RfFHnHebV/TtWytc9ptQKwQbI9RXq5ntD9/Gj117UJF53yfJ4mKcAtWmKY6HY44pWnzT9g8x2IDfP
	sIPAO7zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFCb-0000000CUi6-0iNJ;
	Wed, 23 Dec 2026 05:47:53 +0000
Received: from mail-dy1-x1342.google.com ([2607:f8b0:4864:20::1342])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFCQ-0000000CUef-0t0f
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 05:47:44 +0000
Received: by mail-dy1-x1342.google.com with SMTP id 5a478bee46e88-38d01d7e090so886567eec.1
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 21:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798004861; x=1798609661; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0JoxYjJEHHOMZqOLjhRfubRSJNjEa49nlztrw25a+CY=;
        b=AqA9GFVoTcWk8hM85qfU3jS3zKKBhQ3W2xiGyPtE0m27gxqGrA6PMhVkFkZglTOpUb
         Q4DnTQqGyE/uOIGU+J2T7oe4tXzeew6x9++XSBk5uQXM01AjBxMzSEy3lla31DTTl0hI
         WV4WHD01pWRLBhDM4cnZRHPs8JWeUOpHvoap6W0UXu5sJ10jGj4g+7M/epkv/82C2NqT
         xwsEXxgaDoaYHVNj2Cf/aguPpoJv7Pkkex+muuQHC0ibLYcBd0bomn099oehKeuAb4/W
         d84hzEvQkyUXovcsoQnN7ZmW9iyt6UK5G0Ut+HZy+22QDEyUc4Flf2fmjQZiylvokwYH
         DqVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004861; x=1798609661;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0JoxYjJEHHOMZqOLjhRfubRSJNjEa49nlztrw25a+CY=;
        b=yi34I3Nlccu3BYvQOUvmcxHWACtyumrUNgru0/ezWZY7ZjqHi0g++EgHWGudB9XkjP
         dDAvQyFYYt7KgmiZVrhuqXC3hwjSh16udBMlZsnpAAmzufaLzKp+N1/btB5zKpArTklk
         1VE4z5m0XrdaaIYHmMa9og+oErAyfm3p8iTGThYicrso81oK5Tv5y5J7OF6G6dXsJ6MW
         oIrSOxP64PjKiYKGiUqJXpbofyB+NGOg9+B/nSRicPG0Svfa4e86RAtKyOtNRaUACJPH
         6ViKA4NFwj3oPBp/xmlCGB568cyZOeKZILnaFDKKVLw9GvzIbR4s1aHnjKlcicA8IVfY
         l0hA==
X-Forwarded-Encrypted: i=1; AL+hErEP0DFJQZziYCnurgg6aWT95EEMQk5IuoQhANh2DPoIitdzvtDcPJjqI2VmIoMwNI4Oo9SrvJp6olJxFA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGsVMQzgYts6SZso0aY8rQ64RYrRkWC+2RUcFgAz6A5nXW5LQ8l
	iHkxcAWH7LYW2p+TNhx9uoxq17YqsmN+fbd2aNx52dgYXxIBgYgS5yPN
X-Gm-Gg: AZFdTZf1mprgYmvBZ1mI+MqhiEfQylCrIHTYhrMyf4Xitp6nzR6PmsFliBMFCw4Qs18
	EskXW81MCSs76kk9qtuV1tGBO7UGRxCdDuOTlme1HC4wN7Ne+WmZxQVx4v2uJjxkoIwJqMn7MLt
	mjc8U4kZ3tDXE3YkM1w8U+AwOxUU92A0vkDxUxVD5dnoMn59xOCH446HoPelaGbGAN1wwHwZOwJ
	CHxAZbIU4nG2hWFj9RfBTBlDgM8kUhP0wxmZOwszkcefAI21oKTpM6HSR8oXFk6fCoHBmhxaIrF
	5vC92LJdYU4yxUPBWCFrZAxhlHID5NZcvq17KS+Q9rrGGDxqb7Pbxr+Y/HfUyLa/z0jxUIerxlk
	DO7naYyECe/yvyVU0GUt+y8dklcKvvOzesPyshaznt7pRwlYSidrlwIj2uRuqhECX2zc3J8sePf
	Y2ravS/HNJlsAhhUbcg0wEImNai5IDw1wv9hADUryz6BZFOq2k0PYQSon47ej7ob+hbd4I2XxGS
	5TI9mfAsH7MvzSFefSYo6kB/AnhvWdaTi43p4Aimt9hC8tK2RCeR+usmjcUByzP9JhrlWq+TnhC
	d7lfH6ConHazeZ4uDm3fZsT/1cx20d21hLdsB1garKWl09U04OU=
X-Received: by 2002:a05:7301:d185:b0:38d:e85:e413 with SMTP id 5a478bee46e88-38d0e85e6bamr936365eec.3.1798004861125;
        Tue, 22 Dec 2026 21:47:41 -0800 (PST)
Received: from [127.0.1.1] ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm38065383c88.14.2026.12.22.21.47.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:47:40 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	=?utf-8?b?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
	Pu Lehui <pulehui@huawei.com>
Cc: Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Puranjay Mohan <puranjay@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	bpf@vger.kernel.org,
	linux-riscv@lists.infradead.org
Subject: [PATCH bpf v2 1/3] riscv, bpf: Zero-extend narrow unsigned kfunc arguments on RV64
Date: Wed, 23 Dec 2026 13:47:13 +0800
Message-ID: <20261223054712.3047320-2-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223054712.3047320-1-li.richking@gmail.com>
References: <20261223054712.3047320-1-li.richking@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_214742_409162_9F869B28 
X-CRM114-Status: GOOD (  16.40  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RV64 ABI requires unsigned 8-bit and 16-bit scalars to be
zero-extended to 64 bits. The JIT skips these arguments when preparing
a kfunc call, so the callee can see nonzero bits above the argument.

For example, bpf_strchr() takes a char, unsigned in the kernel. Given
the bytes 61 62 e9 63 64 e9 00 (hex) and -23 in R2, the callee compares
each byte with 0xffffffffffffffe9. It returns -ENOENT instead of finding
0xe9 at index 2.

Use andi for bytes and emit_zexth() for halfwords in the shared ABI
helper. Apply it to kfunc arguments in registers and on the stack,
and to struct_ops return values. Keep the existing sign extension for
32-bit arguments and skip sizes other than 1, 2 and 4 bytes in the
argument loop. This leaves 8-byte scalars and 3-, 5-, 6- and 7-byte
structs passed by value alone.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-281059@kernel.org
Fixes: 443574b03387 ("riscv, bpf: Fix kfunc parameters incompatibility between bpf and riscv abi")
Fixes: fd2e08128944 ("riscv, bpf: Sign extend struct ops return values properly")
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
Changes in v2:
- New patch in the series to fix narrow unsigned kfunc argument
  zero-extension in the RV64 BPF JIT before enabling the high-bit
  bpf_strrchr() selftest, as reported by Sashiko on v1.
- Link to v1: https://lore.kernel.org/r/20261221065554.10647-1-li.richking@gmail.com

Tested on QEMU with CONFIG_BPF_JIT_ALWAYS_ON=y. Both rv64 (Zbb) and
sifive-u54 (no Zbb) gave the following results.

  Tests passing                                 Before    After
  bpf_strchr(), bpf_strchrnul(), bpf_strnchr()    6/18     18/18
  Temporary kfunc module                         5/12     12/12

The module covers signed and unsigned values, bool, stack arguments
and 3-byte and 5-byte structs passed by value. These tests exercise
kfunc calls. The struct_ops return path was checked by inspection.

OpenAI Codex assisted with the analysis, patch and test harness.

 arch/riscv/net/bpf_jit_comp64.c | 45 ++++++++++++++++++++-------------
 1 file changed, 27 insertions(+), 18 deletions(-)

diff --git a/arch/riscv/net/bpf_jit_comp64.c b/arch/riscv/net/bpf_jit_comp64.c
index 7d15617aee1b..293931a6b35e 100644
--- a/arch/riscv/net/bpf_jit_comp64.c
+++ b/arch/riscv/net/bpf_jit_comp64.c
@@ -758,22 +758,23 @@ static int emit_atomic_rmw(u8 rd, u8 rs, const struct bpf_insn *insn,
 }
 
 /*
- * Sign-extend the register if necessary
+ * Sign- or zero-extend the register according to the RISC-V LP64 ABI.
  */
-static int sign_extend(u8 rd, u8 rs, u8 sz, bool sign, struct rv_jit_context *ctx)
+static int emit_abi_ext(u8 rd, u8 rs, u8 sz, bool sign,
+			struct rv_jit_context *ctx)
 {
-	if (!sign && (sz == 1 || sz == 2)) {
-		if (rd != rs)
-			emit_mv(rd, rs, ctx);
-		return 0;
-	}
-
 	switch (sz) {
 	case 1:
-		emit_sextb(rd, rs, ctx);
+		if (sign)
+			emit_sextb(rd, rs, ctx);
+		else
+			emit_andi(rd, rs, 0xff, ctx);
 		break;
 	case 2:
-		emit_sexth(rd, rs, ctx);
+		if (sign)
+			emit_sexth(rd, rs, ctx);
+		else
+			emit_zexth(rd, rs, ctx);
 		break;
 	case 4:
 		emit_sextw(rd, rs, ctx);
@@ -783,7 +784,7 @@ static int sign_extend(u8 rd, u8 rs, u8 sz, bool sign, struct rv_jit_context *ct
 			emit_mv(rd, rs, ctx);
 		break;
 	default:
-		pr_err("bpf-jit: invalid size %d for sign_extend\n", sz);
+		pr_err("bpf-jit: invalid size %d for ABI extension\n", sz);
 		return -EINVAL;
 	}
 
@@ -1416,8 +1417,10 @@ static int __arch_prepare_bpf_trampoline(struct bpf_tramp_image *im,
 	if (save_ret) {
 		emit_ld(regmap[BPF_REG_0], -(retval_off - 8), RV_REG_FP, ctx);
 		if (is_struct_ops) {
-			ret = sign_extend(RV_REG_A0, regmap[BPF_REG_0], m->ret_size,
-					  m->ret_flags & BTF_FMODEL_SIGNED_ARG, ctx);
+			bool sign = m->ret_flags & BTF_FMODEL_SIGNED_ARG;
+
+			ret = emit_abi_ext(RV_REG_A0, regmap[BPF_REG_0],
+					   m->ret_size, sign, ctx);
 			if (ret)
 				goto out;
 		} else {
@@ -1995,17 +1998,23 @@ int bpf_jit_emit_insn(const struct bpf_insn *insn, struct rv_jit_context *ctx,
 				bool sign = fm->arg_flags[idx] & BTF_FMODEL_SIGNED_ARG;
 				u8 arg_sz = fm->arg_size[idx];
 
-				if (arg_sz == 8 || (arg_sz != 4 && !sign))
+				if (arg_sz != 1 && arg_sz != 2 && arg_sz != 4)
 					continue;
 
 				if (idx < RV_MAX_REG_ARGS) {
-					if (sign_extend(RV_REG_A0 + idx, RV_REG_A0 + idx, arg_sz, sign, ctx))
+					u8 reg = RV_REG_A0 + idx;
+
+					if (emit_abi_ext(reg, reg, arg_sz,
+							 sign, ctx))
 						return -EINVAL;
 				} else {
-					emit_ld(RV_REG_T1, (idx - RV_MAX_REG_ARGS) * 8, RV_REG_SP, ctx);
-					if (sign_extend(RV_REG_T1, RV_REG_T1, arg_sz, sign, ctx))
+					int off = (idx - RV_MAX_REG_ARGS) * 8;
+
+					emit_ld(RV_REG_T1, off, RV_REG_SP, ctx);
+					if (emit_abi_ext(RV_REG_T1, RV_REG_T1,
+							 arg_sz, sign, ctx))
 						return -EINVAL;
-					emit_sd(RV_REG_SP, (idx - RV_MAX_REG_ARGS) * 8, RV_REG_T1, ctx);
+					emit_sd(RV_REG_SP, off, RV_REG_T1, ctx);
 				}
 			}
 		}

-- 
2.43.0

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
