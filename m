Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDD61606A31C
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 10:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pfvwW6Lx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuTPNDB6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=x463Wmnn1ZQuAQW1VqUlAA/dlVS470Upd2reRL6zKRY=; b=pfvwW6Lxlns93GF5HcU04aVZ/v
	9+Yp4I3F5CXNXsDBhY2MfgIO5AvqxThItG62waX6+u7xxhLRG4a7BvQnoTRBru8yEPBGaRYAMoVxA
	bm28wpc5wHmxI72SVn2rZ/TPRKZ1cNW8uF4m1yhY4ZtUkqIuHQamCBPT7qZTTvwWUR1WJOR5NtIAM
	RkrOe8ddSvQFRf52M2SXQyn+rIIxfRoa2Mqvwbs7cqj5CauaLjn2cQlhdabEs2qYOAKLGBNRt5QE1
	JvUCme/G6JVoX/xH8mV2nUC5UswTFYnBpbpI8VYK0tM+hs4FDyaDkT1pTgRf8TQ1knY+xoCFGbOri
	wnIJYxXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXz1C-00000004DBP-2Xf5;
	Mon, 30 Nov 2026 10:53:58 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXz1A-00000004DAF-3aOh
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 10:53:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E647B60F9A;
	Mon, 30 Nov 2026 10:53:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFD321F000C1;
	Mon, 30 Nov 2026 10:53:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036035;
	bh=2haL8hgI1JzENNCWW2/X4OBgBTE1inWcJ8qEPIOo8Is=;
	h=Date:From:To:Cc:Subject;
	b=OuTPNDB6bdDOvDzbAlPH7glH8S9cAfXfxX+w3MyJNlz8tDqBhsflXDAnKMJhKcwNj
	 rj4P6xaJ3xgg9TcCY461qQ5cACa07rPPUdcwGldcpBzStod73f8LyPZoGqRklpmCYa
	 iCLppzeJY1T6MjPiZl5salCyeTxdCMbNHWDvc0ix6okwQ58FUugvKmAPlH/mSLH75s
	 rJ4COV7uqBcqi987fTtM7qCFvEYCLL2ACoUs924alUi/I2FdQKk00LM5eQ54tyXOEL
	 9vxGlSk/ar1B3ac+Ku27E8yXGkUlEMGzqzBt+VDwb/NPF9S36ExnmjMyYCs8u61LK+
	 4XzZpBOxTQzuw==
Date: Mon, 30 Nov 2026 10:53:53 +0000
From: Yixun Lan <dlan@kernel.org>
To: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: linux-clk@vger.kernel.org, spacemit@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] clk: spacemit: Updates for v7.5
Message-ID: <20261130105353-GKA66602@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Brian,

   Please pull SpacemiT's clock changes for v7.5. It adds support
for registering pmdomain auxiliary driver via spacemit ccu framework.

Yixun Lan

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/spacemit/linux.git/ tags/spacemit-clk-for-7.5-1

for you to fetch changes up to a2aa2b526090cad0199bda2fcf713f25cb15dd18:

  clk: spacemit: register pm domain auxiliary driver (2026-11-18 22:22:01 +0000)

----------------------------------------------------------------
RISC-V SpacemiT clock changes for 7.5

- Support register aux power domain driver

----------------------------------------------------------------
Yixun Lan (2):
      clk: spacemit: rename to generic ccu aux register function
      clk: spacemit: register pm domain auxiliary driver

 drivers/clk/spacemit/ccu-k1.c     |  1 +
 drivers/clk/spacemit/ccu-k3.c     |  1 +
 drivers/clk/spacemit/ccu_common.c | 16 ++++++++++------
 drivers/clk/spacemit/ccu_common.h |  1 +
 4 files changed, 13 insertions(+), 6 deletions(-)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
