Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A21CF606A322
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 14:54:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0OBLs4KB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WJcotQ12
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O5Xs7YLVqGBWOH2E2mT7zDGv5fUn9NRKDKuKkHnLLTM=; b=0OBLs4KBfkKZXyl25Plsr1faZm
	C2CakvumSS9v7OKhyvNWy4fbIuGKdutGCe9nn573IT22kp8T6qHhu3lIXIZ4A/KOX1ApVfMMO/v7s
	eKCaKghL4V7CNvRRyt12mjPKpHk1iwE7FHURzK3Ss+5Ya0LAlKFMSpgXYRGzr0HUZoMOic4rSA3Jv
	Ahke4SAxWxsMalGXFeYdYvlLY0PLnplROTfLZX3BLrzH1GWWkNit+wjGgUAcNPkl6tiUx+IgW5dQ8
	PWG2ksDjIZ/QKheTd6Sxgd7X7Ygaa13QHd5dK1TUe4db3nVn/w03+G0ozi9OuGM2l64LHHvJ4McW6
	kIDynakA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa6I-000000064AE-0PSC;
	Mon, 07 Dec 2026 14:53:58 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa6G-0000000649d-0lNJ
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 14:53:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 809CE42B9D;
	Mon,  7 Dec 2026 14:53:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27F781F00936;
	Mon,  7 Dec 2026 14:53:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655235;
	bh=HbPpv0cymktIPhlj7kKw+0pj+qNm2IHSbhKxls7esSk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WJcotQ12MpSuCzFj3o6jKyMqSYCopvMCJZE83LUoj70pwpsR4nDKq1CARkxiJAYjV
	 eVG0L6rluj0gd/AHnpqIZJmAhaNInpxrRouj32DIDpVFJyByuLo+XjVipku1PuS093
	 iwZA6mSVZtIaWNNGLZc1ByzVtasufEUppXP17mk7U4PNmgoXOYWvZ/30/USLinyvox
	 BWbBokF3maIgDV6LuAVVY8dcnVQLu0DTPocnYt8Zu8Ip8aLcwrVW6roIe7coZkV680
	 0tHExpFqJvEXcJPlp8fexzbKQNPK915Z5HED7LeE//98hzshCAok5r/uCrbSyLRmnG
	 FSH+kly7iqdxg==
Date: Mon, 7 Dec 2026 08:53:53 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Inochi Amaoto <inochiama@gmail.com>
Cc: Paul Walmsley <pjw@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Albert Ou <aou@eecs.berkeley.edu>, Yixun Lan <dlan@gentoo.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>,
	Alexandre Ghiti <alex@ghiti.fr>, Hangfan Li <lihangfan@iscas.ac.cn>,
	sophgo@lists.linux.dev, linux-riscv@lists.infradead.org,
	Longbin Li <looong.bin@gmail.com>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, Han Gao <gaohan@iscas.ac.cn>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Chen Wang <chen.wang@linux.dev>
Subject: Re: [PATCH v2 1/3] dt-bindings: nvmem: Add SG2044 eFuse controller
Message-ID: <179665523288.4052792.13219133263002258240.robh@kernel.org>
References: <20261124072924.556678-1-inochiama@gmail.com>
 <20261124072924.556678-2-inochiama@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261124072924.556678-2-inochiama@gmail.com>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 24 Nov 2026 15:29:21 +0800, Inochi Amaoto wrote:
> Sophgo SG2044 uses eFuses used to store factory-programmed data
> such as ROM patch, public keys and other factory information.
> 
> Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
> ---
>  .../bindings/nvmem/sophgo,sg2044-efuse.yaml   | 59 +++++++++++++++++++
>  1 file changed, 59 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/nvmem/sophgo,sg2044-efuse.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
