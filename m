Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38443606A32C
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 00:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F+XoyvIQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=QBE6yUHS;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=bJcu4OIw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:Message-Id:Date:
	MIME-Version:Cc:To:Subject:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CmJlEI4udpw/XvfVKOhtdRcAZ9ykaKYx/+OPDVUGmFU=; b=F+XoyvIQDuEmFR3LMRdKYzO4Mu
	ERZ0k7wjpZ6rPAw300sQ04gUfHB/Sz3oOjdlwBes358rGRpVCqFdn1teem4j8LDgr6EnYZRkguToZ
	gCm1gTa59rGOFmxErN2cMCN1XtinuWvEGxdNXpPgLOvYUGVjI1iYgTY65v+I2AnEn0MeMTudkbRw2
	A+ue8q5WHh9eLdMfgmhDWl8pxqRtTeCzRJ7coXCRo8mKrkCcVRslT4dBtGhSVvOE8LG6mceV5dE4C
	NPgYHpoGZnQnL2fbSGDoAWIAzSGDP3uZQ8ewZ5n/LnEXfGQON4ftmV3fYtdwOlQp4XeZ16VARrXBl
	d4eISTNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZH01-0000000GEbQ-41Eq;
	Fri, 04 Dec 2026 00:18:05 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGzm-0000000GEMo-2OJd
	for linux-riscv@bombadil.infradead.org;
	Fri, 04 Dec 2026 00:17:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=References:In-Reply-To:Message-Id:Date
	:Content-Transfer-Encoding:Content-Type:MIME-Version:Cc:To:Subject:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=9UFWeAKRx4/gnJQmPei9RWS7t6vaDuHcaYJmIs+UTEE=; b=QBE6yUHS+xb7+0ZhfNCF4rWgG8
	3L1CwwaPIA6phAjZlUtr5iuXdR1DhLPMJYC6JBqqRNR/JdBnzR/tEYlCPzCNrIFVpKys8j9hEu88E
	oEI/rSZjJGWVHQg27ahBehEbxzr21TsUlTaduKfy+5PRNL0t2x1NWEdLcremLanasYio1Mq1V95+D
	Gma+YDg1xiGia36ETm2dF8aSFzgkehIYwFdbsQo4/MEjgejehIAyVgSM1AHXYKqz42X49muybEtA4
	V58OA6LwxoiTGh8awe03EevWUSoADO768g1k/LisW5d8dkhh2b8AEvTq0i0zkdKRHEb0tx8evRwKL
	WRXQDfXw==;
Received: from out-46.mta1.migadu.com ([2001:41d0:203:375::2e] helo=mta1.migadu.com)
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGzj-0000000Dmhv-2BZQ
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 00:17:49 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=LfSV0qQNija+3fqtwhEPvv8ZI6hksmeMy+jN+qOHhPc=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343465; v=1; x=1796948265;
 b=bJcu4OIwSqD1DvXwu3/+dVpvvaSEF8/609/3IvYKGd9GMW5nvWAgNl7rEXY9a50P1Z1k5HW8
 5FLPBWYt50wzocyKQ2hsU00pvSSQA+Tm/VU3VLovNN8INNlLyldeOyxUTl+sBBt6lQCp0I1cHdD
 1i9rWFMoggveglamn63fc6C6Z37vFu1K65htynZCkquow2sA2fv6+dxjWJNcp/XKHVJ3/B/3Hnx
 sRFDCGLmIx0m6aan+MdUaChUfBQbgiLbW2sXr8lvhsuw1zTah+aqrVS04acrmUwc8wkiQzr1U7t
 MbCXuWmGGwPcYvG1owJ1b21MUZhJO3R1jjRLqPofuAX+g==
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 63d03206d27dac6b;
	Fri, 04 Dec 2026 00:17:45 +0000
X-Mizu-Trace-ID: 63d03206d27dac6b
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 08/11] clk: starfive: jh7100: Assign .num_reg before
 accessing .reg
To: Junhui Liu <junhui.liu@pigmoral.tech>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
 Michal Simek <michal.simek@amd.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Paul Walmsley <pjw@kernel.org>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Emil Renner Berthing <kernel@esmil.dk>, 
 Hal Feng <hal.feng@starfivetech.com>, Nathan Chancellor <nathan@kernel.org>, 
 Kees Cook <kees@kernel.org>
Cc: Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-riscv@lists.infradead.org, llvm@lists.linux.dev, 
 linux-hardening@vger.kernel.org, Harry Austen <hpausten@protonmail.com>, 
 Changhuang Liang <changhuang.liang@starfivetech.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 03 Dec 2026 16:15:46 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-8-2b0e4e8d9ea6@cressey.dev>
In-Reply-To: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_001747_763337_0EC6EC95 
X-CRM114-Status: UNSURE (   7.49  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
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

reg[] is annotated with __counted_by(num_reg), but
clk_starfive_jh7100_probe() does not set num_reg. The count stays zero
with Clang 20 and 21, where devm_kzalloc_flex() does not set it, and on
v6.14 to v7.3, which use devm_kzalloc(). With __counted_by enabled,
CONFIG_UBSAN_BOUNDS reports the accesses and CONFIG_UBSAN_TRAP makes the
probe trap.

Set num_reg as the other jh71x0 drivers do.

Found by an LLM-assisted check of __counted_by users.

Fixes: 838c0a41d7ed ("clk: starfive: Make _clk_get become a common helper function")
Cc: <stable@vger.kernel.org> # 6.14.x
Signed-off-by: Ben Cressey <ben@cressey.dev>
---
 drivers/clk/starfive/clk-starfive-jh7100.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/starfive/clk-starfive-jh7100.c b/drivers/clk/starfive/clk-starfive-jh7100.c
index 079da88ec66cf..c16343a41b21c 100644
--- a/drivers/clk/starfive/clk-starfive-jh7100.c
+++ b/drivers/clk/starfive/clk-starfive-jh7100.c
@@ -291,6 +291,7 @@ static int __init clk_starfive_jh7100_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	spin_lock_init(&priv->rmw_lock);
+	priv->num_reg = JH7100_CLK_PLL0_OUT;
 	priv->dev = &pdev->dev;
 	priv->base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(priv->base))

-- 
2.56.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
