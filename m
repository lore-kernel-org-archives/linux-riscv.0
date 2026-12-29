Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 076A9606A683
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 15:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JnZWm9hP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HAvc24w3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=onQRHJWnMP0UVPFShgMV40YD0KSK/zuXJNd1Y+hH2bY=; b=JnZWm9hPBV3ntkBAezgjgFNEiw
	lkwcpgtDUlAF3JVxV4TKzX7IoGkwna9n/f48il6ZQS8pHe61mt1weMWoFsQIBNM2FYnRXDIF1uaA0
	JZo2O6mA2zF100OGy6vfxyxacrJTQ8qT4gWSph0ZYU9qMJuq3WfDFyR1Uh2nq/qSQdR85ynsorD7d
	z1y5Aw5BNTdmEuzVsxbZweVTmQCLvstjIXiGFc7mkrun66LgkFH0Iv0BwJ0I6rcJ6Qg/I1LQ2x+/w
	alNKLlxRhdyBkBo+tiPcOjdgjqPFYakDxv1ludpb86R487KZxFfUxuOR3HbnuewYpH2V2ERfTCSx3
	N1F1k0nw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZQg-00000004BeZ-1bkp;
	Tue, 29 Dec 2026 15:48:02 +0000
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZQd-00000004Be3-20d3
	for linux-riscv@lists.infradead.org;
	Tue, 29 Dec 2026 15:48:00 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c5235be7be9so732521166b.2
        for <linux-riscv@lists.infradead.org>; Tue, 29 Dec 2026 07:47:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798559277; x=1799164077; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aWUzIKZfNKqSmymHxpk1h6h0AWGfdhhqATiwSEhpiz8=;
        b=HAvc24w3048skBH8HlnnYGjWmyQGL9mQ8Y4iueDKWdXiwTwx4wedVwEXyS3CUFSi/k
         uMLMu4OolG86hFsywq/AtX6uIc+WqAMsH9ADySVsqj8xRbv4SfAVHl8lcZVVO46UGUOj
         FJAHQNGg0qlSJs/sL9zd6B2aB2TGOdg/Oy7GBbwfcnt1IyPsb1FvkcTm6fAKnNsobGE+
         ARITWZgL9UBXp4zpOktU96MfwucP3lk/bZcCN9GjfJb5o3w72/5vwaK+8FTW09i0FBmh
         qYmG5ZtUfMNZMHwV+YkBZFY8ONNi2OLnyNGlGoDZ3yxWnY2zmYFmwPAQQNaFL4ELwyzT
         shiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798559277; x=1799164077;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aWUzIKZfNKqSmymHxpk1h6h0AWGfdhhqATiwSEhpiz8=;
        b=avsgdOlB1Swe1d9/z48vjfbjKKnD0l0/Vhc2voCZ3/3OO0HjIwrwp/4axJZvqAN1rA
         MSpSPoBcEd+l5j7ZQLIWUk9PDXsnTR+p1hz4ySHHIKCLOBhQP7TiB0OwDrxfa0T2ZODi
         ERDu3iAyOAWv+JvM7RdI8x89WFnb12srncqghWyrH4RoS2lxpnLx8H5qHYnF/7Fh2gCu
         Vnpke2Qe4HQzZPO1FlAYh+nlEjJvfOsC4DwjorZiiaNl8SS8lWK+xqvUP21NYOkK/sNz
         nBJcfDBYUmk9syK9t+cCLFXjvHrwmXxQA7n4JIvoCITmZ07XTjC0G+9l3KglabkYVX59
         bXAQ==
X-Forwarded-Encrypted: i=1; AL+hErFChzNX7HGrSJTKLa5lClM0poKB+HW+ZQsT3Wxsz7qhgELINsKkcurAGjfZ4xFuFKO3apm7a489n2gVZg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFfprYwM2/cRB8LGGVvWmEHzf3SzeF+v3Gc/BQSYKsgcg8QMqsD
	RV/EHsGF18Z4Phty0WLBsJ9PsxS+5AURP3hGxhaVqheCccZbPwyxR2mqQE1lcx8e7cw=
