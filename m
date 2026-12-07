Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A9F7606A31D
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 04:12:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4vBPFJTn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BV12l9jd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WS8dfUZUMI0BtFl3GuLomMEf6hXsejWmIPbj1T2Utdg=; b=4vBPFJTncwmT1ttQ8nsO93Usod
	iHlyfigzpnYFRAnuK0ob+3LHSevGa95haeizqNYuMMWWrKJwlNrhVPJiheIllvMI9V38QZXHVzzkx
	3ER9fIwQFHrRSnL5CqjLsDe7FrlnW60ELNU/jWxFmWSkkBaRyUasLfvSRIGIEMDIfK5LiuR82Tm+/
	DedE0aHmKUgJTqSZ7Qr5NzQJKHmMQeX7RZPijXPrHIrjAx1RvoUKej4OfDyDveyKhn5zhRuK+aNP8
	HP/P+/Ai4k5tvRseIsmvSwxFxGU8IkIMmoS9zzv2BAPbYD7Wl9t661glx/QO31/SksZbR6iT4g3G4
	UXADaoNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQ5o-00000004Zin-1Shw;
	Mon, 07 Dec 2026 04:12:48 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQ5n-00000004Zif-3b1D
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 04:12:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1BEC144805;
	Mon,  7 Dec 2026 04:12:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21A991F00936;
	Mon,  7 Dec 2026 04:12:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796616767;
	bh=iAZGDqeXQ7kkoXvhS0+fvXwaAZH8QENZoLhn1EqElkE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BV12l9jd35IHjI6aPj+IhiU6lu+hX0Niqn8xrUbg4erYS1PZCRK1hwF/4n5cqrYUe
	 be8lNCiL3anjo69OiB0nYP18aDgT0v41hMUV1CHFIY4j3rx1/p5L4W7Xbs+Uqlou/N
	 JAQ5/U7KwV7DoX2TAL6nTSKlfexQPXE77NuT5Y8h0j+RaUl1fJ2hTR1pYpECL52Okd
	 7uc8iB133g2BvNe0RnVJM403BFXpv2nHN4kbS880JkAwIfUKVk9tHCiPHYJdRxJTpv
	 pIM13IZ2+mBDpWhAv+TuzKozTArecXcZzoOWVZrohvt+06cOxF2xEyLaJUgOj2hU5/
	 zW8FjJwUPIOHA==
Date: Mon, 7 Dec 2026 05:12:43 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Subject: Re: [PATCH v5 1/5] dt-bindings: timer: Add SpacemiT K1 timer
Message-ID: <20261207-excellent-lovely-rook-dad16c@quoll>
References: <20261204-spacemit-soc-timer-v5-0-c863b6ffc645@linux.spacemit.com>
 <20261204-spacemit-soc-timer-v5-1-c863b6ffc645@linux.spacemit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261204-spacemit-soc-timer-v5-1-c863b6ffc645@linux.spacemit.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, devicetree@vger.kernel.org, Daniel Lezcano <daniel.lezcano@kernel.org>, linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, Palmer Dabbelt <palmer@dabbelt.com>, Thomas Gleixner <tglx@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, Yixun Lan <dlan@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, spacemit@lists.linux.dev, Paul Walmsley <pjw@kernel.org>, Iker Pedrosa <ikerpedrosam@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 06:01:31AM +0000, Troy Mitchell wrote:
> +  reg:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: Functional clock
> +      - description: APB bus clock
> +
> +  clock-names:
> +    items:
> +      - const: func
> +      - const: bus
> +
> +  interrupts:
> +    minItems: 1

Either your DTS is incomplete or commit msg misses explanation why this
is flexible.

> +    items:
> +      - description: Counter 0 interrupt
> +      - description: Counter 1 interrupt
> +      - description: Counter 2 interrupt
> +
> +  resets:
> +    maxItems: 1

Best regards,
Krzysztof


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
