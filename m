Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 240F9606A322
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 02:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V2NwMcHw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oMtHh4kr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cJdZziV/d22K216o7/t8IMSf2N+PbCGhdlTbZ9BcvZk=; b=V2NwMcHwrtnz4cXdsAvViYAFT4
	ez2Iu1ALMCjipA+4UPNOe7nsKBxf3glOCbRY/OmXinpsZrRRoCB1mvvoQ3ewpw5zaMJLtbF6zS8FO
	VkiMy9KeumTV9tz/KefEXQnDpoQTsQCWR5e+U0IdO7kC1AVRBxTQwx7F6/V0DI9TExDBvafnwHnTH
	UYizMEgznkwtbG1ooXKJ2fqL4jLH7EDPyDItwTUdl7vdR1QJQbXOGmnOWkB3XlGhySj0njbIpEQPB
	27TKE5Cpv8E244oOCWJIK8lS4ZoEWO8GrMJBo4eAhyjb8lY8kBo/flf3ag1QvGNC0+YGbGamwNL2C
	dBx77YUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwJV-0000000DCO9-0GMj;
	Thu, 03 Dec 2026 02:12:49 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwJT-0000000DCNn-29Gs
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 02:12:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DEAB142DE3;
	Thu,  3 Dec 2026 02:12:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59BDF1F00893;
	Thu,  3 Dec 2026 02:12:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796263966;
	bh=5q/k/KKQzB/j6TnuLNcckkJe3eXdTdlIUhGiwVyrOZc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oMtHh4krQfW9WGF90p5TXTMlcLwU2UX5GxnM3UkW3oGKu73vizG2c/S5Jb6pBf8Fn
	 4PN11Mydk6X2W1dctg9ZrSmgsK1jjJMx3Q7s/yChjFjX6s7LyeiEYCtF+pEhRAK2pC
	 9cxJYyBO5kMLTKr6HI7b8CxGgd+7GMruzdMplR66cMhkMGwGfz2+1a6gJDWDxr7W9g
	 6uE7cnL6amhfFGaNa2Haxfuve+zOVsSw5HWHpc7Pbucwyqh0qzHLizoasmXR/MlIrR
	 IDkkGUKdlFBn3D2T9+X48a/GFeWr/icW7+trCxrzvTSyh43/Q1zKjE9q/S5Q+Yx+Ja
	 v+QDSpx/rueiQ==
From: Yixun Lan <dlan@kernel.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: Yixun Lan <dlan@kernel.org>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH 0/5] riscv: dts: spacemit: k3-com260: Describe SD card, SPI NOR and MAC
Date: Thu,  3 Dec 2026 02:12:39 +0000
Message-ID: <179626379345.1499685.12049951132211865093.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261105-k3-com260-module-sd-nor-mac-v1-0-138b39d74602@linux.spacemit.com>
References: <20261105-k3-com260-module-sd-nor-mac-v1-0-138b39d74602@linux.spacemit.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 05 Nov 2026 08:23:45 +0000, Troy Mitchell wrote:
> The SD card slot and the SPI NOR flash of the K3 CoM260 module, and the
> MAC address stored in its EEPROM, are part of the module, but they are
> either described only in the IFX carrier device tree or not described
> at all.
> 
> Fix the SD card power description, move the SD card slot into the
> shared CoM260 device tree and describe the SPI NOR flash there. Enable
> the AT24 EEPROM driver and the ONIE TLV layout in the RISC-V defconfig,
> then let the module's Ethernet controller take its MAC address from the
> module EEPROM. Every carrier using the module inherits these
> descriptions.
> 
> [...]

Applied to SpacemiT SoC tree at 'dt-for-next' branch, thanks!

[1/5] riscv: dts: spacemit: k3-com260-ifx: Drop wrong SD card vmmc-supply
      commit: 24b91bbc03531421ac0db4eb5f07e7ccffca6f6a
[2/5] riscv: dts: spacemit: k3-com260: Move SD card to the module
      commit: 5b7b0614ab0550c704c411e4213d9a3405399a60
[5/5] riscv: dts: spacemit: k3-com260: Set Ethernet MAC from EEPROM
      commit: da3f64e708a342ab2804754fa26fb4a132dc1809

https://git.kernel.org/pub/scm/linux/kernel/git/spacemit/linux.git

Best regards,
-- 
Yixun Lan <dlan@kernel.org>

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