X-Gm-Gg: AZFdTZd/rLR49DPodYbhrzfvGZnLlLop+xkihuXimAGgf9p1JNVhSE2Nx6WuzAYtiK9
	h0HWBu/2d55rWo/KzO4R7Bf13jA/0599UTKkIdCmkjm4WeaqF/5ZhDMMgsYxplob0I6Jv6xzi1M
	A5rghHLoCblh5lZ/StxZvhpDauoA/q2y2sK5m8OZOLFy7uTF9aEOJASdDEXRHZ56oq7P8jyZwO8
	vjtbHQorNW7b3vljlZpVTGmDHwPdBFCc1mKajzrX0rPkfIGMi7DLm35ARQ1uN3F66FmAVb4qtCE
	CRb9vbDyuk6xcHr0BfRhFNk1wfmQY/FRnU9xgysEyvu2ArGnnWJQOlECTe9t0Jo+em0bUbk61+3
	Y+ygzv+O9Lt/QDtyG7AzbzuR4V27cg2v7I1wZq+tcxyLemY5rhXQQ4oUPJZjrP2pY/Lf0s0pEgH
	8PDQdxyJtk7pVjNfE3nsER5kOi8gvOBbZmXVzt5STMzc9TS8BVdGf5lJEuItpvU0e7TrQGVLurc
	bHjpDxDKdNQiV5di3GVkXme6m0PQg+xrUnSez5dx49pZBrmUi/LlAIm7LjXIVh6bDiuWV016iFJ
	bmKh7FiaixBSMPUxO8QOwhirCtl5NXEhoSwZ1ChZb1tdNSMp87f/8jMy/N7TB+54s2Sw14dh6mF
	IyYM0/9L/5aexbFbIim9qaVLpqmxA3txUhvedIVyxc3hQ37Gm7hLapPpLXVTmgqTTNqNr2Wwkbc
	VWmK9y6UgYVZ2Bi2RQN0a0GkSKeLwW1bc9wioiE8dI
X-Received: by 2002:a17:907:db15:b0:c52:732e:b36d with SMTP id a640c23a62f3a-c59ea94561amr1400984266b.41.1798559277187;
        Tue, 29 Dec 2026 07:47:57 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm891205466b.1.2026.12.29.07.47.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:47:56 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: Luke Nelson <luke.r.nels@gmail.com>,
	Xi Wang <xi.wang@gmail.com>,
	Pu Lehui <pulehui@huawei.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: bpf@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Bjorn Topel <bjorn@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Utku Erol <utkuerol71@gmail.com>
Subject: [PATCH bpf] riscv, bpf: Mask the shift count for ALU64 shifts by register in RV32 JIT
Date: Tue, 29 Dec 2026 18:47:48 +0300
Message-Id: <20261229154748.1022517-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_074759_547130_07CD46F5 
X-CRM114-Status: GOOD (  13.27  )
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

The RV32 JIT emits a 64-bit shift by register (BPF_ALU64 | BPF_{LSH,RSH,
ARSH} | BPF_X) by branching on whether the shift amount is below or at
least 32 and synthesising the result from 32-bit shifts.  The amount is
taken straight from the source register and is never masked, while the
interpreter masks a 64-bit shift amount with 63.

A shift amount of 64 or more therefore diverges.  For example, a left
shift by 64 leaves the value unchanged in the interpreter (64 & 63 == 0),
but the JIT takes the ">= 32" path and produces a shift by 32.

The generated sequence also uses the source register as the amount
throughout, including after the destination low word has been written.
When the source and destination are the same register the amount is
clobbered before the high word is shifted, so the result is wrong even
for valid amounts of 1..31.

Mask the amount with 63 once into a scratch register and use that
register for the whole sequence.  This matches the interpreter and also
removes the source/destination aliasing problem.

