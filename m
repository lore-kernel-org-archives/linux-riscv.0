Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A716606A31D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 05:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UIbyqoOo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O3e8wfXd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jdkt2xiFODmjmoKa1/+ZOMJwJcSZ/8FpCojAb7krA4I=; b=UIbyqoOo5FHc+64WN/Ws0FLbI6
	khg/lxYUkavRA3+4+8gXUStY22Q/jznSgNuIX2vAygorj9yFdnf3OtvqjYAbhPlcDPwmFxuQ68iUF
	b2q3rnw+N754CcLBGBPq1CIdNwDoHKxEEUrGIi8M7fxPs8lZEGyLcM2qJ06n/RbxNTRFVyThDFZD2
	RgLqtJ/wi/oq/23y2jsApEDn8lWbcrxKvodnVe+geSAU9+uaOLVtxMHZKJAQGhE1UTI24Fcrphi4i
	IZcNZ/ZHK3OehDXdQbExVTxKGYUbtFkgBTx8FHPe+qQeIv1dMya0/Uz96CQaszDPCpGlpZWaxf5CA
	gX08UQZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb9vi-0000000AreG-1UuE;
	Wed, 09 Dec 2026 05:09:26 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb9vh-0000000Are0-0n0w
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 05:09:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A0357609D1;
	Wed,  9 Dec 2026 05:09:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D78861F0092B;
	Wed,  9 Dec 2026 05:09:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796792964;
	bh=Ph9L9V3/wACRmk2ZVlPR7/zQreimslsKvKFxgUFejQc=;
	h=From:To:Cc:Subject:Date;
	b=O3e8wfXdvxG/VgJ2yqmkw1qTf1zYhsh9mxSgSMVIOnDIKue4JmHd5cv1IchQLAsT8
	 rDyiZcBvpq/4pr4/EIETwWotPmgNgmo7xOTeSCdES/9Eo9sjgxoOGTtN4sDU/XebYo
	 kB35ats266MT/y8M4XbPHZYjoziG8doX8c47DYzGsO5VEpFY2bRFvMOs0O6whM7+mu
	 uU2zPu/gilHRWx3XwZC2FFcbdUWSnpxFvWaNIBRvRs4SuB9v5+kwzFjBibNNuy6aa2
	 uGwVsFdG577F1+vuhn14siaTRvi10QDSXN/LCWhhsWbMEc0dXGGaxBoRkTfBMwIiNq
	 C9ufcfz1FIG+Q==
From: Yixun Lan <dlan@kernel.org>
To: soc@kernel.org
Cc: Yixun Lan <dlan@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	spacemit@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] RISC-V SpacemiT Devicetrees for v7.5
Date: Wed,  9 Dec 2026 05:09:16 +0000
Message-ID: <20261209050003-KYC7716605@kernel.org>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-22.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SoC Maintainers,

   Please pull SpacemiT's DeviceTree changes for v7.5

Yixun Lan

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/spacemit/linux.git/ spacemit-dt-for-7.5-1

for you to fetch changes up to 88a521f887abdac4c7a1ec447f69b9da41647bf5:

  riscv: dts: spacemit: sort nodes on BPI-F3 (2026-12-07 02:58:14 +0000)

----------------------------------------------------------------
RISC-V SpacemiT DT changes for 7.5

For K3 SoC
- Limit default memory size
- Enable more devices for fml13v05
- Drop SD vmmc-supply
- Use MAC from EEPROM
- Add CoM260 TQ & BS01DCMA RV2768

For K1 SoC
- Add bootph-pre-ram tags
- Assign PCIe DMA window
- Correct EEPROM page size
- Correct regulator for BPI-F3

----------------------------------------------------------------
Chukun Pan (2):
      riscv: dts: spacemit: correct regulator for BPI-F3
      riscv: dts: spacemit: sort nodes on BPI-F3

E Shattow (2):
      riscv: dts: spacemit: k3: use com260 8gb memory configuration
      riscv: dts: spacemit: k3: use pico-itx 8gb memory configuration

Hung-Chun Tseng (2):
      riscv: dts: spacemit: k1: mark boot-critical SoC nodes bootph-pre-ram
      riscv: dts: spacemit: mark K1 board boot devices bootph-pre-ram

