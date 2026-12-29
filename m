Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0892B606A330
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 08:35:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WBQ2NU4N;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKETljXw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=s+HsQx7wuXXzBvaZDlnOX9TIDo6RM4dUA5XzCXNPtmQ=; b=WBQ2NU4N9zt5HtP1WVLsHCG732
	Qu+bHhesFJ42cTkg+zuyliUhNrbg8OmaUnfZLkJYG/6YlkCSQ7fhdgFDpxgocULoSkBqxGCWBZoIt
	czBRwCeGFdKPxh3xmoh9og5E4jygfIcH5jQ3a3YUJcfuSYyvOtsNtEWYMA6rHVQlPAgiDXENu3Ejp
	MALDtNlLFhbRDB7xTjNjTedvj1CGnZbs1ultxsKX5JWFyYgm1c7hxrhy/IIE+PTKtko9uVKU1yhdx
	Y+nfJhA/TZmPQsTkPYTsCfGZC1C0Sbp9qBsnryzzey2lD++oRQE1RjrTrIeOdFn2ZM31GWjNlLAP7
	Uu4p8Klw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiSfj-00000003c3s-0pOk;
	Tue, 29 Dec 2026 08:35:07 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiSfi-00000003c3Z-1mhX
	for linux-riscv@lists.infradead.org;
	Tue, 29 Dec 2026 08:35:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BE98041A4E;
	Tue, 29 Dec 2026 08:35:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FA671F000DA;
	Tue, 29 Dec 2026 08:35:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798533305;
	bh=iV/C8z6LhGlZVnCraAgZe9VDWiupUbEH8zSnnFn7eXw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TKETljXwSAdcxL5blAeMvRHjTHK4DHQx87aLtNheD/kIH2cXKonNXgixBlmzJMA+L
	 KpR/nq7YED0gqdCegIXeiDW4wufjH81VqRtvci57Il8gx6I/TIxDuowoogZT02f5Vz
	 JbnsD/moQPcXrtrq2ZVmhdlXbikRMrawZnUAAL2nB+aVNjeQ6h8C4MgFAPZyTOSajA
	 UFj1IoNN5lU86cXYZ1zzYoTD/xOQpFkoc5lQfNo83Y6wPTwtlMmFqzLtskLr1FyRtk
	 5tGV8WSjAmmVzOvXmMNSJy/eSObTbj3MhgP11SJc1OsSIosiETJKDxy8oKAOKunYfn
	 7gwTGuWjM7Q3Q==
Date: Tue, 29 Dec 2026 09:35:00 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Shuwei Wu <shuwei.wu@mailbox.org>
Cc: linux-riscv@lists.infradead.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Inochi Amaoto <inochiama@gmail.com>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Alexandre Ghiti <alex@ghiti.fr>, Paul Walmsley <pjw@kernel.org>, devicetree@vger.kernel.org, 
	mfd@lists.linux.dev, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Albert Ou <aou@eecs.berkeley.edu>, Chen Wang <chen.wang@linux.dev>, Rob Herring <robh@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Lee Jones <lee@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, sophgo@lists.linux.dev
Subject: Re: [PATCH 1/7] dt-bindings: mfd: syscon: Add Sophgo SG2000 VIP
 syscon
Message-ID: <20261229-lumpy-hoatzin-of-feminism-acbfa3@quoll>
References: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
 <20261228-sg2000-camera-v1-1-f5e7c5b5377e@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261228-sg2000-camera-v1-1-f5e7c5b5377e@mailbox.org>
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 28 Dec 2026 09:24:56 +0800, Shuwei Wu wrote:
> Allow sophgo,sg2000-vip-sys as a syscon for the shared video subsystem
> control registers on SG2000, including the per-MAC CSI-2 resets.
> 
> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
> ---
>  Documentation/devicetree/bindings/mfd/syscon.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
