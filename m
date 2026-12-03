Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99CA0606A322
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 01:40:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uQr+lFhs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iPHA27A3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tMt/gmyIe8m8dyq0K+pJI/m+unDyZQjLWAZrMs6ibOo=; b=uQr+lFhs1ibr5DoaB5Ao4SE5Ki
	fRu8ONlR/aPhfa0kYSwrJ+rQIydlag1zActTMviILYPZzmxBIYAY74XZary+trYGOzC0espZDPkuL
	IAEj2Jy6xjz5CxVRmiijFNxpaRCD0cNMzoMOP7V8NzakiOXUs4qpgNQQ/1BRz6bG2PP01rBby8Ytq
	fXaGDCMEPDphctR5XKf3Uh0f9ZswKyhr7EpYtQ58h9dG38Gn9UY2aF/e211A55zZeXTjlB+WZW1Pz
	Sw0XCAJ/T7mOUOZRnt+ZE1GMaQzj9H8dCqCvnpAFj2tqEzMwAoFJaqsPSV1a6zEOMY0Ojc8BO7IyE
	NfHOWqgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvoQ-0000000D9OG-2JzH;
	Thu, 03 Dec 2026 01:40:42 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvoP-0000000D9OA-1dTj
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 01:40:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C429E405B6;
	Thu,  3 Dec 2026 01:40:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DA731F000C1;
	Thu,  3 Dec 2026 01:40:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796262040;
	bh=huC0mFuE9hgIizHPyb9CsOzvHs54HVj3+0iJOPmXQNs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iPHA27A3ZlnIyveI2LKt5bTUWYwuG2Ok/io7gsNnr3XIGXMPe3ynWQXe6z3pWGYAh
	 7kdd7aejanOpCpKAj1iENAwN4rdD/BLIvbCoWE+IvDx4UZ0fZfo5Al8oqO+e7/z72e
	 RxEcmhd/i6+vU2njwIV1oWgn1SESTCL8Qbszv9i1lOWd6cThxdNWeFEy0Qi6pSFnf8
	 tqCuaAvxAIncSKZq8TppPq7iais0aeNmtNfeLPH7yNQ4hPDPh8qpQKDAFT6oSCKNm9
	 6WQn9w8aeBpKTXZAV2/jZESj5RwmvfqMPo0mfqD8GXP0aCIYOIUPUIMEv3quMpGwhd
	 G3VjDKbhCkIyQ==
From: Yixun Lan <dlan@kernel.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Hung-Chun Tseng <alan.tseng.cs@gmail.com>
Cc: Yixun Lan <dlan@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	E Shattow <e@freeshell.de>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] riscv: dts: spacemit: mark K1 boot nodes bootph-pre-ram
Date: Thu,  3 Dec 2026 01:40:34 +0000
Message-ID: <179621270331.1046624.5197123054883667308.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261024092558.143621-1-alan.tseng.cs@gmail.com>
References: <20261024092558.143621-1-alan.tseng.cs@gmail.com>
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


On Sat, 24 Oct 2026 17:25:56 +0800, Hung-Chun Tseng wrote:
> On the SpacemiT K1 the BootROM loads the next boot stage into SRAM, and
> that stage sets up DRAM. This series marks the nodes it needs for that
> bootph-pre-ram: the SoC clocks, UART, boot media and the two I2C buses
> in k1.dtsi, and the board EEPROM (which holds the DRAM configuration),
> the PMIC rails and the SPI NOR in the board files.
> 
> The vendor confirmed that the BootROM itself does not access the
> EEPROM [1]. It is tagged because bootph-pre-ram covers the phase that
> sets up SDRAM, and DRAM cannot be trained without it.
> 
> [...]

Applied to SpacemiT SoC tree at 'dt-for-next' branch, thanks!

[1/2] riscv: dts: spacemit: k1: mark boot-critical SoC nodes bootph-pre-ram
      commit: bfce125f1a9d61b3120973caa02f464d61d2d6aa
[2/2] riscv: dts: spacemit: mark K1 board boot devices bootph-pre-ram
      commit: bbc743e6ff16746fc2ec9654b64d64906151552d

https://git.kernel.org/pub/scm/linux/kernel/git/spacemit/linux.git

Best regards,
-- 
Yixun Lan <dlan@kernel.org>

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
