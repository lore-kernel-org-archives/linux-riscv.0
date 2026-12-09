Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A011D606A31D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 16:46:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3hFCWxIv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kvcdYX96bjBwsKqXbdyN0I1FkSJSNZTd8r42+dG2CSE=; b=3hFCWxIvgEOCOKIV6vdyEt92TN
	CU227nXTInPyOwV1mY6DxrYqxPkcr3CufrjyNFxKT20pctezlR6yuzMV8vj7vTE37HpI+G6UJvF6v
	hLCbMSs1o/C8f0dsAQdYjjfp4xOYfXLQ9uclFXGsFxfNbhuaO4HTehG5YFyyBaMNhqAC2YopdlR3C
	YbiUlv4T17PwUZTDGfvN7QF6osfPB9bbuXZwFnh2Cp7nFx7A9ld39C/cRTR1j18LUNw0TLtaNrf9X
	v6FET/p0CRzSJwG2CVDDe4DmEN9A6sC9BEWD5BOrUljZuWE2rr1lg+fJ2bwCEy4IQzJRnlG/5PFEy
	LOZWAVVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKoE-0000000CiAP-1zkS;
	Wed, 09 Dec 2026 16:46:26 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKoB-0000000Ci9X-31Fi
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 16:46:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5117962662;
	Wed,  9 Dec 2026 16:46:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8254E1F00936;
	Wed,  9 Dec 2026 16:46:09 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v8 0/6] riscv: spacemit: Add PCIe RC controller support
 for K3
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Inochi Amaoto <inochiama@gmail.com>
Cc: Jingoo Han <jingoohan1@gmail.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Frank Li <Frank.Li@nxp.com>, Sherry Sun <sherry.sun@nxp.com>, 
 Niklas Cassel <cassel@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 LECOINTRE Philippe <philippe.lecointre@thalesgroup.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Xincheng Zhang <zhangxincheng@ultrarisc.com>, 
 Randolph Lin <randolph@andestech.com>, 
 Senchuan Zhang <zhangsenchuan@eswincomputing.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Vladimir Oltean <vladimir.oltean@nxp.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
 Pengpeng Hou <pengpeng@iscas.ac.cn>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>, 
 Gustavo Pimentel <gustavo.pimentel@synopsys.com>, 
 Alex Elder <elder@riscstar.com>, linux-pci@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
 Yixun Lan <dlan@gentoo.org>, Longbin Li <looong.bin@gmail.com>
In-Reply-To: <20261125041523.242588-1-inochiama@gmail.com>
References: <20261125041523.242588-1-inochiama@gmail.com>
Date: Wed, 09 Dec 2026 22:16:05 +0530
Message-Id: <179683476550.82809.2664220943021474413.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=877;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=8DS4kkOxGI49OYMOoQXHVJUqyfWm6+MkmxZzjmERkEw=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGYXQSiWd+LFM0hZe4cLns4R0AtfAKDZBo6i4M
 /fAsdXeElGJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxmF0AAKCRBVnxHm/pHO
 9RaMB/4hDXIWSLFhfpxsaTLsfyoFFX5uPtcexfrxyMwuSrDmnp7dIk9RXyb6QHCxeSEbj6qgFYF
 waI32jEHpi5Db9SZtl7TlXFiPHOPAc4hojNZ/ymh5pmJCMAdunptSkWTS5f4ww4Lhh5WoTS3VlV
 4m/Ld0ZXTrZ73s9jwTACjZdUzeYom3q0fY7P/pMG2/cWqaUnFf0ympe7lb9xnfN+nHulMo/mapN
 o9EV0VhYWIroJ9UhbGMDotGQB7m51fPVabyx9EFq6cuAeg1LZUBVY5LxTDTjL+kGVmeYJ2TJmgF
 nLIp5/GNnKE/362//GqjIr+IqmiM65P8QqwTCPZ9uBEPGPwg
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-25 12:15 +0800, Inochi Amaoto wrote:
> The PCIe controller on Spacemit K3 is almost a standard Synopsys
> Designware PCIe IP with extra control and external MSI controller
> (IMSIC).
> 
> Add binding and driver support for PCIe RC controller support on K3.
> 
> Since v5, multiple vendor fix are included in this series, you can find
> in [1]. And this version required [2] for phy bulk data support.
> 
> [1] https://github.com/spacemit-com/linux-6.18/commits/k3-br-v1.0.y/drivers/pci/controller/dwc/pcie-spacemit-k1.c
> [2] https://lore.kernel.org/linux-phy/20260923023304.78428-1-inochiama@gmail.com/
> 

Series LGTM. But I'm waiting for PHY patches to get merged first to mainline.
Since Bjorn doesn't do immutable branch often, it would be better to get PHY
changes merged first and then we can apply PCI series for the next release.

- Mani



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
