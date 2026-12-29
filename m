Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F13606A682
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 17:05:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=leTXNOMP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f1WthfVd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZhqSG4FDojHqP2zVBQc/vRylU7YpHhwOiCqIyc0J1fo=; b=leTXNOMPc2jis7l8wqvqKDDSBu
	gwHr6fB2Em044sP5LIoKMVYnJOCWvDXQpga9G8HjGC5K3cusHke2tlW15B3DfnNMRpC3Cb0dRoMbp
	7obzvgPbzRb3u0y8m567JnDecsrgmSqUhlW0/yvi8I2/Q7NWwLIHTk74qKwnSRRSPsjhlBv2DlO58
	xygLe4Tc5DTl7FbFIQX24eZyqp0YO0ZBdCGhemCuDWLm6rM4JlId517azH1S/r3OnvSwUl+WWIwmk
	qGEdiVG8FCyQ6jR01vNLyroCCnarkvUr2c8oZ0oWGKES/cPGzUq6PXnv1UnoqB6QvQl8wTT+JYzLL
	03GUa9bw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiadD-00000004K9d-1Yfk;
	Tue, 29 Dec 2026 17:05:03 +0000
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiadA-00000004K8u-3Y63
	for linux-riscv@lists.infradead.org;
	Tue, 29 Dec 2026 17:05:02 +0000
Received: by mail-ed1-x52e.google.com with SMTP id 4fb4d7f45d1cf-6de3cd256a3so2025949a12.0
        for <linux-riscv@lists.infradead.org>; Tue, 29 Dec 2026 09:05:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563899; x=1799168699; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I/Hdzu9oZuh+Bbfq+qQqTEezw/WSGvw4z38BQQYdnuo=;
        b=f1WthfVdcobtRXbxd/TfITDBL21DC13743KeEHFVKaFB/VK4bxgzZUQGqGoHSiDUyk
         z0uYdq7OiPVF5paAAKhFBy2S9XdrD7JQVAaIYaHqBgTJADbiqkggtS9xTvuc2Biu6Y5E
         SUunccsusl3zI2Ll0+whoDRdFFCOnVBY70hGHlusTLBhQuJhCfKmAJojNMRAt33eyU1u
         ugCTfYVoao3A+mp8h5otaWI2LVmrjbLQLZ0oVuAcFcoSPWmPD5LDCkscGs44B6dVGerc
         pbOFJ47o+f6LnAY2YFCG+AoyleVzZRJvzBvms+hmf2sbGR9YSb9q8FH+f4o1I6djrBjb
         HR0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563899; x=1799168699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I/Hdzu9oZuh+Bbfq+qQqTEezw/WSGvw4z38BQQYdnuo=;
        b=RV+5CnV6Mzmg7yJxT1RVgbj09o9PfipDiaHhTWS5NgIVVlP0Ygo5Cj0zTJiUS/PxhL
         GINi7YMMF/RslLvuFi0JZW/QYDwy7IOcUAgZEPtOQJKl3e3iVXsMklMi/Mzd66lFuy63
         pn4DOa4KhrMLnPET+QKu0NAQPYIJ3IppKqW5DwTArj9Jqve6X6PzcvIY2GCw02RRFPWK
         r4Txf2OUv7R1Gt84mFAd4HgO1X5pLGVLaZZYY0sMF9actgqlN29t/ZXVeLuSU7kOoSsy
         RT38OPskuGcfOTPRjx3B/fhr+zV39z3QVqW9+rY9QO2sjhVrnZUPqK0FScV4t+HU5Vza
         Jxrg==
X-Forwarded-Encrypted: i=1; AL+hErFIkTRrv2MkCAHT9hSN1IBJTFQ6cgkBrEIsNnAa+RYR+njiGE3D2KB3IpXsqHb3CMkesFSU/GwBacoXug==@lists.infradead.org
X-Gm-Message-State: AB4q+uEm4zirZGJ0HFbef/Hy/cwZwHl/c94MnaSyXiSAXJZibTXT8eIU
	pvSSSyS7kHEimn2tCE+AcoQEmzANmDmNaM8I0iS2hSrmYYABtVGh7NCY
