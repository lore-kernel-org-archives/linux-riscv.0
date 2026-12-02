Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99327606A325
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 11:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lCxXwUF1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gl0zWd2Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=e+SKK/GmsESUXfINDFhJPtNzvlX1rfRCc1biwGhCbwo=; b=lCxXwUF1mVUUsUrH1ntJ0w1ntN
	gHENH7oXHh3H5nyGYqslDlyoji5mFu1OqmdypgFCGZWUObU7SxKO0FUbd5cDT0pB/qoB19alMBu2C
	S7J4aMOnrXaOlUbV8Ih1pWIx7NQkqHEMIjmGY2df/4TfXAjh7hlHmeAZT9XjdX6vO9FLju/aUvv4N
	ADVPBfSNqoYz9rN7MD/5sCFXi7bBMpL5cpyNcZGtwdMBBKsktEJbnNzYXhgy/t6UJjliKfU6nGAeS
	rQDs+GuoHv6hYxlruarPseT61Xm6GiBShvEscaiWgMk+/7mWSpxA+3ov4sO2d5h6NwWKRF3D48VRe
	MG5Tl4XQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYi8A-0000000BG5r-3PZa;
	Wed, 02 Dec 2026 11:04:10 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYi8A-0000000BG5O-0fc4
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 11:04:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9A765612C2;
	Wed,  2 Dec 2026 11:04:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B12121F00899;
	Wed,  2 Dec 2026 11:04:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796209449;
	bh=3YAYAQV5CZoWhsdOmBUZhCdypXqCrx2EZN80XkBkMtc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gl0zWd2Q5nh+ubqYU0ku4vTf42mHNchltJf1qEvlOdTUbX2R94CBmFsle4KwWhnZT
	 3hk1WhYn8GcgGpwhn7ZKp/w/Pvd56gVPU/5XWrtVY320rszWCW26E4hn9GSJL1bXlt
	 E3zsZKys+XOFIcxPvbTQEwQthXTunzZ14nXS0yvhHM+JHM6Q2HdJapcYPw274aYEdV
	 r9+IG95U1lotEwS0jYzo9W7x7S1fjIfM4Vj0/pPu3TZ5Lalht/5sOM/n0KEUO9TpDY
	 4xgUr/DVaYNw05UJvnA33ihZ0zGNIUcGb0Afc/ZOnDMX+XMne5mVsvy8nsc1+Lv9a7
	 DjhyNe4K1eWcA==
Date: Wed, 2 Dec 2026 11:03:56 +0000
From: Yixun Lan <dlan@kernel.org>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Guodong Xu <docular.xu@gmail.com>, Yangyu Chen <cyy@cyyself.name>,
	devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] spacemit: k3: Add support for BS01DCMA RV2768
Message-ID: <20261202110356-GKA92780@kernel.org>
References: <20261113-k3-bs01dcma-v2-0-3f0de4a3e1ca@linux.spacemit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261113-k3-bs01dcma-v2-0-3f0de4a3e1ca@linux.spacemit.com>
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

Hi Troy,

On 14:28 Fri 13 Nov     , Troy Mitchell wrote:
> This patch series adds initial support for the SpacemiT K3 BS01DCMA
> module in the SpacemiT Cluster Server RV2768. BS01DCMA carries two
> independent K3 nodes; each has a K3 SoC, 16 GiB of LPDDR5 memory, a P1
> PMIC, an EEPROM and QSPI NOR flash. The RV2768 carrier only connects
> the modules to PCIe network cards.
> 
> Enable support for the serial console, EEPROM, PMIC and QSPI NOR flash.
> 
> ---
> Changes in v2:
> - Split into a k3-bs01dcma.dtsi for the module and a
>   k3-bs01dcma-rv2768.dts for the RV2768 carrier (Emil)
> - Add the spacemit,k3-bs01dcma-rv2768 compatible, with
>   spacemit,k3-bs01dcma as the module fallback
> - Describe BS01DCMA as a module instead of a board
> - End the uboot partition at 0x700000 and add a read-only var
>   partition for the EDK2 variable store (Sarah)
> - Add vcc-supply for the NOR flash (ALDO2, PMIC_VCC1V8_QSPI)
> - Link to v1: https://patch.msgid.link/20261104-k3-bs01dcma-v1-0-794025247e4a@linux.spacemit.com
> 
> To: Rob Herring <robh@kernel.org>
> To: Krzysztof Kozlowski <krzk+dt@kernel.org>
> To: Conor Dooley <conor+dt@kernel.org>
> To: Paul Walmsley <pjw@kernel.org>
> To: Palmer Dabbelt <palmer@dabbelt.com>
> To: Albert Ou <aou@eecs.berkeley.edu>
> To: Alexandre Ghiti <alex@ghiti.fr>
> To: Yixun Lan <dlan@kernel.org>
> To: Troy Mitchell <troy.mitchell@linux.spacemit.com>
> To: Guodong Xu <docular.xu@gmail.com>
> To: Yangyu Chen <cyy@cyyself.name>
> Cc: devicetree@vger.kernel.org
> Cc: linux-riscv@lists.infradead.org
> Cc: spacemit@lists.linux.dev
> Cc: linux-kernel@vger.kernel.org
> 
> ---
> Troy Mitchell (2):
>       dt-bindings: riscv: spacemit: Add K3 BS01DCMA RV2768
>       riscv: dts: spacemit: Add K3 BS01DCMA RV2768 support
> 
>  .../devicetree/bindings/riscv/spacemit.yaml        |   5 +
>  arch/riscv/boot/dts/spacemit/Makefile              |   1 +
>  .../riscv/boot/dts/spacemit/k3-bs01dcma-rv2768.dts |  19 ++
>  arch/riscv/boot/dts/spacemit/k3-bs01dcma.dtsi      | 264 +++++++++++++++++++++
>  4 files changed, 289 insertions(+)
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20261104-k3-bs01dcma-467fe26c462c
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
