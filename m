Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0094E606A32A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 08:21:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bcSsNjL9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=anjHH6wl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:MIME-Version:Message-Id:Date:Subject
	:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yx8EpBOlyVZkjco7VkhWrf2p1DPBrXOwLlXANmlSomg=; b=bcSsNjL9XIBijj2CtoyVZkmGCc
	HvE6XNjmeQBaL+6o5g7/u5Do+WhAbkRzUyfLLB3dCpAyWj5CAle7wOT0jGKL9cfldLY/OD1x5c2Ih
	a7S/i01dw4wVRsE+XJc0IpiJY27hQHD5cLK8CFoPF4xv2yh5evzemgC84eIYJtSAfeSMQ9/lWbUpB
	jLU3Wcyb6JrCP0rlihG/pD6QeEA24YoyxZX0L1SivKmALkFAzjip5DFqZNarbxu+gvcMWq25WBxnM
	6LwDGX/U/2hGLWz87dhfVidRUmmVF+Vf9m7XnZ+N0z8BJbiaNUf70VkJml4xMdsuc9OJ+KIbil71C
	XDFIQaLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJ7N-00000006ypq-2zua;
	Tue, 01 Dec 2026 08:21:41 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJ7L-00000006ypj-3yca
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 08:21:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 09381622A1;
	Tue,  1 Dec 2026 08:21:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B18F61F000C1;
	Tue,  1 Dec 2026 08:21:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796113298;
	bh=DZwsd6B9XhM63dZ1U4S4pGPHEq9sX6rQvYSitZeekh4=;
	h=From:Subject:Date:To:Cc;
	b=anjHH6wlgt2UFYNklLwBUvBNW9p4ij4+Et0kXdn5OD1+rvBsc2PlLwrCCCuAln9Cy
	 V8/oi0d3HwWDSLPbwT002jkZdTnc8/P8Hq/zToII60qEYz+b4XWkeB9oQ8PHGFYKjH
	 XPZbDUbu+tSPG5AvYGQVInUDF6gQThOizcTzxm7auCdMaPNFBGGmprY8yMN43plswc
	 ioV0YMGe7T1AIaROLfW3LMW6cR2SRCL76CfYNYKYoqc8YMXwsAGBEShMeoZ2ouJ4rM
	 CgAkUqIB72veMM5V9jl0CnlxQQtMjSCDE4hse2J7hEauwmJdMbOi3l3iZosc2VIBU3
	 tDv9NAxOiK9Eg==
From: Yixun Lan <dlan@kernel.org>
Subject: [PATCH v2 0/8] mmc: spacemit: Improve clock and tuning logic
Date: Tue, 01 Dec 2026 08:20:52 +0000
Message-Id: <20261201-07-k3-sdhci-fix-v2-0-539d59063418@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WOQQ6CMBBFr0Jm7Zi2Co2uvIdhYdsBRgxgC0RDu
 LsFdOXyTf5/fyYI5JkCnJMJPI0cuG0iqF0Ctro1JSG7yKCEysRJSBQa6wMGV1nGgl9oKdXaSWe
 0ySC2Ok/xvBqv+cZhMHey/aJZEhWHvvXvdXKUS+5nV3/2MQ6ikalNnSiyY+EuNfmGHvvWl5DPm
 9/Tc4iP99/Ref4A2ClQJdYAAAA=
X-Change-ID: 20260901-07-k3-sdhci-fix-ce577d1db7b6
To: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1479; i=dlan@kernel.org;
 h=from:subject:message-id; bh=Unk27VRleTjR0h5Bj+zon0FJ4CtscI5hJroqrdGIWsk=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrDoNx5rzlD1pIkbmLL2qspIzZ5ddHh9lP2r9UL
 UDP44j5kA+JAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaw6DcRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+2sBQ/7BKzO+PRR/OsBlj5vTAFnujyxDWq1Upv2LnOXK81oYUY1n3+zKNOHq
 nPN98C1H/OMeY2wOr4+1c0wq4wb6g+TCLTZOnClJdAGOxhDxJvGaO+MQs/YSdYakXXxzPQpYUsC
 1F1xPgFzCYBYWO9w0xSf7EI014xYI0yo2Z5QHclg0qPuSa287smg2eUuAbP68jmxSxMyxS3P8wx
 0kiXwqKnkuZOroEpljILmz4BjPyJEA/6ryXvroPu+ekAui7pDi64VsDcWiwjQRguZI6Esz6ePai
 i9p+Mq2HOObtp0xUtTpiMthCfPBLZ8TfLoladeNwi0QKJwNpoTM4VrIGMvR3HqX+lTRu252RO6X
 0bnI8OG9DvbzdvB+cxv3JsQ2D12UDO6s73VkY90n5ZoEiSgt3NF1ZlG1hCQDEUk61Ej7RuJnuaV
 ydhvZRZVlmazSJC7fjcXsyxsOiZsNf0LYaMW9Fmj5rvIswCOrUkqZN1loTc/XL451UNF4Vc58pD
 g9eKcjh+3EjXvUK1zsGfE91iYkXr+vyEHTNY/F7pAkGLSB89Y1egVb4qeJn471ZB4yvdffV7IdV
 w/phZYGwrp7Bl5vId3Fcqy1JbsW8GQpSApyfbudeBlQ9Z3ELl6KTb6xyP1aTtI9bCx0asf1WanB
 ViR1cxv3lcdNLMSQDR9rQtBnH7UPm0=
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

I've rebased this series on top of "Introduce tx delay DT property" [1],
otherwise there is code conflicts when apply both.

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
base-commit: cafaabe9e6fd91d15c6265bf5858272aab8431b3
change-id: 20260901-07-k3-sdhci-fix-ce577d1db7b6

Best regards,
--  
Yixun Lan <dlan@kernel.org>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