X-Gm-Gg: AZFdTZdhb5kLJQ9N+OUJQVjNSkdVgWOxTB4vqINsGOeLzwnR7z7/p1EIQpl1X/Kyi+4
	wLSOhzfUR+T6E2lG2b1ZLbELR0TdZpcA0AbJeymGJFSn4J+l64DZQFAcr5q5dZ2RK89Hn/ECOsv
	Tpry8yVuB8ZCvGj0jFYznUOfhHbvhnW2imdmgd8h9e784u6FlJdsDhPQSEM2uQVlvZLA+Rq3Zn3
	NSd6mE0nUcSJK7PWjGuFtqR0EUfgAjOSNNvFVS11AR69oD1PpW0P++mlP4dzoKVcVtO02tDKoaS
	UapAbdzCoCb3hZB0gA2glUtCu/vM9o33aFnjeO5iph5zfKWeHuPaBnXA5O+Yk5IEbe+kHUrcHjn
	o+QZtNiGRusIuujydpfHIhURbPXMhZdE/OnMpvuhKbzRFbB5cdb4zn4j9FfXbqk37paKGMzRQ2j
	Lr/7m4uRFzqbujqKFCCqJauH8ZYl+HlkpXI7tT6zLY5/ZdPQl4YHjRTp9q6e2aTWUXbb30rixgs
	YKe2qrWqAdEhaYHXowrdFV2uD22hsMXAmqhxK+THxZlXvIapQcRX7W0DcRFqkh73A1kYe5Epi6b
	GMsR3KOe9BtO1DHvK6RFQVzuct1aaknXgn+HmEMoryva9ojCSbCvfK16Vz1TtRg+gOkaulJZnC6
	dZbflOiBbDildxB+GL7ev1zdFGsDAvZ5slDCfLKJWqTIuj9RHE5fOjILjEjfWEOa/0U2na/tKV9
	lFkym458wm+H+M6eoon/b7XJDPrywmWm3qv0XBJmsD
X-Received: by 2002:a05:6402:a6c1:10b0:6dd:26a0:6138 with SMTP id 4fb4d7f45d1cf-6dd26afc41amr2495768a12.33.1798563898238;
        Tue, 29 Dec 2026 09:04:58 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm8298247a12.30.2026.12.29.09.04.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:04:57 -0800 (PST)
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
Subject: [PATCH bpf v2] riscv, bpf: Do not count a NULL-slot tail call in the RV32 JIT
Date: Tue, 29 Dec 2026 20:04:50 +0300
Message-Id: <20261229170450.1029249-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229164742.1027948-1-utkuerol71@gmail.com>
References: <20261229164742.1027948-1-utkuerol71@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_090500_907337_1B83D376 
X-CRM114-Status: GOOD (  15.67  )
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
Changes in v2:
 - Correct the Fixes tag.  The in-place decrement before the NULL check
   was introduced by ebf7f6f0a6cd, not by the original RV32 JIT commit
   5f316b65e99f (which committed the counter only after the NULL check),
   so citing the latter could misdirect stable backports.  Add Cc
   stable.  Spotted by the CI review.

 arch/riscv/net/bpf_jit_comp32.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/arch/riscv/net/bpf_jit_comp32.c b/arch/riscv/net/bpf_jit_comp32.c
index 46a06ade30ea..e347b2aba0bf 100644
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
@@ -831,6 +835,9 @@ static int emit_bpf_tail_call(int insn, struct rv_jit_context *ctx)
 	off = ninsns_rvoff(tc_ninsn - (ctx->ninsns - start_insn));
 	emit_bcc(BPF_JEQ, RV_REG_T0, RV_REG_ZERO, off, ctx);
 
+	/* The tail call will be taken, so consume one from the counter. */
+	emit(rv_addi(RV_REG_TCC, RV_REG_TCC, -1), ctx);
+
 	/*
 	 * tcc = temp_tcc;
 	 * goto *(prog->bpf_func + 4);
-- 
2.34.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
