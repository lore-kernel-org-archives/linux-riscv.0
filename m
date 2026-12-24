Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D7EE606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 10:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D9zsB5hZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=bdr/bswZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=TALpf27TIUBbAEjLcnp2G5OU3Zx8E26IqUlhZ17Dmjs=; b=D9zsB5hZgZWyQMAHWNX3wCukDh
	cMnjPyDMvZkjxbJ6l/CfP4mqJjandKQFTWRucSbr0Ufz6non/gALBk6/jWVXh3EJssZ8XdEMcc4zg
	KwrkwGLk/moRIIeagQj+6oO8P4zsPR4dq9UvzzxLZsg4ZZg7pNmG2J4s5IrUG5l0x7AVMpEklkb+V
	UD3Y/OXjcnomp3o3vFwswBnQv9SvK8DuyBHXF4T+7XTkQa8tDtgLdvpd4v87sx5Hmi/VTFdz2odXu
	mqPdBZmFV9dF+MdVgvrH+ZiJveIndj4fbyJkmxdKoR6XXW5yBMsrCnyVCLHKgPD+Zleh7Hozk33Ok
	v9xQl06A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xggNP-0000000Evcu-3uMH;
	Thu, 24 Dec 2026 10:48:51 +0000
Received: from smtpbguseast3.qq.com ([54.243.244.52])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xggNL-0000000Eva6-3hJz
	for linux-riscv@lists.infradead.org;
	Thu, 24 Dec 2026 10:48:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1798109280;
	bh=ns5vpVBTz02IywUSjNAzSba9MPYugVkrLiW2ZCRxLI0=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=bdr/bswZAb2BI1of229EUHSoijT45crBYRWJHlpAh02wrJ8J52wMlTKk8K7koOx46
	 CH2MMhCuF/QbupjFC5ZiK2ZxCVAfz3cocoYywrlFYZqglMrNzyiuGCTkT/VMsqzIeC
	 DOMC1zQThX1EskTh9rQXwmkNobnq8IUOBFKzQQ0Q=
X-QQ-mid: zesmtpsz8t1798109272ta4a5fbb9
X-QQ-Originating-IP: FEaySuHO6uS01h/TDGWs/dtgRrZ3HVP5WgZPK7xRYFI=
Received: from snode2 ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 24 Dec 2026 18:47:49 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14907187023779536828
EX-QQ-RecipientCnt: 15
From: Liwen Wu <liwen.wu@linux.spacemit.com>
To: sunilvl@oss.qualcomm.com,
	rafael@kernel.org
Cc: sunilvl@ventanamicro.com,
	lenb@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	wang.yechao255@zte.com.cn,
	zhanjie9@hisilicon.com,
	linux-acpi@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Liwen Wu <liwen.wu@linux.spacemit.com>
Subject: [PATCH] ACPI: RISC-V: Remove obsolete IRQ check in cpc_read_ffh()
Date: Thu, 24 Dec 2026 18:47:48 +0800
Message-ID: <015480A9144297EB+20261224104748.2349861-1-liwen.wu@linux.spacemit.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: Mq4JDf7uqLpkHB36GJw3ajIztRg8GrcI+GXv7+bSOHgtATm2ZcKN8OrT
	oVkO6Zh+a4kezF0WWL2y0Uh3DcUepIoKIbY5KWbh0ZupbOzqcD6qs1qZ8b+/nlnBjEwsuYw
	fd40Yp2dKGGkN0nlQUdeOGfcJyBLGN2snaL3tw/4oHribTsFUe9ckoKz+tEKNdHb90Bf2m1
	aAaCXsb1Sgr2OMStXeBXB0vl42XeUAIrz6EqBKluWh4IG90oIE4H68/7AxOgqeBgO1nbblD
	g8Kf+JuHHbKdktVkMq+HUQTmfrKDhoPJ7v8bZHLhUzksYMd4YS25DjOczv7DWkYrNnkSpxc
	qQizitGGLOlZq2Yti7B5zlUQdfn8Mg2AVSTcdA8uGCkRIGXLhb7+Bc7gxJTZDpygOyozTGC
	4lRuEnqXGoDX8snDARP+kEVJrhSMVEkQoamJv3tepbptAh3WQJK2Et87IZSSWSBZxp7uvI6
	bgnm+tmiSriyc84myQlHmg/dsOuZQK3sCiZkBZCBjOX2Tu1wyjK9Ikv2qBjw/Ye7RSyWFeE
	uOp/JQNm+YTDwDz7BX4Ze5MjfOt7TqQMUDSXBj9jswQWCwsljDTbJIC65ddHU7zfGg0wK8G
	MExi9/VdF4vP6FmAcffaTLz5A4moaqdqhgOuWioQK7uYs/Vih/dgbPngESdppWVstaPBoxm
	pGMSOlVtJtX+u7V9ONZuheMVxU3SvpaduISA2i82fGQLpNh/2dXuWlaAIaJI9YY7+E+HAqh
	OafQsEhPg/tmqehlKRH+uNNEfyYNEr+EzlIf4giBx1Vm02rdeHyWU+gIKdVZmbjEhHYZ//P
	9DTF/xnJwyciVKA+BXvpgKovy6kRPZ5HgsHC5mZ9ZNz2l5U0N+TCmlB5aJsBAYSfuOY7tsf
	3u5ZbDpnwTrjmPayEHMpnFRPKw0PThcGgev2LggE+a1whApFs800+9VIWyBxP90AMnXL+xg
	ZxhfgDAldbiVA1Q7k/UKQ+mjRqi8SBJEi4ujiw3nnJmsOUt3TQ7CsynLwGVyOaRWJ+j4CYc
	/PGwNuu3zFtrkjaJGfacSyF1MrF3Lgxr0AxuvqTOtG6sLti6RY
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_024848_446516_A2E60A1F 
X-CRM114-Status: UNSURE (   7.01  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit fcd035659dae ("ACPI: RISC-V: Fix false warning in
cppc_read_ffh() for same-CPU reads") added support for local FFH
reads with IRQs disabled. However, the original IRQ check remains
in place, causing cpc_read_ffh() to return -EPERM before reaching
the new local read paths.

This prevents CPPC FIE from reading FFH feedback counters from the
scheduler tick. On a SpacemiT V100 server, the resulting warning
flood during poweroff prevents the system from shutting down.

Remove the obsolete check as both the SBI and CSR read paths
already reject cross-CPU accesses with IRQs disabled.

Fixes: fcd035659dae ("ACPI: RISC-V: Fix false warning in cppc_read_ffh() for same-CPU reads")
Cc: stable@vger.kernel.org
Signed-off-by: Liwen Wu <liwen.wu@linux.spacemit.com>
---
Tested on a SpacemiT V100 RISC-V server with 80 CPUs. With this
patch applied, CPPC FIE works correctly and the system powers off
normally.

 drivers/acpi/riscv/cppc.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/acpi/riscv/cppc.c b/drivers/acpi/riscv/cppc.c
index 6eff147..774816a 100644
--- a/drivers/acpi/riscv/cppc.c
+++ b/drivers/acpi/riscv/cppc.c
@@ -99,9 +99,6 @@ int cpc_read_ffh(int cpu, struct cpc_reg *reg, u64 *val)
 	struct sbi_cppc_data data;
 	int ret;
 
-	if (WARN_ON_ONCE(irqs_disabled()))
-		return -EPERM;
-
 	if (FFH_CPPC_TYPE(reg->address) == FFH_CPPC_SBI) {
 		if (!cppc_ext_present)
 			return -EINVAL;

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
