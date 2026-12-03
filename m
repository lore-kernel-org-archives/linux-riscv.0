Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10237606A322
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 02:20:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BKs4QBrj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7jtTZlq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Hsd3DWgUtKRw+pcZOt5T1ZsARlrP1L9pfbH5JjLmJdc=; b=BKs4QBrjHDPl62e6jns6kch5Sa
	vMG0g/TwAGAma6r1jcMWEfq2UiOGUeIMFDCvsTErQ9exaylfvW2GID/N2BlPgUjWkDdQiM+MgTmjW
	fy5XkcCmgFWMGVGCqbOHaokcbLGO2rgmcoi6rus4knw/ItJ2ojMMpFMFoBAs7ddam6Hx9vKvHI6oG
	TQWVfZzAS0A62w/wVQZCiMFHtaJOfqeg99sy/8dNcr1FNWnoNMAny5bUpEOmzRk1dKO7oWa2CIBaw
	DdAqHYH//H36k0kyGjK7RxmL7Jlx8xiInWSjjKe0Hn8bZ99ynMaPc1laOuWs4fKKCMTTthmrM4hYe
	rYf+8bVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwQb-0000000DDJ8-3b9q;
	Thu, 03 Dec 2026 02:20:09 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwQW-0000000DDB3-0Zwd
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 02:20:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8B54D60232;
	Thu,  3 Dec 2026 02:20:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 855F71F00899;
	Thu,  3 Dec 2026 02:19:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796264403;
	bh=nTSQDaCRc9t97HCMjsKHwpqW1khuTOJ7o6WfK3jh1uw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L7jtTZlqwP6MmhjgnlEr2It67Z4c4o6gkMnLgxi72PxDQ0+NkLxq/t1/WTMyc79s1
	 bvaf05GYnnpt0jAcap6MHSzRe+9bLEZhJgyo9OdeNclOYpt4kv+4vpyQqnz+ine4iv
	 TiuWImMN92zzZHoD5+cMyRIKxoBt1VpuYSYJ78L2HOqaeC2gz9qjWIiP/QU/Lpw0HI
	 tohnC9mQhhIIC40ZK0Co+pPFAovajPUUlxjxNOmbmJFU7yJdLsx5c9cfxEf15P9tmb
	 pmTzSY/dyBybKOOnAjLkx73x9O5Pn1UBOjEpxCUBXTkBQHdLyy3Mmdc0y8oFz7Rpfu
	 oGTsyiuZxa71A==
From: Yixun Lan <dlan@kernel.org>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Sandie Cao <sandie.cao@deepcomputing.io>
Cc: Yixun Lan <dlan@kernel.org>,
	Alexandre Ghiti <alex@ghiti.fr>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH 0/5] riscv: dts: spacemit: enable WLAN and Bluetooth on DeepComputing FML13V05
Date: Thu,  3 Dec 2026 02:19:55 +0000
Message-ID: <179626436077.1505705.7636630993921466447.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261116085725.951253-1-sandie.cao@deepcomputing.io>
References: <20261116085725.951253-1-sandie.cao@deepcomputing.io>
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

On Mon, 16 Nov 2026 16:57:25 +0800, Sandie Cao wrote:
> This series updates the DeepComputing FML13V05 device tree to describes
> the console UART as 115200n8, add rfkill nodes for WLAN and Bluetooth,
> model the 3.3V supply of the WLAN module, and enable PCIe node.
> 
> The series is based on next-20261113. The DeepComputing FML13V05
> device tree depends on [1]. The PCIe driver depends on[2], which
> in turn depends on [3] and [4]. The PCIe node depends on [5].
> 
> [...]

Applied to SpacemiT SoC tree at 'dt-for-next' branch, thanks!

[1/5] riscv: dts: spacemit: k3-deepcomputing-fml13v05: add 115200n8 to stdout-path
      commit 715a21ec2884bb1c832d1bc0c6b7f86e1d70471d
[2/5] riscv: dts: spacemit: k3-deepcomputing-fml13v05: add rfkill node for WLAN
      commit 557d6cda1ec5e39c72be24b7dc9828b18e3e1ad2
[3/5] riscv: dts: spacemit: k3-deepcomputing-fml13v05: add rfkill node for Bluetooth
      commit 442a9b7b365cf1c1f6384afa917afabc6f8a783e
[4/5] riscv: dts: spacemit: k3-deepcomputing-fml13v05: add WLAN power regulator
      commit e2d2c3b689275f270b4e122d9095c057e3573cc5

https://git.kernel.org/pub/scm/linux/kernel/git/spacemit/linux.git

Best regards,
-- 
Yixun Lan <dlan@kernel.org>

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
