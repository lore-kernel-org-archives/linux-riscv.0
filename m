Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C5BF606A32C
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 10:55:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P/7+AB6y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IxVxX0hP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:MIME-Version:Message-Id:Date:Subject
	:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=uJTpmgSz96tdxIb/mGLuAybrtXAKPQ1pckLXt6I39jQ=; b=P/7+AB6ykOwAOkp3uyqk2sHcJL
	lXdZeizC0lTRPTLmLkgxK4t0sA59cgZJSy2rn5udjMCHrZyeePHOCbzrk17nWdVeWv72JQWQuOrKy
	eFdws0dNMxLEaWH2Y9zZ++kCN9YZ4i9gJtSttMmt70dLtfT+N0MfVooJ5xCRX/F3xWdk9wX/ZI/DA
	ff+76WazaaNVbjjwVYLHPHxBRGQWpo0jp/x0ySwkVEQSEusWtDT1L5sjD2fifELFMXdbRdtetZji5
	nvxer7yMnm5OFJikivEkLH0/h7FOd2+o2jtR3sFQVP+ewUyhYOLCFMjxIgVb2kxIZ/4uzNyqlydy7
	23X3RINA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLWH-00000007T1G-26g0;
	Tue, 01 Dec 2026 10:55:33 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLWB-00000007T0t-3ZOt
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 10:55:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 23ACA6126D;
	Tue,  1 Dec 2026 10:55:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B9271F00893;
	Tue,  1 Dec 2026 10:55:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122526;
	bh=LF/YpVFaPCLqhiWxY3FJ0YdOK88p0WMidBzOX2SH4Zs=;
	h=From:Subject:Date:To:Cc;
	b=IxVxX0hPrgPh2zpqcLFvxshwUcKZgJjaNnZ03uiA4aMNcDkMQ7BS3mbjK4ISgBlL6
	 LWf6eZxv4lMHIYoI2d5VhsM6tnNhtjXuWVtdQAaLrQg1ZiloiEaMj1pCiggsqzd9El
	 zYORjp8nmjsZMLHr7oU5b7KevKuUoUSN0Vsykl49adAbCQfOslOnZ0jrEXjhI+Hbes
	 rHRvDXyIolNIvcxAhMvABEnOR9b1SUcIyWeoS6OpTkbGAkf9Mqw4Mf6TtM9Z35QlHJ
	 CMRTxpaDNl9PzurcNpFVjpHuWjkVzucIY/dVr1oP2T1v+ZJf8vvwzdt7DMddbwkhb+
	 LqKaoSYMn1c7w==
From: Yixun Lan <dlan@kernel.org>
Subject: [PATCH RESEND v2 0/8] mmc: spacemit: Improve clock and tuning
 logic
Date: Tue, 01 Dec 2026 10:54:39 +0000
Message-Id: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22QMQ+CMBSE/wrpbE1bKIiTg6wOOhoG2z6kYkBba
 DSE/24BY2J0vMu97y6vRxaMBovWQY8MOG11U3vBFgGS5ak+A9bKa8QIi0lKKCYJrkJsVSk1LvQ
 DS+BJoqgSiYiRv7oZ8PZEPKJ9dsh2W5TPvu3EBWQ74sZkqW3bmOdU7eiUf7ewnxbni7GgXHJFi
 jgq1KYCU8N12ZjzhHfsA6Dsz0znmZiHqeIpicOIrr4AwzzQwL3zH2jn9fkwvADN10KuHwEAAA=
 =
X-Change-ID: 20260901-07-k3-sdhci-fix-ce577d1db7b6
To: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1549; i=dlan@kernel.org;
 h=from:subject:message-id; bh=btsMh3oSeW8GpmEk7q+l/56lXfnZPnFviW+LOrxyEUc=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrDqd9gtyh28/xbIwoQMIy1aokSt0mQHUIpRS02
 AXjwPZZRBaJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaw6nfRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+0seg//YmCQVGgIv8CSmTIm2Jc7j+Uh9FT/bkYwIp0alag1D9btnmLjW/Yts
 8BN9QpMrrUS2oweN4bUZD89P04t1Rg6ckzgyrokIOGiRhcvGTIklJEHv7nKr7D/fpxyxfGH1JqI
 gg9Q71uQNykBbgSdD8oSVFtrYAZ0cdwAXYNyMDSv62HIAIE1DO0NmqAMPTbUZwQvl/yPU23H6Jp
 GPTlqWNy7s+bXqF05CSY3tRHMTaZV5Eq9eRC5QFeJtcC/9Qz8IsY1lku861xfPWDzNT1ty/EHen
 1Xi9fuAY/A1op1QuS0cgj1Q2BKsQ/hMynPlplgT/IeEa5FB8QnpWCaKQ36iYlXJPr26ZohukRO0
 M0zAc1f55l2cddQ4tw5NYLtU/UDUbzinH5GJxFgUAYBHzi8KesGsRPVaV6FTkVNIkBW5zSQCKrD
 a1lp1uwbsLDOv/7h2goDopKoQZqISSwkOAKRJo/HZ1dQ/hZUVXtUv6VAL5BNVBzRxIjxs86skVQ
 /0E57053FWc4uDEtceHJ3zqNCCas2Pxtvv7qte91KdjKX/e8pCTjslCGRgVYUP6anx/lcU/yaLb
 4mJy9718Smaguuse8+X2Op/rZeJyKPQ6jY7Z5IuHMv5pgODXEmsE9f3gAh0iq8Jhrr6BAjeoxib
 QnJemQDlzRVGAo7myba8LpvL2aE3Rc=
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

This series includes some bug fixes and improvement to
SpacemiT SDHCI driver, which relate to pinctrl, PHY,
clock, tuning logic. Most of them are quite independent,
but put them together here for people to easy review.

Reason for the RESEND:
 Rebasing on top of "Introduce tx delay DT property" [1],
it would make sashiko bot fail to apply [8/8], so decouple 
the dependency and resend base on tag v7.4-rc1.
 

Link: https://patch.msgid.link/20261125-07-k3-sdhci-dts-v2-0-a069659ba025@kernel.org [1]
Signed-off-by: Yixun Lan <dlan@kernel.org>
---
Changes in v2:
- Fix clock defer probe error
- Fix pinctrl state check
- Add macro for tx_tuning window limit
- Link to v1: https://patch.msgid.link/20260902-07-k3-sdhci-fix-v1-0-b15c5d0f64fd@kernel.org

---
Long Wan (6):
      mmc: sdhci-of-k1: No pinctrl state switching
      mmc: sdhci-of-k1: Improve power control
      mmc: sdhci-of-k1: Configure PHY mode
      mmc: sdhci-of-k1: Use finest delay granularity for RX tuning
      mmc: sdhci-of-k1: Improve RX tuning window
      mmc: sdhci-of-k1: Implement SD clock gating for voltage switch

Yixun Lan (2):
      mmc: sdhci-of-k1: Handle clock probe deferral
      mmc: sdhci-of-k1: Drop duplicated voltage settings

 drivers/mmc/host/sdhci-of-k1.c | 84 +++++++++++++++++++++++++++++++++---------
 1 file changed, 66 insertions(+), 18 deletions(-)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20260901-07-k3-sdhci-fix-ce577d1db7b6

Best regards,
--  
Yixun Lan <dlan@kernel.org>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
