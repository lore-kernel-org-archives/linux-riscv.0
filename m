Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34992606A31D
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 17:09:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QPmRUJy3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dY7sm0wo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uJ3omtC2IxG8wDqUcAKYXVMNxe5YylynyY0HE1PYhaA=; b=QPmRUJy3ZY3TXFf7SoldaeHCfm
	bRNIppJzGeaBabZIjRV3dZ2KCE+EDYwSv4I+hT+9h3xKM8FhemHrM+b/nfMwqDNleIdlSlClU1Fpt
	qHWv7DfbpOhLuSpawvRhTvLD8ziEDoos/quoEBHQ06FjaHyhnURt5DIOBT0yg5fQ92GPQrg7C6fjw
	38MfLWQzJUllhjRHTtYTBl9p1ELPoeQKFleEb7odRZ0md/49Ag7d0hKJ0/6/5v+cWeId+WM18h7R+
	qYmAOrJPmv7OUeNvJmcUVx70sx8uR9yGOkw7x9ZFdTSo3cYxy7hGZE0SdHzp8l9QJP5dHl+h81MaW
	pBkSY6xw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaygZ-00000009mO2-3DxN;
	Tue, 08 Dec 2026 17:09:03 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaygX-00000009mNc-0TGV
	for linux-riscv@lists.infradead.org;
	Tue, 08 Dec 2026 17:09:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4C56B626CB;
	Tue,  8 Dec 2026 17:09:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B07201F0092B;
	Tue,  8 Dec 2026 17:08:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749740;
	bh=EJnGlOkgMMWC9S1YpB8EzWr8FOPeitfmUDTUZxgXYWY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dY7sm0wo5lB2mcQ1dRo83AQw64hluXhH37lynlgTKo5/4/eXrkpx9bSkmr4nwslWO
	 b7tdKQzemUYPSZ+UvvReYKjqrVvD4EloBBb8GyiJIRV0tzw0iIWSWWm6LDGDqP6oQp
	 dF/Yn+Om/88Gzh/Ij9RYr4UtIvGdAysNRd535G3ppkAkmjt7sxlR5l4HZ/C+QnT4OG
	 n4HTcgOImgjHARb0jgQbaNHWfAjkzV44YrRrwM+D6TueO7wteMYrJ9dOhVTyXGQqJu
	 BWz3MLgUsXGpiaSiyYP3RK7YZh/bpGUfbYM92w8lO+yu2l0lfximAbL11T/3xfpVnJ
	 oNu1jpxlxRMIQ==
Date: Tue, 8 Dec 2026 11:08:57 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Liu Changjie <liucj1228@outlook.com>
Cc: linux-riscv@lists.infradead.org,
	=?iso-8859-1?Q?Fr=E9d=E9ric_Mah=E9?= <frederic.mahe@cirad.fr>,
	Yixun Lan <dlan@kernel.org>, devicetree@vger.kernel.org,
	linux-can@vger.kernel.org, linux-kernel@vger.kernel.org,
	Vincent Mailhol <mailhol@kernel.org>, spacemit@lists.linux.dev,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH can-next v2 1/4] dt-bindings: can: flexcan: document the
 SpacemiT K1 controller
Message-ID: <179674973739.971613.4625315173391793960.robh@kernel.org>
References: <CH5PR19MB997156F41FAD95AC9CE2D38588AC4C2@CH5PR19MB997156.namprd19.prod.outlook.com>
 <CH5PR19MB9971564E2459E076181DE69D95AC4C2@CH5PR19MB997156.namprd19.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CH5PR19MB9971564E2459E076181DE69D95AC4C2@CH5PR19MB997156.namprd19.prod.outlook.com>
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 02 Dec 2026 22:57:19 +0800, Liu Changjie wrote:
> The APB clock controller on K1 gates the CAN0 register and protocol clocks
> independently. A nonzero clock-frequency makes flexcan_probe() skip both
> clock lookups, leaving the driver unable to enable either clock.
> 
> Require both clocks and the reset line for the K1 controller.
> 
> Signed-off-by: Liu Changjie <liucj1228@outlook.com>
> ---
>  .../devicetree/bindings/net/can/fsl,flexcan.yaml    | 21 ++++++++++++++++++++-
>  1 file changed, 20 insertions(+), 1 deletion(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
