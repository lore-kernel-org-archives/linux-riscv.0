Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C92E6606A335
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 16:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QACrj9q+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P6l+4q/H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tlZje17uaWyBLbo+y4sZtkTp7/qd/uS2YOr0wGhSRyI=; b=QACrj9q+wVowQjh4dlZvCfiGXv
	LgYWpqEPfoL7xJPLBVhTGoRN0O5apo/BoL6jVmgRtnoguGtBTr+eRDSC/XZZBDHKBPybSq8fWWM6v
	jy1JhcTuE3ohUxwxetD2TPen2LhmGMcTD1RevT0wvmRvWLpyUE2JI2dz53vnYsXr07q7bAuJqiohc
	afsLilNEqZyJHXG0trmMbwnFHLmdmGW4pcUYMEm0M4izMRJDdrHwra3gZJGTRn0cbd/yL5N8f476V
	SfhT/8GI+T827IzstC2oQvwsFYpfHH6X6f3hwshndzxgopVEyEje/8Q6CHbOdzwQmYctB9zCC4qiv
	b4X9Dujg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiaMc-00000004J0E-00Qy;
	Tue, 29 Dec 2026 16:47:54 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiaMZ-00000004Izr-2eMX
	for linux-riscv@lists.infradead.org;
	Tue, 29 Dec 2026 16:47:52 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c59a3761303so973217666b.3
        for <linux-riscv@lists.infradead.org>; Tue, 29 Dec 2026 08:47:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798562870; x=1799167670; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bDGchIaFGGrRh8QIYrCowU9QRau7SCqm915E3F/icr8=;
        b=P6l+4q/HYbndCA32haGY8l02ZV1rtay8ym4fVtUp9EOuHXHxFyFib9R7E1GGMhbKdZ
         FA96CwXhvB9KjBfx/NhvEgIW7Jx48EXAiIt1TUNk7VcnoL+vZCEmbScMaNPZeiCadAjZ
         QIR24oKVaE/znWGOYxDPetg7mP0SLNXSHDTgIz61OxiLvAE9cjVwcT7GKSutXXQ2XeO0
         H7KvjQxWSiOaOUX29aVkG9D7ii57dj7qnowr2nfAh8H7Rh+yAW4UAttJpOjeNJSXn2ZZ
         U2K+t4vOFKUT+JJjy59zwgdOTD8sZYCqGF5EkdBgIrb7X72WZ9RCMqjypTqeosxtlMBl
         vMzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562870; x=1799167670;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bDGchIaFGGrRh8QIYrCowU9QRau7SCqm915E3F/icr8=;
        b=xK9+5O2UgMYm6TTORzbmtgA1K01LLr4cjQzH15RrAJ3EImA8fzAy+QpjeoeeAM6ajO
         GcdpAWkBh6lMSLujHeIrqRK6fXY1crwADvWhgiQYigIxI2bIpRP2YNz9sWzqUSidGqPu
         UnwDgZ/dcXNkze/LV9iuM1TRlzswgsak19rEeT3LW550IK06MozDRedyv8lwh3Zxcw6+
         is5IX8n4FxQNmlU9oWEFwVDgn7E2Alu/bmf6ZhvKlAqMsrBaG/wGK9hD3kH1EvSPv8gN
         KMZsV9xRX3DZnEllnAfc8pSRPAbuFWJwn/LANrMyF+cU3gCnxf7ighHm9tNjn3/hUGb1
         G1gg==
X-Forwarded-Encrypted: i=1; AL+hErGx8c0F6OUMAfO3IxKY/M76wu8+6Vt2HjaHd1aP36HocFle/d9yElW8LFSre6am7B+NDvGZPWw+HCzlzQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uG+O8t82YDjuc2LoGIZx1PG264dtfKFtT6Bv9iYWy1TJrqe3RuP
	bINzkdQnM+r07Pq/bqAuayMGJtedgiaJqjEAR8rLtDp/v6tsxnIdc2FW
X-Gm-Gg: AZFdTZem9Jm5MZFSCqmruu71aJDmIB0TjQUOEBYwt90LdwK26mrNXR8X63g1p5UxgKL
	r0+k5w8UWnzbzfzUJRFKXayqMShxrMBoHE3kB8FMBoYtDdyNMOWeo8Obm4VtcmxjT7A2OFewsvf
	mcE859OOc+IhyLMYLfbEaDbOg/frkMh/Ui9p1g0G9+QauPZaForrSUUmwVNhiJsjvTVcXSQOubW
	4i9zsbxPlkmG9YkA2up0shgh0chXqMRbZ/5vzpbVEGdwpjuNjXncI6kUKJBmsxUtKDGvkqjktdh
	BjXO1fVNWXUbqYSlxkoMZTUodBLUEek5U5ftn2y0bKCfQsGaEzH5t6y9rLOIlj3yZX37e13OMNa
	xE/0B1bPMz4yAzfOEL9VZVbdrSBqq2v4QJl6ujUrge10NWdVqE1JUpLIsYwWnJYGuxP+UysyJp4
	GvZiImbwEJzwxvhT+7B/pjiRt1tv0Zk38Y5VAliJMjcRDKTsOqRcmBxtGSluZiwfH1KTBYiZ/Tu
	ym7y2lDCoshXpL+fIVyrd8uog6hI1JmWuz4mkkOhMFfMWpkCXHDM5xHN5M3EyxoNMVS7uoyYod4
	X677FvxpAWwQax7KG/BEBvXlEJUa0Y286p/4A5dQoQO2c4BIKPsZZYmwL4ueS00iJXWTv2E5lPf
	/UAo1yS+XYI00yrMEQW7e8HFSTsZlrhYpvuI8wzHFrQ17s8fHcbyxo+Mj0HrZjVnt5ps1emhR25
	Woc6C802DDVXpSKwyPqLePmQNVJdMGbe9nzXRdejDF
X-Received: by 2002:a17:907:85a0:b0:c50:6bfa:3235 with SMTP id a640c23a62f3a-c59ea82dbb0mr1523824066b.45.1798562869610;
        Tue, 29 Dec 2026 08:47:49 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a44039dsm908914266b.10.2026.12.29.08.47.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:47:49 -0800 (PST)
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
	Utku Erol <utkuerol71@gmail.com>
Subject: [PATCH bpf] riscv, bpf: Do not count a NULL-slot tail call in the RV32 JIT
Date: Tue, 29 Dec 2026 19:47:42 +0300
Message-Id: <20261229164742.1027948-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_084751_685132_EF225981 
X-CRM114-Status: GOOD (  13.10  )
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
the counter matches the interpreter.

Fixes: 5f316b65e99f ("riscv, bpf: Add RV32G eBPF JIT")
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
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
