Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BBC2606A31F
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 19:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OQSJHtjr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gHkezyjc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=m/RtbEOpkfdctPziXITTftAfDrZU2cUKtiq8upUWM9A=; b=OQSJHtjrREXHe34EdvDPweriQe
	e9EjGudHQksHF6Kl5fLwKMNWmKzvHEVkKV6dt8AcoSymIt++y5xaEpIkZRbZEHC7KHpt47ZrA02BM
	gxWzA4noNmR6T5ZNytiMLkOl89CRYeBcJtr0cQtv0pQts/iZVn0mOKs7No+3UTcTUlGBTUPGJvUvy
	WVa5qXN3s2hGiLYknL8z0SmyDW7D2rOIpIC0Bw4YqfXUoDmE8FnEEmZyXsZgMiBQ1HweNZQ/ptf56
	RSxG0maz9894ZUC1VsuCFPLuOz6o+eFAwTI3COkAjcRR78eAA8HF8yW6J+Lo7sygXanIh0+h1NG8h
	2OvQHCDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xicwe-00000004US7-0tBP;
	Tue, 29 Dec 2026 19:33:16 +0000
Received: from mail-ed1-x52f.google.com ([2a00:1450:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xicwb-00000004URj-2Dky
	for linux-riscv@lists.infradead.org;
	Tue, 29 Dec 2026 19:33:14 +0000
Received: by mail-ed1-x52f.google.com with SMTP id 4fb4d7f45d1cf-6d27e65e629so10396209a12.0
        for <linux-riscv@lists.infradead.org>; Tue, 29 Dec 2026 11:33:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798572791; x=1799177591; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XNoeLc0KL97B2oMUn+4/MPPhzO+m7PIOQSAe7c07an8=;
        b=gHkezyjcyAUVDscX2uEh/Dxv/mhwkuxwjxSTbOqVN0uXcAcZMu5tzUAS4XNB70mhJN
         YryfBHEbORPh5pUSVIBpCAcIwn/vV3TGWaVub0R7qJOV75pI5Yi2cy4xjmA2EwNig75b
         XobYe46/8PnTwVWmXAAY0TZTWvHNYWkfPbZwZ9n8SiHrHBTgJxh5WYWxUI08RGyDKb50
         F5DgnVnt6U1cG82Ih6Idhw7raued2SSxCidkDk1ZNgSLurIo7PrpEtYkIu+C2zH4hCzM
         /V/HkGlksOEbZ9HHzz01oT07gnaN+5x+bN+8vVPeDm7vLF+J/F3PFxlncstLiw3dE2+B
         ZL6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572791; x=1799177591;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XNoeLc0KL97B2oMUn+4/MPPhzO+m7PIOQSAe7c07an8=;
        b=Oda0EwXiFBIe7OI18K+eLEbFYxbk2F4xdLuqNjeAAG7crovVm2UGXMQ6PN+ENTqF9+
         D9ywB8ij+mhRoaOK3fQ/aqGKQoffd4YB+tGj8dhaHtEERsnAVyIEgTxyzM8oQvD+424F
         IoGCxVGTVxtx1Xp27KnSPL3OHVrayneS0964zn+4XLKxYfYOKUe46sCPdjb0ee/t5hbC
         BNTmR56Bapy1GeQj9h0Eol7ijG8xdJW+RP2xn0VPsVR5ZXnCQDr8hpSgYAvyvq4XruKG
         mlyRj816rcW6aJSzGV8bOFtBPml4p5YRsTBRKaY5J86mx6TAr9QigFRSRlj6gGhAa6aF
         LYCA==
X-Forwarded-Encrypted: i=1; AL+hErGaVQJqyP3v4MAQlIWNxvexEbilOBVmt2DOfZ/wveZPFyo6mnEy5X35aP5WH6xs6SakUtOfnjaKcPAy8w==@lists.infradead.org
X-Gm-Message-State: AB4q+uFiW/dCctoRm59/49u/xRp1ckhhS4OobQ1jr5pQAp/zCAbZ3P3a
	xXB3HrUlj5NmHkLkxQ2Wrzx8P3hA34P/nYlomHn2Jsa8wyUu9R2HSqrw
X-Gm-Gg: AZFdTZceQn07wgT4sestV1OcyrQw+NjbhO1hFL0l14Me+WyI7hZ5NzqAHWrfniNF9P6
	5i13QXCjMh3AlF6GV9qGNkb0s3HNfLV1tpK8bUQwCoBBIBgARXHlIZrICRfRNureN3kW9+zy96T
	2k7owqXBXSVbSCRXEmoP5Z9m9c3wmWoejIosfD74QKnBKj4p6UGrb64IKR6yq2sqYq8SHDJVEZS
	/mKHMaexD/ef/GQ2XSohWAZiOSyxmLp+N1HaWjFkn8MREdHddtmgkQLTkA6vKbBUemhTxIoKVfB
	XTRlVPpq8zRiTwKqpZ82Xjr4hsgk9rsb+UYschGmZgjTly00sJhNnkFi3GnR1wRt3AIPAU1WOIl
	jg29FM2Q3HB7kjJhlrARNo5Hog9mG4hUFwdme2/QeZKuwJSKgjsb29nfwagm4JLYu31fnbWKo38
	KyqDw3KiOGxPB55vUi5YLYM4OhROlyTtw8zhgWUV5ewwc66rPrQFF1YwnAj1JOCVWYusulv9h37
	JyTK+vl93i7F0DwtxwSci8ks9iyK9lhOvCq6QXaf8E7zdhMHvhQszubNJ42S3BrrSp5bFoM9/iX
	Dwb1zvaC4813xGMk5i8dK8n2GRXUalOgusxemEGfgSgPTrkmg66BoUcxFyVgDnLicb+ZkAYqqr5
	YLfDwOlMrlYrZCNi86CZx5CPHWdqJgp4j4bzabWV43b6hJvuupc29WviYTdBypPy1+kbJFsZIje
	1QqFhvbCAb5VJ/Qxp6gmpE60MwndU+luMIxihDb96PHGDyZUTRLnyd4NxI+lN1+A==
X-Received: by 2002:a05:6402:c4db:20b0:6d4:e9d2:31f1 with SMTP id 4fb4d7f45d1cf-6d4e9d2389dmr6054887a12.0.1798572791221;
        Tue, 29 Dec 2026 11:33:11 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d02e5279d1sm7966090a12.25.2026.12.29.11.33.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:33:10 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: luke.r.nels@gmail.com,
	xi.wang@gmail.com,
	pulehui@huawei.com
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	bjorn@kernel.org,
	bpf@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bpf v3] riscv, bpf: Do not count a NULL-slot tail call in the RV32 JIT
Date: Tue, 29 Dec 2026 22:33:03 +0300
Message-Id: <20261229193303.1130041-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229170450.1029249-1-utkuerol71@gmail.com>
References: <20261229170450.1029249-1-utkuerol71@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_113313_612179_86E41612 
X-CRM114-Status: GOOD (  18.02  )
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

emit_bpf_tail_call() decrements the tail call counter before it checks
whether the target slot is populated, so a tail call to an empty slot
still consumes one of MAX_TAIL_CALL_CNT.  The interpreter checks the
limit first but only counts a tail call once the target program is known
to be non-NULL (see commit 3733f4be2870 ("bpf: Do not increment
tailcall count when prog is NULL")).

As a result, after MAX_TAIL_CALL_CNT tail calls to empty slots the JIT
refuses a subsequent valid tail call that the interpreter still runs.

Check the counter without consuming it before the NULL-slot test, and
decrement it only once the target program is known to be non-NULL, so
the counter matches the interpreter.  The same fix was applied to the
s390 JIT in commit e4094d56c559 ("s390/bpf: Do not increment tailcall
count when prog is NULL") and to the powerpc64 JIT in
commit 521bd39d9d28 ("powerpc64/bpf: do not increment tailcall count
when prog is NULL").

The buggy in-place decrement before the NULL check was introduced when
the counter was changed to use RV_REG_TCC directly; the original RV32
JIT committed the decrement only after the NULL check.

Fixes: ebf7f6f0a6cd ("bpf: Change value of MAX_TAIL_CALL_CNT from 32 to 33")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
Changes in v3:
 - Drop the stale "tcc = temp_tcc;" line from the comment above the
   epilogue jump; there is no temp_tcc any more and the new comment on
   the decrement already describes the counter update.  Comment only;
   the generated code is unchanged.  Spotted by the CI review.

Changes in v2:
 - Correct the Fixes tag.  The in-place decrement before the NULL check
   was introduced by ebf7f6f0a6cd, not by the original RV32 JIT commit
   5f316b65e99f (which committed the counter only after the NULL check),
   so citing the latter could misdirect stable backports.  Add Cc
   stable.  Spotted by the CI review.

 arch/riscv/net/bpf_jit_comp32.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/arch/riscv/net/bpf_jit_comp32.c b/arch/riscv/net/bpf_jit_comp32.c
index 46a06ade30ea..3931adf5f78f 100644
--- a/arch/riscv/net/bpf_jit_comp32.c
+++ b/arch/riscv/net/bpf_jit_comp32.c
@@ -811,12 +811,16 @@ static int emit_bpf_tail_call(int insn, struct rv_jit_context *ctx)
 	emit_bcc(BPF_JGE, lo(idx_reg), RV_REG_T1, off, ctx);
 
 	/*
-	 * if (--tcc < 0)
+	 * if (tcc == 0)
 	 *   goto out;
+	 *
+	 * Only check the counter here; it is decremented below once the
+	 * target program is known to be non-NULL, so that a tail call to
+	 * an empty slot does not consume the counter (matching the
+	 * interpreter).
 	 */
-	emit(rv_addi(RV_REG_TCC, RV_REG_TCC, -1), ctx);
 	off = ninsns_rvoff(tc_ninsn - (ctx->ninsns - start_insn));
-	emit_bcc(BPF_JSLT, RV_REG_TCC, RV_REG_ZERO, off, ctx);
+	emit_bcc(BPF_JEQ, RV_REG_TCC, RV_REG_ZERO, off, ctx);
 
 	/*
 	 * prog = array->ptrs[index];
@@ -831,10 +835,10 @@ static int emit_bpf_tail_call(int insn, struct rv_jit_context *ctx)
 	off = ninsns_rvoff(tc_ninsn - (ctx->ninsns - start_insn));
 	emit_bcc(BPF_JEQ, RV_REG_T0, RV_REG_ZERO, off, ctx);
 
-	/*
-	 * tcc = temp_tcc;
-	 * goto *(prog->bpf_func + 4);
-	 */
+	/* The tail call will be taken, so consume one from the counter. */
+	emit(rv_addi(RV_REG_TCC, RV_REG_TCC, -1), ctx);
+
+	/* goto *(prog->bpf_func + 4); */
 	off = offsetof(struct bpf_prog, bpf_func);
 	if (is_12b_check(off, insn))
 		return -1;
-- 
2.34.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
