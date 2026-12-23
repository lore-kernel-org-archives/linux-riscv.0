Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A55606A31A
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 08:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P3/h5CAx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jD9oDCH6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1JDwzYFF4LW3hfq/ZqgYA+/cJbtZfLYECIuYqKG6tgg=; b=P3/h5CAxbCy09vLFkaTa0WIeMo
	nvAIRfmJdxRbyVu65Pzha2MMNkSHSWZNefkEwtaGTPq32qakxQs0J4QXSPgvlofvDYFx5eZUQjA9K
	7T6XNOhqu0+kDALlNn2sMtcm1UnAw1CwUAAASuN02ExyZJB0JCCqK4Q4bZqt+f0uKgiFFB9yC+7x7
	O9B5c2LY9nUlLVmOxAIOvuMQWmETSNO1OZRkG6Qo7aE3Dgxpz7gVhiaCMrhzm+hb+skUJ4ZlZSuUy
	U5bbwBEmTEoSCthnH2TmyxpPiND395oWRfkR9uDgf8RTD4IGg1BEsssUl35a/JZk0kYAnRuvdfi+W
	LTfNHppg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgI0x-0000000CplL-3xCJ;
	Wed, 23 Dec 2026 08:48:03 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgI0v-0000000CplF-3XLy
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 08:48:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 12DA860D67;
	Wed, 23 Dec 2026 08:48:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 322351F000D9;
	Wed, 23 Dec 2026 08:47:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798015680;
	bh=eY8RaW17Mo4rk96QXrBo4RlSH1SZDheawaedo02NjMU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jD9oDCH6FqXv7HLG15k031yeW8zSAwUpf2HplORWdSYHhbf48NrIPGO3BzNojloM6
	 HEUYSwa+NkItQOJmpaDX1KKP8nQyXQBnIj7Tqv6tdHHRMPE0XeaRUAyJqhKaFxObby
	 wySSYe7YjeOw3IARPdTUjoldnuis/khu7miQ6jU+iQknNatIvT09nPIF7kQgHD6Ic2
	 FG8+JzJ306FtQrNyHev3dIf8YOROB+D2yk6YvGcGQXH3z6j+sMM4GxxUxkcOUOHxDh
	 FQY/jgGicflmasNFhuiW5YUaX+nTRodqBVFcAf06UiI7d7vCstm5DYSDn60eJfnKQs
	 4tFlU7jJwqmxA==
Date: Wed, 23 Dec 2026 09:47:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Shravan Chippa <shravan.chippa@microchip.com>
Cc: Valentina Fernandez <valentina.fernandezalanis@microchip.com>, 
	Rob Herring <robh@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
	Conor Dooley <conor.dooley@microchip.com>, Alexandre Ghiti <alex@ghiti.fr>, devicetree@vger.kernel.org, 
	Albert Ou <aou@eecs.berkeley.edu>, linux-riscv@lists.infradead.org, 
	Palmer Dabbelt <palmer@dabbelt.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Daire McNamara <daire.mcnamara@microchip.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: riscv: microchip: document Motor
 Control Kit
Message-ID: <20261223-skinny-golden-leopard-dcfb12@quoll>
References: <20261221060409.1448973-1-shravan.chippa@microchip.com>
 <20261221060409.1448973-2-shravan.chippa@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261221060409.1448973-2-shravan.chippa@microchip.com>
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 21 Dec 2026 11:34:08 +0530, Shravan Chippa wrote:
> Document the PolarFire SoC Motor Control Kit base board (RTL v2601)
> with the "microchip,mpfs-motor-control-kit-base-rtl-v2601" compatible,
> built on the MPFS095 SoM ("microchip,mpfs095-som").
> 
> Signed-off-by: Shravan Chippa <shravan.chippa@microchip.com>
> ---
>  Documentation/devicetree/bindings/riscv/microchip.yaml | 6 ++++++
>  1 file changed, 6 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
