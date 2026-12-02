Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB2BE606A322
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 03:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IUNFc+q0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIl+3767
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=39GtlJHBaU0V5XIvZRrX/n2k/4u1bf68dWN9Uve5XdE=; b=IUNFc+q0YDql2kPQADwIlie4hL
	XibZWiYaGFjvJLxRcnv8ZnRilHWe5X3bEtFl0qoG6mLLjskiTg4OrB3G/I5oAx0+ZSuiTfr7M5Vc/
	WhnmNPCO30sPdMvFKv/TultQOR9pVmrFgtqF6c16tCJnFUv8bZrS4lrAjl5QekEi7JCPSJWthfsau
	G5foXwt2Lp7twCO7GyH86YIUBh5fxQOsA6zrAlQhauOTSDzynNr+t2/bQ4RnGeDykendOwr/NTddG
	xnl3syCKWRPGrp/OpRA14cJcAtbEKQVQzMM6glJjcoxp4iTTtW04cAh/ThOcUpZoc6t/ZhgtQrHIN
	4VopHGNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYb77-0000000A6lu-1IW8;
	Wed, 02 Dec 2026 03:34:37 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYb75-0000000A6lj-2pWy
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 03:34:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 42F27414B5;
	Wed,  2 Dec 2026 03:34:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A19041F000C1;
	Wed,  2 Dec 2026 03:34:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796182470;
	bh=FIJ3veDEUu/t1ElDOIIQpVSM0J9rZPcNMZXoIKhHO6Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KIl+3767xYBaCz0yVjwIhCqrYmjPQ3rXvsWmQFlESw8t75w1co8LpANX0i8AciHzO
	 d9FDak3aVt32ir+t2P74Q5g4cILi6t1vKVS9bOlbn1/T/W3vNfME5i1Zbma2j7Z9+L
	 /azaWvwV+euSN5LilnVBDNCbszXE98VrKB2MYlKPffVddU3ALE+mGPtCN730dBwYfl
	 Myl8aNWOG89vNOOYSErgHinEuseEZV2MvWS4o+636XOEk3iz7LVtFvdVl+/XimGTO+
	 dxZo1/AZ8Qvk11adLX5VV2R5HiN0YKBBEP1d0E/rODREUF9zQ5frta85TgnLDjSkSN
	 0R+FQNMR0ZX0w==
Date: Wed, 2 Dec 2026 03:34:27 +0000
From: Yixun Lan <dlan@kernel.org>
To: Sandie Cao <sandie.cao@deepcomputing.io>
Cc: Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Conor Dooley <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/5] riscv: dts: spacemit: enable WLAN and Bluetooth on
 DeepComputing FML13V05
Message-ID: <20261202033427-GKB92497@kernel.org>
References: <20261116085725.951253-1-sandie.cao@deepcomputing.io>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261116085725.951253-1-sandie.cao@deepcomputing.io>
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sandie,

On 16:57 Mon 16 Nov     , Sandie Cao wrote:
> This series updates the DeepComputing FML13V05 device tree to describes
> the console UART as 115200n8, add rfkill nodes for WLAN and Bluetooth,
> model the 3.3V supply of the WLAN module, and enable PCIe node.
> 
> The series is based on next-20261113. The DeepComputing FML13V05 
> device tree depends on [1]. The PCIe driver depends on[2], which 
> in turn depends on [3] and [4]. The PCIe node depends on [5].
> 
> [1] https://lore.kernel.org/all/20261109033154.361399-1-sandie.cao
> @deepcomputing.io/
> [2] https://lore.kernel.org/all/20260929083755.458238-1-inochiama
> @gmail.com/
> [3] https://github.com/spacemit-com/linux-6.18/commits/k3-br-v1.0.y/
> drivers/pci/controller/dwc/pcie-spacemit-k1.c
> [4] https://lore.kernel.org/linux-phy/20260904083709.425893-1-inochiama
> @gmail.com/
> [5] https://lore.kernel.org/spacemit/20260727094726.890179-3-inochiama
> @gmail.com/
> ---
> Sandie Cao (5):
>   riscv: dts: spacemit: k3-deepcomputing-fml13v05: add 115200n8 to
>     stdout-path
>   riscv: dts: spacemit: k3-deepcomputing-fml13v05: add rfkill node for
>     WLAN
>   riscv: dts: spacemit: k3-deepcomputing-fml13v05: add rfkill node for
>     Bluetooth
>   riscv: dts: spacemit: k3-deepcomputing-fml13v05: add WLAN power
>     regulator
For 1-4, I will take them
Reviewed-by: Yixun Lan <dlan@kernel.org>

>   riscv: dts: spacemit: k3-deepcomputing-fml13v05: enable PCIe
> 
Let's exclude PCIe for now

-- 
Yixun Lan (dlan)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
