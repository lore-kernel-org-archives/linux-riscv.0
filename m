Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0CE2606A32C
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 10:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=clJQjexm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4XCicNL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:Message-Id:
	MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EY4yd8EucVtRqt3h4+HsNoVdiyr9ZqZPVaaU0f4Zyms=; b=clJQjexmzRdccEKW6mKMgOid8G
	5Qk+NSd4E++vAAcFT9pTto52TBQqyFf8MxxhiOrOwOdH3/ZPc47dZv+0Y5FYA0R1xGP3hfHnOv4Vs
	QDyCqEBzsYhdfCj0yWzqDCyUKBkp+QhDOxDgUktfBeYLR/YGkF0N9uQUSJNMohCVvrBeOUw9vDFVV
	mi+AbEuCNsCFA6o2StxooZ6EDCW/DEK5y/SymkMlQUWuCXMHupcg5XwdGGaFkzMzvsiQFb9fJH8+K
	U10yu9TJ+UYZSCxy8TyDtc38ur1A7WfcR/QIRrWTJaPg2y4vNK1VZxfwwJ0zJDipuE+JDVl81Jix5
	qBtowkTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLWb-00000007TEM-3ZCM;
	Tue, 01 Dec 2026 10:55:53 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLWa-00000007TCv-0wRa
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 10:55:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 019824013F;
	Tue,  1 Dec 2026 10:55:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFBE01F00893;
	Tue,  1 Dec 2026 10:55:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122551;
	bh=CgPusSp6bcuOiib2JGEnxpXJAb/dvMBPPNmtjzcdoI0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=W4XCicNLLZMbZT3GMx+GGqcguQQnOewdvZP0gsr3X0AWGyFJ0cqJahgpby4a2TOSB
	 /DGKMK1WFm4XUSlzOtA38x03LkEwJ7Hyh02+oO3nM6P5b5eIHWyWf8rTwhyZxdIZze
	 91asAL6zR4H9ccUeRcbn01oNLu+cPkMz/CNdJ5A/mOaiSONdVbtBCc/GXIwneBbk2t
	 g1OuAxxESCQYAwCCo4l/DGORDAQttQhp73KzNjN0GMq+niiP4T682VEMPt/nR8h3wM
	 50dOTPoBp9Bn+xf5PcDb1e4HX3qVxyU7Tpie8q/2P1TvG7pMaHb0nOrzD3hV+Qm4eY
	 pji8Hl8nG9K3A==
From: Yixun Lan <dlan@kernel.org>
Date: Tue, 01 Dec 2026 10:54:45 +0000
Subject: [PATCH RESEND v2 6/8] mmc: sdhci-of-k1: Use finest delay
 granularity for RX tuning
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-07-k3-sdhci-fix-v2-6-6645f4fe6eb1@kernel.org>
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
To: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=956; i=dlan@kernel.org;
 h=from:subject:message-id; bh=9SIRsP3GiG07Lhl+yM3Wnl5vHNOolK0h74aY2XDXOgQ=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrDqeQSIlr+JFSL2DU4AZIInIrd33SCY7a42623
 xtYJx1Bcz+JAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaw6nkBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+1KcQ/+ICHPKNbgYr8FIHLn6xL7E1fJ1KNfxfmLQTp8YoIIb18ipuKKwqvF+
 XafcFmSP98ZFIcPf3JGwMoTLjc0MfvvwEHuCT9KiYK2rlFIQH1EXItN9ZD3pyh90rWP0YOu2ccD
 z8BiRWGWSSaDD3fu9CjnwfK/8196QiGMu8tRkPojyeAbPKxZq2AUm/XUIiVIRTbcWlx4/U7aNiP
 XicfZyV4nSV2wgy0n2xTguJiQ0YTRhzMVCMSxW2OfaobnYJYZZDrHW5jZK7g06FVw20loVRCWbN
 L4KlYeirQSQNtUGXIyF53WhBb1tdoNgtq+D1qdEg+fheeashW18UoYR/sxukF8IkOcxjI2ZoSb3
 Xv3QeUR/Fy6gDp2FJDSxKwwfjgsQUPmkrhiwlkOBJIEjjHis0Z2EL8GWoA0KSOGyltJzW8QlDb4
 nyT+9amrzxJjYRfE36WwtaZqAePSkEUbQxISNv6Yz4Xqykxj1khJzjXevbbG79OvmUSs6fCQxmr
 rbp4HUxv5r/jFCDmO0RXiI866ZnRNV8nKn590xaWTak2XufSCyQZEoo64AhKgo9sUArcqgw4a2m
 Sf8+eZV7fqdbbx/IH1VVmJJmrHnxK22/fHMp5MwSiR/E8e7jVOaPUYXc277EKVcRaYlTpqdNq3i
 A58+Bc5gr9sj3h13PyJ/QwNzZH3KI8=
X-Developer-Key: i=dlan@kernel.org; a=openpgp;
 fpr=50B03A1A5CBCD33576EF8CD7920C0DBCAABEFD55
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: Trevor Gamblin <tgamblin@baylibre.com>, Hung-Chun Tseng <alan.tseng.cs@gmail.com>, linux-mmc@vger.kernel.org, Adrian Hunter <adrian.hunter@intel.com>, linux-kernel@vger.kernel.org, Vincent Legoll <legoll@online.fr>, Long Wan <long.wan@linux.spacemit.com>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, Yixun Lan <dlan@kernel.org>, linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, Iker Pedrosa <ikerpedrosam@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Long Wan <long.wan@linux.spacemit.com>

Initialize the RX delay line to 0 (finest step size) instead of 9.
This improves tuning precision by allowing smaller delay increments
when searching for the optimal sampling point.

Fixes: e9cb83c10071 ("mmc: sdhci-of-k1: add comprehensive SDR tuning support")
Signed-off-by: Long Wan <long.wan@linux.spacemit.com>
Signed-off-by: Yixun Lan <dlan@kernel.org>
---
 drivers/mmc/host/sdhci-of-k1.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mmc/host/sdhci-of-k1.c b/drivers/mmc/host/sdhci-of-k1.c
index 01bc0f4bd6de..ba01434284eb 100644
--- a/drivers/mmc/host/sdhci-of-k1.c
+++ b/drivers/mmc/host/sdhci-of-k1.c
@@ -84,7 +84,7 @@
 #define  SDHC_RX_DLINE_GAIN             BIT(8)
 #define  SDHC_TX_DLINE_REG_MASK         GENMASK(23, 16)
 
-#define SPACEMIT_RX_DLINE_REG		9
+#define SPACEMIT_RX_DLINE_REG		0
 #define SPACEMIT_RX_TUNE_DELAY_MIN	0x0
 #define SPACEMIT_RX_TUNE_DELAY_MAX	0xFF
 

-- 
2.56.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
