Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E4D2606A324
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 03:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NTLWGRQ0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uuizm5sD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oDZYyn0nfdB+3FsFBmF5KZK872yCJ4chund5Ay3rEUg=; b=NTLWGRQ0ooKwJTKfqDy3A4HbfF
	7D9IWAVEDxauMFsugvF5lwEvQdGb1md8jZFheTEdqGdFR8rjsk1WxQPon06fN60IT4jaoXxICSfeU
	pMPLjBohNZ/bL6C+rvAQNPuBmdRn4sbb0uOW4o5eOHFWb5l9OGvul62/OzeuNRWfI7x9velDcJBcT
	i5AZsXgOLO+r4w+WrZLb7UBFb9WLfe1yhDtrPH1pDPc9MbVyS2+J/QUzMmRBpe6J1Y2aUjengFKKv
	Qd0wD7+LYPyx1o9nG5D33lBSuA1SJzIawaXs1nOFwb3CW7oosA2VuuTz7ZcgAfBIoa6phynZyrqgU
	4ym1sx8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXVYv-00000001X2U-3oMZ;
	Sun, 29 Nov 2026 03:26:49 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXVYt-00000001X0v-1tOX
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 03:26:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E102A60EFD;
	Sun, 29 Nov 2026 03:26:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D324B1F000C1;
	Sun, 29 Nov 2026 03:26:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795922806;
	bh=3vP/P6WH3DHR33aooOZ0ZqXR+fPCs+f/IKFyzTJ4X5M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Uuizm5sD1IVVQRqaJkttdqSQjgwS36evovP8gSPB6sOnf7/H/WlfMbvHi7uSod1eX
	 UqruzWtVYN+ZSBDPZNiI/dLNY1t3TLijOj1hleeGhersiHvkVajlCXes6lZXumhluL
	 Hij0rwAEuvh4iwTrNwCxqIIPNODAlcs+GpnCJSnjpJTcBRaghAVbbzqPlFEFib5d3n
	 DqKiS3LkHTSkhpWphn1t9Dz1UH8PETiLF64jpFG3qkc2oPkOEj5552XLHwg5wkyQiT
	 jZFcsRr4/bSIbiRbJXTLZi4bpzLqtcqZmImF6TWXnOb/GnSZKAtpxvuHkaSiM3RTT5
	 2c6QxJDfw4X/g==
From: "GUO Ren (XuanTie)" <guoren@kernel.org>
Date: Sun, 29 Nov 2026 03:25:22 +0000
Subject: [PATCH 3/3] irqchip/aclint-sswi: Add csky,c900-aclint-sswi support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261129-sswi-v1-3-003d9b8b9588@kernel.org>
References: <20261129-sswi-v1-0-003d9b8b9588@kernel.org>
In-Reply-To: <20261129-sswi-v1-0-003d9b8b9588@kernel.org>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Inochi Amaoto <inochiama@outlook.com>, 
 Inochi Amaoto <inochiama@gmail.com>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Chen Wang <chen.wang@linux.dev>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-csky@vger.kernel.org, 
 "GUO Ren (XuanTie)" <guoren@kernel.org>
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a match entry for the "csky,c900-aclint-sswi" compatible of the
XuanTie C9XX SSWI device. It is identical to the device matched by
the deprecated "thead,c900-aclint-sswi" compatible, so use the
generic probe.

Signed-off-by: GUO Ren (XuanTie) <guoren@kernel.org>
---
 drivers/irqchip/irq-aclint-sswi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/irqchip/irq-aclint-sswi.c b/drivers/irqchip/irq-aclint-sswi.c
index f48f042dccdf..9dc2b31f880c 100644
--- a/drivers/irqchip/irq-aclint-sswi.c
+++ b/drivers/irqchip/irq-aclint-sswi.c
@@ -181,3 +181,4 @@ IRQCHIP_DECLARE(mips_p8700_sswi, "mips,p8700-aclint-sswi", generic_aclint_sswi_e
 IRQCHIP_DECLARE(nuclei_ux900_sswi, "nuclei,ux900-aclint-sswi", generic_aclint_sswi_early_probe);
 IRQCHIP_DECLARE(spacemit_k3_sswi, "spacemit,k3-aclint-sswi", generic_aclint_sswi_early_probe);
 IRQCHIP_DECLARE(thead_aclint_sswi, "thead,c900-aclint-sswi", generic_aclint_sswi_early_probe);
+IRQCHIP_DECLARE(csky_aclint_sswi, "csky,c900-aclint-sswi", generic_aclint_sswi_early_probe);

-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
