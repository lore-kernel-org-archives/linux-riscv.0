Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E02AC606A31D
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 05:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FRT8as6D;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mKCyHBFn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MOhQWPVnlGQhqf2SFuMnHBVprkhACbVMIr/2qZmLDMY=; b=FRT8as6DnNjuiUx3Msh7eN8GHM
	XafVpu7EVHG0Af+xmIVlup7B8lrEHlNsseHymdjjtm9hMERvppqe/vbVqdmaQjI0CHiZkUuVPdMK8
	+81S6gnl7QC+So/cSfInfmbnDmRf75Wf6sqI4/CAjzaiJ5xuVnXWv+94j587vUgnO8WF7nFkW7Sxe
	MA4c57jFYQGAyuPKbrAKmVF/wCbVWAPNJchcu/drKBLIc5MoArhWZGsVhY5Tub3GXvF8EUiCPArFg
	MGohekbo3VFPbl6VUzyjD8cy74eq5FUkLUDDr4pnYZUU0f0QjJlCxzVukeh4RmCD3ZiTz34L/3wUp
	N9C96ATQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaRij-00000004g2h-0KTt;
	Mon, 07 Dec 2026 05:57:05 +0000
Received: from mail-dy2-x07.google.com ([2607:f8b0:4864:36::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaRig-00000004g1k-1U1A
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 05:57:04 +0000
Received: by mail-dy2-x07.google.com with SMTP id 5a478bee46e88-38754910f39so784638eec.1
        for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 21:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796623021; x=1797227821; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uA6ylw7Pe99Kl/SH48jHWd9j7j76MzM0oAZMCqZdTGg=;
        b=mKCyHBFnxXMbEPh5GWDxhuBPH2nm+QCawUh06VQHvWyQxO8ZWNwPTs5RgwGNMGHbs4
         Eyq2J72vs26tOig3JW0HyBQ3wo6UUtJRaWS7LvuZ7g5pkQk4jDZo2qI15HKrHOSueMI7
         Ja4RQF7NgNhJwpWbUjeyxRf8hKI/JEztZb2br/ERd7VIUjlOB92Tv4Ry3ny52Bm4Nebf
         z0gmeamOUVNFnjeBOSK+gAK8u+bJk0GnL8W3GxsoaAIo3NqI0A3eB/HRZ95akavID8NA
         dgMVh73WFRtCCSff09NieZqsOgOBPdnIVHRhw3tY4/SiDxx8/yZJMy8sUdOJNIteV1nc
         X1Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796623021; x=1797227821;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uA6ylw7Pe99Kl/SH48jHWd9j7j76MzM0oAZMCqZdTGg=;
        b=xUjZIspraj0lszBUdTMVK0UNwBONM46OqYBCuMNFcD97RW3ULYSaAmAt3dOg5vxbZn
         pL1+xQeRXzykZeM9EwJZ3NZex4genmNN4uleld8IzCs8YTKVAmj3T5aBQx8X4Z6LgIds
         +lDiutJ1uJVPxgvt+SwniqXNcB5POWSwKebI0vIRTfa7zuOGb8x6QwMpNiW0HsVVLiia
         RqwYgCnGRsMpY+L4xd+6DW+Ix8Kh1cAI3kurSa/tevxRdKWvNomsUIX2pJXib3rHetks
         Od0qbgxCjXCLcFVG8gYVgE0XZ+8XQ7HRkwjmGkgGSCHWcjaG9urUEMCAfY41VXOisbsm
         5AKg==
X-Forwarded-Encrypted: i=1; AL+hErG7Y8dfmB6MoEVzqcD8h0EmGggnrghk3LsdUlT0WWBLYxiDp8nai79YZichpA0jj2QUq2OPV0AiuCFIrQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uESL2IgOKjaquarz7WqklmR2Nk+dkUqSAB6U/LN66o/ARGkSLpy
	/iv+ulyo1ZxArIfrzZG9QqOnRd6VpZZrCYd5mc/Bx5omvS9cayIDZHdj
X-Gm-Gg: AZFdTZcLUeLIPirSoAAgoAHNQad7WZWgx+H5JsmGBLliKY9fPC8c8V2G6QqKjF+NHZK
	Hyw8uP0Kep8aMrXxzZ1W55O7h2tQxETbY6+qLjNM11cV95y0E6JZEoips/lk9lqHohviqlhIupx
	c5ySAYw5hHofPtR6aJumYmPEQiEEms4XD10oqSLEpAucIFZl68t+XdV9dplRnu535qMPtCGeLRw
	68kJWx3Tb5Xbb1/3QpCb6uiU/sp2RaPyObhw/ww7m5UnDPZmZb7cgNJMfgyApd5QobiBhBWbFUI
	jInIZ3hBM6LMoneTYnDL8Hm3lIpuXBVe5+TAHCsaC/LN90GthPL5YWjVMnnUsTB0YbQyNQ2UNKI
	kbcsQcLZnhCOuh36Z1bARjFsjsR4ZpC29YTl633PLPAJVw5s88WWMxtutvG4wZ4pRt2FhYxHf+g
	dNTkWexvxo9Gqar0C7xHPYUmFMZLvpwwxYH0V81ajPHp2wKW6eC+4SwIdF2H8Psr1wQAnpL6vaW
	IJ+RVPXZS0kc5WaS3Uq1m8hS5PAmAcFfAgW7LwJLlC1mV+B1IhTEl2BCW5oaAfbUmiqBa21f83H
	h0SKCyLpFgvJAlIS1IqtpRmk0Gb2Df4COfQj1Fc7Nb9573ztv2RitA4uMaGlDsu6unlsEgILvO1
	1VOWIDI0=
X-Received: by 2002:a05:7301:907:b0:386:c3c2:a37b with SMTP id 5a478bee46e88-38751fc4a6emr10453000eec.4.1796623021489;
        Sun, 06 Dec 2026 21:57:01 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm41814488eec.25.2026.12.06.21.56.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:57:01 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>,
	=?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] riscv: misaligned: Do not decode cm.push as c.fsdsp without Zcd
Date: Mon,  7 Dec 2026 05:56:53 +0000
Message-ID: <20261207055655.3554582-2-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207055655.3554582-1-youzih27@gmail.com>
References: <20261207055655.3554582-1-youzih27@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_215702_848228_CB3ACE00 
X-CRM114-Status: GOOD (  12.00  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The misaligned store emulation decodes the c.fsdsp encoding without
checking for Zcd. Zcmp and Zcmt reuse that encoding for cm.push,
cm.pop, cm.popret, cm.popretz, cm.mvsa01, cm.mva01s, cm.jt and
cm.jalt, and both extensions are incompatible with Zcd. On a hart
with Zcmp, a cm.push with a misaligned sp traps and is emulated as
c.fsdsp: eight bytes of a floating-point register are stored instead
of the register list, sp is not adjusted, and the task continues with
the wrong stack contents.

Only accept the c.fsdsp encoding when Zcd is present. Otherwise the
store is not emulated and the task gets SIGBUS, as for any other store
the emulator does not handle.

Fixes: 7c586a555a48 ("riscv: add floating point insn support to misaligned access emulation")
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
 arch/riscv/kernel/traps_misaligned.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/riscv/kernel/traps_misaligned.c b/arch/riscv/kernel/traps_misaligned.c
index 6e8ae6c66322..4e5d1d09a71e 100644
--- a/arch/riscv/kernel/traps_misaligned.c
+++ b/arch/riscv/kernel/traps_misaligned.c
@@ -387,7 +387,9 @@ static int handle_scalar_misaligned_store(struct pt_regs *regs)
 		fp = 1;
 		len = 8;
 		val.data_u64 = GET_F64_RS2S(insn, regs);
-	} else if ((insn & INSN_MASK_C_FSDSP) == INSN_MATCH_C_FSDSP) {
+	} else if ((insn & INSN_MASK_C_FSDSP) == INSN_MATCH_C_FSDSP &&
+		   riscv_has_extension_unlikely(RISCV_ISA_EXT_ZCD)) {
+		/* Without Zcd, this encoding is cm.push, cm.jt and the like */
 		fp = 1;
 		len = 8;
 		val.data_u64 = GET_F64_RS2C(insn, regs);
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
