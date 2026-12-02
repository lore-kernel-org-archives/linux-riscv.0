Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34300606A680
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 03:16:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tRadkSuU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZmEOAjm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dyf4NFSb+ME4qDu04h8WbxBekEe/bfZaHyCbEt/9Z7A=; b=tRadkSuUCfx8Q/2QFeOI+pDMk7
	Fnsjw5umDpYXcW+CRZ73XvLYBBK+7LljzjHIv+Ofwc/+eE9Sj1jUWBa7szUlKO48KmoUB29fvTGkO
	Up3ob1d7hoElifmcvOvWF8/TEcX8BFg66seFCjYFC8aLgp/tKzmEyl4M207Wr4Ti2M1DvhDmLoeCv
	sllWskwBdwk3NlgLbYR+tlyBdyL/aLcfIaOinQstIsaYCHAv7p5XJ7gEpaFQ0VaiebkFP28d8/oqw
	GyDW6G27IJSehIMz7DP+Q3Thk4HNzLynMNtwHKE0Zdbs0EqseQuJOW9jtGi9l1y3lZhred7rTKYAj
	cT1sKXbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYap7-0000000A49g-3oeh;
	Wed, 02 Dec 2026 03:16:01 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYap7-0000000A49Q-1O38
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 03:16:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B7D3E416FA;
	Wed,  2 Dec 2026 03:16:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E588D1F0092A;
	Wed,  2 Dec 2026 03:15:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796181360;
	bh=9+I2NeWQY+OjcahzhOt6ZwdaH6r+cFQb/8fdrTGezKg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DZmEOAjm2aOlXb1xR6olOBn4Q/46LNnDNnIFjLE813Cb1X6hxnMjbbNusbNEoANq8
	 7dMR9195r/cEqNFU58c2fTBbqO4gcAmC/VnxsD7hD6wMMIT56KBL2+jPErprZqcpSn
	 /YFMcwKE44+HIOMl22ydfTBsFFRsXNiW0C1hmDexaDFuk2dws7gXjpbjxE+K5B/SBV
	 t4MX9rkPO4PCHZfyv25rPePcNp9Y4M+LtWAcU4q9TPG50hhdxctxEE7RJVxtc3vdbN
	 Ox53TX+3GGNcm049Yc2sqSCyx4GK8h5pqOgdxXwKoibDx2wEiXBhvXpHnzZsVozr2D
	 VK3wCIOOFu2OQ==
Date: Wed, 2 Dec 2026 03:15:58 +0000
From: Yixun Lan <dlan@kernel.org>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Guodong Xu <docular.xu@gmail.com>, Yangyu Chen <cyy@cyyself.name>,
	devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] riscv: dts: spacemit: Add K3 CoM260 TQ support
Message-ID: <20261202031558-GKA92497@kernel.org>
References: <20261117-k3-tq-dts-based-on-com260-v2-0-68b337bd8938@linux.spacemit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261117-k3-tq-dts-based-on-com260-v2-0-68b337bd8938@linux.spacemit.com>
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08:48 Tue 17 Nov     , Troy Mitchell wrote:
> This series adds device tree support for the K3 CoM260 TQ board, a
> K3 CoM260 module on the TQ carrier board.
> 
> The board uses the CoM260 module description for the UART console,
> Ethernet, module EEPROM and PMIC, and describes the carrier's Ethernet
> PHY LEDs.
> 
> The TQ carrier board comes with one of two power schemes for the CPU
> clusters. Both are the same hardware otherwise, and the system currently
> relies on the bootloader to set up the power scheme, so a single
> compatible and device tree cover both variants. Once the regulators are
> supported, the power schemes can be described as overlays applied to
> this device tree at build time.
> 
[...]
> 
> ---
> Troy Mitchell (2):
>       dt-bindings: riscv: spacemit: Add K3 CoM260 TQ
>       riscv: dts: spacemit: Add K3 CoM260 TQ support
> 
>  .../devicetree/bindings/riscv/spacemit.yaml        |  1 +
>  arch/riscv/boot/dts/spacemit/Makefile              |  1 +
>  arch/riscv/boot/dts/spacemit/k3-com260-tq.dts      | 44 ++++++++++++++++++++++
>  3 files changed, 46 insertions(+)
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20261015-k3-tq-dts-based-on-com260-37d5d99a2b9b
> 
> Best regards,
> --  
> Troy Mitchell <troy.mitchell@linux.spacemit.com>
> 
Reviewed-by: Yixun Lan <dlan@kernel.org>

-- 
Yixun Lan (dlan)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
