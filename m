Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEE04606A31F
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 07:04:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X8K0k8uI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=x14.nl header.i=@x14.nl header.a=rsa-sha256 header.s=zerosum header.b=N19PBuB9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9mNZWFA0EtdaPpaMO9FkNR+tdtXa+va46xL/k9qKVXY=; b=X8K0k8uIj6V4hEGMBMad5rnodf
	8UzGzRbI5Xt4loaYzQWQCkkouLFchwqUUoF7hDYWiXS3JtoOI/XGAc2ZVek56zg3fkQmeiZCjuQAC
	az0DDNR0WWuLTe3lZkpPOA5sUyKtQutfpgjXaQO9pwQbmGptVy/PUbALbsxK1kuwjLjum+MmKYdbh
	VVD0WD7Cl3PuFJDUFinC90hsgtn8keo4nWXzVFJWodFH2Aop7sIM+ezEiOfvRmDnTj0y2PV7yWlhZ
	3zr3xBO3qogbHbcJcL1OnG148qzJF3IOkqCN+urmHHm1ctJd3+76uXQnRYdB1itDFcTkdekzHF90l
	jTzo9PIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4mT-00000001jIx-0ox6;
	Mon, 28 Dec 2026 07:04:29 +0000
Received: from zerosum.x14.nl ([5.75.143.220])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4mP-00000001jHV-2mHq;
	Mon, 28 Dec 2026 07:04:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=x14.nl; s=zerosum;
	t=1798441454; bh=T22iWfoLVaAfXM5iUUYrQ+l7TTzMyVMwb260z54xZ5w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=N19PBuB9ViOQhmDhqjsvhR/uXCkfsOzV/cEZiambj3Wyne8i7FFFMbdtq1GKW0ls3
	 U3c0sQs7bovzo2iNe4w5TN+BIUGJVuV1dWAUtVhIUoe8YMB6H0CrLt/RyCZPz10JM1
	 DsymlsWv7oKAm/Rxmr30DTaXCQ80bxktLLDAQeCYRbJLygR9ajGO9PZUFMDP5RdhqX
	 W0+c7HiOU8wZzBLezZnesUTd1A4ZhP5JK7HwyuCBYoeD+uXdlvSas4NfS1ESYGrMoB
	 CQqcl/Gt1ldTZKbc96b2aqK75ZEER+4xO11zX+FtlZS2ufROYr1Z2xjhKtD08sNc3T
	 kaFvLi2EyL2hQ==
Received: by zerosum.x14.nl (Postfix, from userid 0)
	id C3435DD9BF; Mon, 28 Dec 2026 07:04:14 +0000 (UTC)
From: "Michiel W. Beijen" <mb@x14.nl>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: "Michiel W. Beijen" <mb@x14.nl>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Emil Renner Berthing <kernel@esmil.dk>,
	Hal Feng <hal.feng@starfivetech.com>,
	Owen O'Hehir <oo.hehir@gmail.com>,
	linux-phy@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] phy: starfive: jh7110-inno-hdmi: Fractional pixel clock fixes
Date: Mon, 28 Dec 2026 08:04:03 +0100
Message-ID: <20261228070406.3306097-1-mb@x14.nl>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261124-jh7110-inno-hdmi-phy-v8-0-5e3008122cba@samsung.com>
References: <20261124-jh7110-inno-hdmi-phy-v8-0-5e3008122cba@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_230426_185922_DA3C20F6 
X-CRM114-Status: UNSURE (   9.76  )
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michal,

I own a VisionFive 2 Lite board, tested your PHY v8 patch set and ran
into two things, here are patches:

The first is a bug in the series. A pixel clock that runs the pre-PLL in
fractional mode makes my monitor drop the link every five seconds or so.
That includes 1920x1080@59.94 which you included. Integer rates such as
148.5 and 241.5 MHz are fine. The StarFive vendor driver always sets bit
7 of register 0x1a2, setting this fixes it for me. Unfortunately I don't
know what that bit really does, since bit 6 already keeps spread
spectrum disabled. Do you or Hal have documentation for it?

The second lets the PHY compute the pre-PLL settings for rates that
aren't in the table, from 87.5 to 297 MHz. That brings back
3440x1440@50 at 266.58 MHz, the resolution I need for my display, which
the monolithic driver could do.

Feel free to squash either of them into your next version, whatever is
easiest for you.

I wrote these with Claude Code support. It compared your PHY
code with the vendor driver, proposed both changes and wrote the
commit messages, and I tested every step on the board: first the
fallback, which failed to lock with the dividers of the fractional
table entries (24x VCO), then the 8x/16x dividers, then the flicker
fix after narrowing it down to fractional mode with the modes above.

Thanks!
Michiel

Michiel W. Beijen (2):
  phy: starfive: jh7110-inno-hdmi: Fix fractional pixel clocks
  phy: starfive: jh7110-inno-hdmi: Compute rates missing from the table

 drivers/phy/starfive/phy-jh7110-inno-hdmi.c | 105 +++++++++++++++++---
 1 file changed, 91 insertions(+), 14 deletions(-)

-- 
2.47.3


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
