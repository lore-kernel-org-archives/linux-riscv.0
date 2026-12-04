Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14503606A32C
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 09:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wUt9zPbW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZaJHab83
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Subject:To:From
	:Date:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CgpWoMoKTONLqXlI9DCq8gcBp0lHqXy5kLdBpuMAw4E=; b=wUt9zPbWMGRe5DfUajoQFAkBaQ
	g5uy2ggGn+sNk3Z4XefDEkPeefg34R/+qhcjGqFMLndeU07d6X+q5ekOEICSXL4B6nQyXV01RrzBT
	5iEex4fke3dDi8OgG8/aFCNqYHrmi6rpNbbJD8yOUzbVmXn+Gt57trtb+QFAC5tfhOwXoNWkcVV57
	TvkObV8YRKtjcDtbfV3itVmfJrlY+co4graJIYV+I95mvsBsQAKipmfsLLwGuS7aes0Ticqpoi0YR
	t5146vG3KmkcCYiRLZXxPgfurm5UhBTKyDMlsrj17DBawqj2+VoKN183m4BP9Y780alFrulh8KpfB
	qiAHs2Ug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPLf-0000000HJHP-0gNN;
	Fri, 04 Dec 2026 09:13:00 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPLd-0000000HJGq-1GjD
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 09:12:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9EAC740C4B;
	Fri,  4 Dec 2026 09:12:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CDA21F00897;
	Fri,  4 Dec 2026 09:12:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796375576;
	bh=IFv8p/Lh1sJGAmEd42FA4KP8hdl2aM3lSZlMqDO9ozo=;
	h=Date:From:To:Subject;
	b=ZaJHab835BtXPprBcJ49Ferk6Xjx0/MolGT6kFlSfkhqwT0tCQG34PosMt6ufEhGu
	 Viap2oatg3+Yw7Ke3rx4zPC05IzGK6p/QMFDUchGrxLOxA3aA/H6FJRmhKVnLFs57F
	 quHxM8imsWPaH0f4OHrzd1W+gUg2VH/YkxGqSojBhnBYa71u2f376OEs2spST9yyRh
	 i1pqMIdo6PG4RmuqKG9IDlxSTZrMnF8PKULC7ugrbZ0kMabBOc3YFivgNZHUxZHMht
	 U4GAUPvL6lyQGreKdZ096bodErytCkDzyUaVH5J5tni4zkGXpU/2YgIXlsAD5O/xND
	 /D2MVkDnrHiFA==
Date: Fri, 4 Dec 2026 01:12:54 -0800
From: Drew Fustini <fustini@kernel.org>
To: soc@kernel.org, Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Icenowy Zheng <zhengxingda@iscas.ac.cn>,
	Kanak Shilledar <kanak.shilledar@axis.com>,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org
Subject: [GIT PULL] RISC-V T-HEAD devicetree changes for v7.5
Message-ID: <axKEFpB4qD-ReMkS@thelio>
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

  https://git.kernel.org/pub/scm/linux/kernel/git/fustini/linux.git tags/thead-dt-for-v7.5

for you to fetch changes up to 7d750d5e30d6d260a74e00b0d681c9658e2c8655:

  MAINTAINERS: matches th1520 in filenames for RISC-V THEAD SoC (2026-11-28 04:02:18 -0800)

----------------------------------------------------------------
T-HEAD device tree changes for v7.5

Updates for the TH1520 SoC and its boards:
- Add the MISC subsystem clock controller node
- Clean up th1520.dtsi and the BeagleV Ahead and Lichee Pi 4A device
  trees with dt-check-style

The binding for the MISC clock controller is shared with the clk tree.

Also update MAINTAINERS: match th1520 in filenames with an N: entry

----------------------------------------------------------------
Drew Fustini (1):
      Merge branch 'thead-dt-bindings-for-v7.5' into thead-dt-for-next

Icenowy Zheng (3):
      dt-bindings: clock: thead: add TH1520 MISC subsys clock controller
      riscv: dts: thead: add device tree node for MISC clock controller
      MAINTAINERS: matches th1520 in filenames for RISC-V THEAD SoC

Kanak Shilledar (4):
      riscv: dts: thead: beaglev-ahead: Cleanup with dt-check-style
      riscv: dts: thead: th1520: Cleanup with dt-check-style
      riscv: dts: thead: th1520-lichee-module-4a: Cleanup with dt-check-style
      riscv: dts: thead: th1520-lichee-pi-4a: Cleanup with dt-check-style

 .../bindings/clock/thead,th1520-clk-ap.yaml        |   5 +-
 MAINTAINERS                                        |  21 +---
 arch/riscv/boot/dts/thead/th1520-beaglev-ahead.dts | 119 ++++++++++---------
 .../boot/dts/thead/th1520-lichee-module-4a.dtsi    |  56 ++++-----
 arch/riscv/boot/dts/thead/th1520-lichee-pi-4a.dts  |  90 ++++++++-------
 arch/riscv/boot/dts/thead/th1520.dtsi              | 127 +++++++++++++--------
 include/dt-bindings/clock/thead,th1520-clk-ap.h    |  10 ++
 7 files changed, 236 insertions(+), 192 deletions(-)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
