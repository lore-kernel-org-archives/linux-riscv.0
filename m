Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA060606A32D
	for <linux-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 10:32:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IIwVlW7n;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HT0of5XV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=N4HFxiYNU3F0tW/HQArXhCx0l4A64xYQGP7BF8kStr4=; b=IIwVlW7nnJKSdf1Rk64Csa/8Bg
	fVM2VXUFyF3aar8b8FBKssM1mIJ1kRBsdY+8pUk7Q3xFekQGOaQU96Ofk3+K9H3rnyS9SsfnqFsNT
	FkfPSQxRyXvoY7ywKgXfHvQnmvsgy5Ak4pRWHFSXmpI8RnuOLXT7XX4QsG+y5bpnrrSRGiTmJIWFE
	sA14lG5OROvk+psHiCWJZYFDledj7n804Km/pf8cDfHKigmMdB3imgFGbXxyQVNOvQa7WQBAdUAze
	9WuYOWa4U+O6GPgFciG3wPGXPoubiA//RL9Lqez+X0zeS6jayqOgZX5C1vcxgSAvGbOBkaS0wmS+u
	0Cq+3AXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVGW-000000022qg-3YNW;
	Fri, 18 Dec 2026 10:32:44 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVGV-000000022qA-22LL
	for linux-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 10:32:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3FAAA41E7C;
	Fri, 18 Dec 2026 10:32:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40A371F000D9;
	Fri, 18 Dec 2026 10:32:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797589963;
	bh=M+iuT/84FbldFGfNHW2IfcfS0QZu0wjKrgV4zb6lqtM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HT0of5XVZuE5Tjw6zXAJ7NnL8mVhcitHYF4PQtApguf8q/Uj+scNzy/BzOvYiL0sx
	 d18f8/NrHn3cJFhKclMmUcoHFtV/gQ4NIUs/K+QPkoPyB8Au0UPeku4IXYGaEsrLt3
	 sSyAiPCUiP4e8hrUTmrIixH7nw2e9M0b9ujurjBAbZwWU9pT4xttn4W1cjia/QE4rc
	 vy9RDTuBiStOl3dHkHbg8Qlhu+MU+aVLD/HGnpvVVdJ9ifxLUt5BKk+G0+Q8J+APer
	 xjsvxpdj9HZXeU2qoXr6pVQcI3TKrbc69m37TyRWXxnjteuu+eqFxIpqrRZlpzJpRr
	 ab5K+i+sxhGig==
Date: Fri, 18 Dec 2026 11:32:39 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ze Huang <huang.ze@linux.dev>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Ze Huang <18771902331@163.com>, Conor Dooley <conor@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Xukai Wang <kingxukai@zohomail.com>, 
	Troy Mitchell <TroyMitchell988@gmail.com>, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	Conor Dooley <conor.dooley@microchip.com>
Subject: Re: [PATCH v2 1/4] dt-bindings: pinctrl: canaan,k230: Require the
 APB clock
Message-ID: <20261218-pastoral-finch-of-correction-722d2e@quoll>
References: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-0-c22810a91272@linux.dev>
 <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-1-c22810a91272@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-1-c22810a91272@linux.dev>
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
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 12:59:48AM +0800, Ze Huang wrote:
> The K230 IOMUX registers cannot be accessed with the APB clock gated.
> Require the clock in the binding so DTs describe the hardware
> dependency.

So how did it ever work if it cannot be accessed?

> 
> Fixes: 561f3e9d21a1 ("dt-bindings: pinctrl: Add support for canaan,k230 SoC")

Describe observable bug - device was never working?

Best regards,
Krzysztof


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
