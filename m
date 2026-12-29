Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA14606A31F
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 09:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vrswy8p0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=geJ5AX8B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YbQbiGtj/qV4pWtUOLgROshA1GomFTGrqORhVis5eJU=; b=Vrswy8p0OXox0ZzQ+syh/WcLo3
	cXpByh7Tml4p6AmFQvP82asf7qe5MhUCssZJtlQHw0nJuzJPZmIz6pK9X8KthgC4kmPpMHl9CpUbL
	7QrbsLovKCmgxtYw1X2A/GcFSw0ZC4GWZhU3c4mLOecghTmVh5iakYidvuXUNiAVqBL+yKeFlBfvk
	34LRrVGDwbRvLiBrbExuoSBvutn+f7vUjDylc16zl8K5WtggoiKjzkk3BTbrKxk8lzxCtDybStBrL
	TbYZ4mnPKJpWZ79H5Eo8GgEi0QgCh3dGotAcFcEbCKT/CNF2lGl5T4z4a7oB0YNHTnl+6pqI6Dsg8
	ZcVnQpeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTMW-00000003hqm-17Gy;
	Tue, 29 Dec 2026 09:19:20 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTMU-00000003hqJ-3bCo;
	Tue, 29 Dec 2026 09:19:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1FEB460D9D;
	Tue, 29 Dec 2026 09:19:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E4B41F000D9;
	Tue, 29 Dec 2026 09:19:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798535957;
	bh=6w754YiSxGTf5FNROw5VO8QWaBYcXIE98tvHzOgY+Mk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=geJ5AX8BYm21Llxfy/DnypzKhwwOgQYm+vkeC4As7twO1W/NFvtd/7OcS+1vN/Kqi
	 cHjNyaQSSfg8B/ZFMASZkT95Y2mFnYA+DLH5B5tJbBJMOEqNUYmmfbk/pjZr+QQgAh
	 mvUMpiZkdicAb+PaPgN6t7Pjuom/XjFcpx3Owd04+j9F7aY3Em0GUThM/4aAjchKKL
	 YCdp+I84/jvnFufYSlKPasGj5Y1+RMreFfhyvafe5jdfM2EKrMXqZ0/VqUZAzZlf5E
	 5uc6ERVzblNlj2Tn8w7xWsTczzLrvMeGBW2uIGgcD45UFpG420tK9bdACy7QCuslmg
	 3gN0DhNLF6xEw==
Date: Tue, 29 Dec 2026 10:19:13 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Iker Pedrosa <ipedrosa@redhat.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Inochi Amaoto <inochiama@gmail.com>, 
	Junzhong Pan <junzhong.pan@spacemit.com>, Chunyan Zhang <chunyan.zhang@linux.spacemit.com>, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/5] dt-bindings: phy: add spacemit,k3-usb3-phy binding
Message-ID: <20261229-curvy-fervent-quail-bded4a@quoll>
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-1-afedf9d632da@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261228-usb3-phy-driver-v1-1-afedf9d632da@redhat.com>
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
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 03:23:12PM +0100, Iker Pedrosa wrote:
> +  orientation-switch:
> +    type: boolean
> +    description:
> +      Flag the PHY as handler of USB Type-C orientation switching for
> +      a Type-C connector described by a graph. When set, the driver
> +      registers with the Type-C switch class.
> +
> +  ports:
> +    $ref: /schemas/graph.yaml#/properties/ports
> +    maxItems: 1

You cannot redefine core properties.

> +    properties:
> +      port@0:
> +        $ref: /schemas/graph.yaml#/properties/port
> +        description: Output endpoint to the USB Type-C connector
> +
> +  pinctrl-0: true
> +
> +  pinctrl-names: true

Drop both, why do you need them here?

> +
> +required:
> +  - compatible
> +  - reg
> +  - "#phy-cells"
> +  - spacemit,apb-spare
> +  - spacemit,apmu

Best regards,
Krzysztof


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