Sandie Cao (7):
      riscv: dts: spacemit: k3-deepcomputing-fml13v05: add P1 PMIC regulator tree
      riscv: dts: spacemit: k3-deepcomputing-fml13v05: add USB controller and USB phy support
      riscv: dts: spacemit: k3-deepcomputing-fml13v05: Enable SD card support
      riscv: dts: spacemit: k3-deepcomputing-fml13v05: add 115200n8 to stdout-path
      riscv: dts: spacemit: k3-deepcomputing-fml13v05: add rfkill node for WLAN
      riscv: dts: spacemit: k3-deepcomputing-fml13v05: add rfkill node for Bluetooth
      riscv: dts: spacemit: k3-deepcomputing-fml13v05: add WLAN power regulator

Troy Mitchell (7):
      riscv: dts: spacemit: k3-com260-ifx: Drop wrong SD card vmmc-supply
      riscv: dts: spacemit: k3-com260: Move SD card to the module
      riscv: dts: spacemit: k3-com260: Set Ethernet MAC from EEPROM
      dt-bindings: riscv: spacemit: Add K3 CoM260 TQ
      riscv: dts: spacemit: Add K3 CoM260 TQ support
      dt-bindings: riscv: spacemit: Add K3 BS01DCMA RV2768
      riscv: dts: spacemit: Add K3 BS01DCMA RV2768 support

Vlad Banea (1):
      riscv: dts: spacemit: k1: Assign PCIe port its own DMA window

Yixun Lan (4):
      riscv: dts: spacemit: k3: Rename PMIC node
      riscv: dts: spacemit: k3: Use Pin Macro
      riscv: dts: spacemit: k3: Add alias for MicroSD Card
      riscv: dts: spacemit: k3: Set CD pin bias

Zixian Zeng (4):
      riscv: dts: spacemit: k1-bananapi-f3: fix EEPROM page size
      riscv: dts: spacemit: k1-bananapi-cm6: fix core board EEPROM page size
      riscv: dts: spacemit: k1-orangepi-r2s: fix EEPROM page size
      riscv: dts: spacemit: k1-orangepi-rv2: fix EEPROM page size

 .../devicetree/bindings/riscv/spacemit.yaml        |   6 +
 arch/riscv/boot/dts/spacemit/Makefile              |   2 +
 arch/riscv/boot/dts/spacemit/k1-bananapi-cm6.dtsi  |   7 +-
 arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts    | 123 +++++-----
 arch/riscv/boot/dts/spacemit/k1-milkv-jupiter.dts  |   6 +
 arch/riscv/boot/dts/spacemit/k1-musepi-pro.dts     |   6 +
 arch/riscv/boot/dts/spacemit/k1-orangepi-r2s.dts   |   7 +-
 arch/riscv/boot/dts/spacemit/k1-orangepi-rv2.dts   |   8 +-
 arch/riscv/boot/dts/spacemit/k1.dtsi               |  41 +++-
 .../riscv/boot/dts/spacemit/k3-bs01dcma-rv2768.dts |  19 ++
 arch/riscv/boot/dts/spacemit/k3-bs01dcma.dtsi      | 264 +++++++++++++++++++++
 arch/riscv/boot/dts/spacemit/k3-com260-ifx.dts     |  19 +-
 arch/riscv/boot/dts/spacemit/k3-com260-tq.dts      |  44 ++++
 arch/riscv/boot/dts/spacemit/k3-com260.dtsi        |  25 +-
 .../dts/spacemit/k3-deepcomputing-fml13v05.dts     | 242 ++++++++++++++++++-
 arch/riscv/boot/dts/spacemit/k3-pico-itx.dts       |  10 +-
 16 files changed, 733 insertions(+), 96 deletions(-)
 create mode 100644 arch/riscv/boot/dts/spacemit/k3-bs01dcma-rv2768.dts
 create mode 100644 arch/riscv/boot/dts/spacemit/k3-bs01dcma.dtsi
 create mode 100644 arch/riscv/boot/dts/spacemit/k3-com260-tq.dts

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