Fixes: 5f316b65e99f ("riscv, bpf: Add RV32G eBPF JIT")
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/riscv/net/bpf_jit_comp32.c | 32 ++++++++++++++++++++------------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/arch/riscv/net/bpf_jit_comp32.c b/arch/riscv/net/bpf_jit_comp32.c
index a32fb59b74e9..46a06ade30ea 100644
--- a/arch/riscv/net/bpf_jit_comp32.c
+++ b/arch/riscv/net/bpf_jit_comp32.c
@@ -410,6 +410,11 @@ static void emit_alu_r64(const s8 *dst, const s8 *src,
 	const s8 *tmp2 = bpf2rv32[TMP_REG_2];
 	const s8 *rd = bpf_get_reg64(dst, tmp1, ctx);
 	const s8 *rs = bpf_get_reg64(src, tmp2, ctx);
+	/*
+	 * Shifts keep the masked count here: src may be the same register as
+	 * dst, which is written before the last use of the count.
+	 */
+	const s8 count = lo(tmp2);
 
 	switch (op) {
 	case BPF_MOV:
@@ -456,46 +461,49 @@ static void emit_alu_r64(const s8 *dst, const s8 *src,
 		emit(rv_add(hi(rd), hi(rd), RV_REG_T1), ctx);
 		break;
 	case BPF_LSH:
-		emit(rv_addi(RV_REG_T0, lo(rs), -32), ctx);
+		emit(rv_andi(count, lo(rs), 63), ctx);
+		emit(rv_addi(RV_REG_T0, count, -32), ctx);
 		emit(rv_blt(RV_REG_T0, RV_REG_ZERO, 8), ctx);
 		emit(rv_sll(hi(rd), lo(rd), RV_REG_T0), ctx);
 		emit(rv_addi(lo(rd), RV_REG_ZERO, 0), ctx);
 		emit(rv_jal(RV_REG_ZERO, 16), ctx);
 		emit(rv_addi(RV_REG_T1, RV_REG_ZERO, 31), ctx);
 		emit(rv_srli(RV_REG_T0, lo(rd), 1), ctx);
-		emit(rv_sub(RV_REG_T1, RV_REG_T1, lo(rs)), ctx);
+		emit(rv_sub(RV_REG_T1, RV_REG_T1, count), ctx);
 		emit(rv_srl(RV_REG_T0, RV_REG_T0, RV_REG_T1), ctx);
-		emit(rv_sll(hi(rd), hi(rd), lo(rs)), ctx);
+		emit(rv_sll(hi(rd), hi(rd), count), ctx);
 		emit(rv_or(hi(rd), RV_REG_T0, hi(rd)), ctx);
-		emit(rv_sll(lo(rd), lo(rd), lo(rs)), ctx);
+		emit(rv_sll(lo(rd), lo(rd), count), ctx);
 		break;
 	case BPF_RSH:
-		emit(rv_addi(RV_REG_T0, lo(rs), -32), ctx);
+		emit(rv_andi(count, lo(rs), 63), ctx);
+		emit(rv_addi(RV_REG_T0, count, -32), ctx);
 		emit(rv_blt(RV_REG_T0, RV_REG_ZERO, 8), ctx);
 		emit(rv_srl(lo(rd), hi(rd), RV_REG_T0), ctx);
 		emit(rv_addi(hi(rd), RV_REG_ZERO, 0), ctx);
 		emit(rv_jal(RV_REG_ZERO, 16), ctx);
 		emit(rv_addi(RV_REG_T1, RV_REG_ZERO, 31), ctx);
 		emit(rv_slli(RV_REG_T0, hi(rd), 1), ctx);
-		emit(rv_sub(RV_REG_T1, RV_REG_T1, lo(rs)), ctx);
+		emit(rv_sub(RV_REG_T1, RV_REG_T1, count), ctx);
 		emit(rv_sll(RV_REG_T0, RV_REG_T0, RV_REG_T1), ctx);
-		emit(rv_srl(lo(rd), lo(rd), lo(rs)), ctx);
+		emit(rv_srl(lo(rd), lo(rd), count), ctx);
 		emit(rv_or(lo(rd), RV_REG_T0, lo(rd)), ctx);
-		emit(rv_srl(hi(rd), hi(rd), lo(rs)), ctx);
+		emit(rv_srl(hi(rd), hi(rd), count), ctx);
 		break;
 	case BPF_ARSH:
-		emit(rv_addi(RV_REG_T0, lo(rs), -32), ctx);
+		emit(rv_andi(count, lo(rs), 63), ctx);
+		emit(rv_addi(RV_REG_T0, count, -32), ctx);
 		emit(rv_blt(RV_REG_T0, RV_REG_ZERO, 8), ctx);
 		emit(rv_sra(lo(rd), hi(rd), RV_REG_T0), ctx);
 		emit(rv_srai(hi(rd), hi(rd), 31), ctx);
 		emit(rv_jal(RV_REG_ZERO, 16), ctx);
 		emit(rv_addi(RV_REG_T1, RV_REG_ZERO, 31), ctx);
 		emit(rv_slli(RV_REG_T0, hi(rd), 1), ctx);
-		emit(rv_sub(RV_REG_T1, RV_REG_T1, lo(rs)), ctx);
+		emit(rv_sub(RV_REG_T1, RV_REG_T1, count), ctx);
 		emit(rv_sll(RV_REG_T0, RV_REG_T0, RV_REG_T1), ctx);
-		emit(rv_srl(lo(rd), lo(rd), lo(rs)), ctx);
+		emit(rv_srl(lo(rd), lo(rd), count), ctx);
 		emit(rv_or(lo(rd), RV_REG_T0, lo(rd)), ctx);
-		emit(rv_sra(hi(rd), hi(rd), lo(rs)), ctx);
+		emit(rv_sra(hi(rd), hi(rd), count), ctx);
 		break;
 	case BPF_NEG:
 		emit(rv_sub(lo(rd), RV_REG_ZERO, lo(rd)), ctx);
-- 
2.34.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
