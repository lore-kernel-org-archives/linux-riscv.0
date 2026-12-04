Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 392B1606A322
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 09:13:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Yqytos3T;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NrZERStR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Subject:To:From
	:Date:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=n18nqx1FkOs2LojEKDlm/VdkiHOux4LAFIX7jTt5w9s=; b=Yqytos3T7jOai/KxML7xTyY9A3
	+sl5S8aSi3Eenjfh2F5xw8kPgvW0lgoso8EOooVqCYdTExaatYszlQqHR+4CKyuc+xSWFaQ070jJi
	nr/iH/xn7yomB+5H7fuvo3B+U+y4kZQUDtZlRV/aJQy8O0zjCGTZb6UsXAXPe/SWyLuM7FiAcbvHI
	lBQ2uA+eCQt49c/pE7MqtRD5YIlt8xjxY1bD1cMNCE0zbEO+L1Acqs5vO0nFJ+xRP0A1bSkT3xNth
	OcS9x+5tqgaAPGFKX2TjovplfQOrpNL7joru5K1b89dv4BIKHB/wGlAkwOnWfQzLdVDfMSsp+Fi6b
	O7/yyUdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPMG-0000000HJV5-1ktb;
	Fri, 04 Dec 2026 09:13:36 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPMC-0000000HJTh-0qij
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 09:13:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 69EAA62760;
	Fri,  4 Dec 2026 09:13:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BF661F000CE;
	Fri,  4 Dec 2026 09:13:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796375611;
	bh=cUwCSkzYu8sreBf2d8+zzHScio6WuqygfccWPTC9i7s=;
	h=Date:From:To:Subject;
	b=NrZERStRNpGZQ4CIFbW7zJ17r29XMZ3z8lcSNmPIO788KjHW9H9uab/Z1H2jbMc2o
	 HJN2Y3LOTx15XYMAFY6dnpEawye980rUee11EOXLJJQo9EEfosRpBSvfCLKGy6QZix
	 prGXwzBoFuI5yEpQp07JeeM86n8UEIKbbyAchiiclB5Cf1k3WR3xLE9ER9+a8mvz2P
	 MyYZoWqPB+8hQnPOkgULRFN+i0rAi8O/OcIVvkZSrhw8Fj2nCnCyA81iHXia0QsPSn
	 eWMrbIqcNVGeSZXmKigF9J6EMpiVVrLFKaTQNL7MTpQ6yJnstQOwNhGy+cjGU6qq9A
	 2+coY22rERsgw==
Date: Fri, 4 Dec 2026 01:13:29 -0800
From: Drew Fustini <fustini@kernel.org>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Icenowy Zheng <zhengxingda@iscas.ac.cn>, linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org
Subject: [GIT PULL] clk: thead: Updates for v7.5
Message-ID: <axKEOQGIKtiFiYW1@thelio>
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/fustini/linux.git tags/thead-clk-for-v7.5

for you to fetch changes up to 4f38d7bdaef4b1e2e0a6c69beab111fd2488b22e:

  clk: thead: th1520-ap: add support for MISC subsys clocks (2026-11-27 13:30:04 -0800)

----------------------------------------------------------------
T-HEAD clock changes for v7.5

Add the MISC subsystem clock controller of the TH1520 SoC:
- Add the thead,th1520-clk-misc compatible and its clock IDs to the
  binding
- Add the USB clocks and the MMC/SD bus clocks to the th1520-ap driver

The binding change is shared with the T-HEAD device tree branch.

----------------------------------------------------------------
Icenowy Zheng (2):
      dt-bindings: clock: thead: add TH1520 MISC subsys clock controller
      clk: thead: th1520-ap: add support for MISC subsys clocks

 .../bindings/clock/thead,th1520-clk-ap.yaml        |  5 +-
 drivers/clk/thead/clk-th1520-ap.c                  | 64 ++++++++++++++++++++++
 include/dt-bindings/clock/thead,th1520-clk-ap.h    | 10 ++++
 3 files changed, 77 insertions(+), 2 deletions(-)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
