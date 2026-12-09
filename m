Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F0A606A31D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 08:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NOhMGltX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAQ3xjTk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BZIMmtpxA51PxwMvaOVU35cLW5L3ljQNK/kQ87Ybb+M=; b=NOhMGltX+lfB9im+Qqp8gXaZRw
	G/Ix4coyq8MTOutzUixK92tARxgWjSVcac3oJJAOBQpc5Fk/c/V+hiw/LoAg+h3L2lmTY7ZxDscIY
	ZhEs3RG69lbJOZ7jDGBtH2wWt4aZ+Kc68TGTE5APAQWIJqGh4LAJLafV4E8DyE1afA/pdMJhurlNp
	t14FPKdMDM5HaJIuiWNnyjcBBZtqDzKrfbLN2FeEN+z9CAvl1tOZMviBtNuH+5b10w6rXrsqaFvhU
	50KWBw0X22ScomH2WFxi63y5wd8MxuVqD0jf4RSN/U82dbMVVnDHNoSZu4jpCJsebs7LwUug4Dria
	ivluER9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDR5-0000000BIiU-1Yo3;
	Wed, 09 Dec 2026 08:54:06 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDR3-0000000BIi9-03mk
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 08:54:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 97FF7400DE;
	Wed,  9 Dec 2026 08:54:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 807A61F0092B;
	Wed,  9 Dec 2026 08:53:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796806440;
	bh=ji63GNsDnaxXvrczDlt7m/2GvJRfjkpByXHBBY2f9xE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GAQ3xjTkCE78JblSY3aFEU40wZRyElPw39lKEK1AlYYVwyvTPP86qnEDcEBeLt0Dq
	 ObCyGp6UKGsxHCVxAM5fwttTzOuHEGPXZG17nq7g+CgICGdbPKo4rBR5nHk7BP0RLS
	 1W7pQf6mz5Giv/6TqBFT4stsVwbu/6WZCVjiaCpcm4q4+0k/+y5iTBucV92VDoYb9r
	 ga2ffHCOIsaO4pJ43k2w5wTGR1qACbZUOHEFfuemL/YQ835vw0TuAImWB1eloEbeSP
	 53CKvOymJ52SoeGHXCKOe0Yt+BQRJvD+57Zz4tWPOqKEUW2UEFRk/8wFmMf/LgXurC
	 ZNGD4Qvz0zbpA==
Date: Wed, 9 Dec 2026 09:53:56 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Wang Yang <yang.wang@deepcomputing.io>
Cc: linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev
Subject: Re: [PATCH v2 06/13] dt-bindings: bus: Add SpacemiT K3 Intel eSPI
 controller
Message-ID: <20261209-green-crane-of-music-3cefcb@quoll>
References: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
 <20261204042112.2985112-7-yang.wang@deepcomputing.io>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261204042112.2985112-7-yang.wang@deepcomputing.io>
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

On Fri, Dec 04, 2026 at 12:21:04PM +0800, Wang Yang wrote:
> Describe the Intel eSPI protocol replacing LPC and its CPU-accessible
> peripheral window. Reference the already-added K3 EC schema from

Same comments

> the first commit. Use vendor properties and frequency units in Hz.

Pointless sentence.

> 
> Prepared with OpenAI Codex assistance.

Same comments

> 
> Signed-off-by: Wang Yang <yang.wang@deepcomputing.io>
> ---
>  .../bindings/bus/spacemit,k3-espi.yaml        | 149 ++++++++++++++++++
>  1 file changed, 149 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/bus/spacemit,k3-espi.yaml
> 
> diff --git a/Documentation/devicetree/bindings/bus/spacemit,k3-espi.yaml b/Documentation/devicetree/bindings/bus/spacemit,k3-espi.yaml
> new file mode 100644
> index 000000000000..4bd13cc33c90
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/bus/spacemit,k3-espi.yaml
> @@ -0,0 +1,149 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/bus/spacemit,k3-espi.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: SpacemiT K3 eSPI controller
> +
> +maintainers:
> +  - Yixun Lan <dlan@kernel.org>
> +
> +description: |
> +  The K3 controller implements the Intel Enhanced Serial Peripheral Interface
> +  (eSPI), which replaces LPC. This is a different protocol from the ordinary
> +  SPI bus implemented by the Freescale/NXP controller called eSPI.

But isn't this still SPI?

> +
> +  The controller connects the application processor to an embedded controller.
> +  It exposes a CPU-accessible peripheral-channel window, translated by ranges.
> +  EC clients access command, response and memory-map registers through this
> +  window. The controller manages clocks, resets, channel negotiation and link
> +  recovery after an EC reboot.
> +
> +properties:
> +  compatible:
> +    const: spacemit,k3-espi
> +
> +  reg:
> +    maxItems: 1
> +
> +  '#address-cells':
> +    const: 1
> +
> +  '#size-cells':
> +    const: 1
> +
> +  ranges:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: Serial clock source
> +      - description: Serial clock
> +      - description: Bus clock
> +
> +  clock-names:
> +    items:
> +      - const: sclk_src
> +      - const: sclk
> +      - const: mclk
> +
> +  resets:
> +    items:
> +      - description: Bus reset
> +      - description: Serial clock reset
> +
> +  spacemit,pr-mem-base1:
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    description: Base address programmed into the controller's second peripheral-channel memory base register.
> +
> +  max-frequency:
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    description: Maximum eSPI serial clock frequency in Hz.

You just said in commit msg that in "hz"?

> +    enum: [20000000, 25000000, 33333333, 50000000, 66666666]
> +    default: 20000000
> +
> +  spacemit,io-mode:
> +    $ref: /schemas/types.yaml#/definitions/string
> +    description: Requested number of eSPI data lines.
> +    enum: [single, dual, quad]
> +    default: single
> +
> +  spacemit,alert-mode:
> +    $ref: /schemas/types.yaml#/definitions/string
> +    description: Use the shared IO1 line or the dedicated alert pin.
> +    enum: [io1, pin]
> +    default: io1
> +
> +  spacemit,alert-type:
> +    $ref: /schemas/types.yaml#/definitions/string
> +    description: Electrical mode of the dedicated alert pin.
> +    enum: [open-drain, push-pull]
> +    default: open-drain
> +
> +  spacemit,watchdog-timeout:

No, you do not get custom properties reimplementing common ones. Anyway,
why all this is not implied by the compatible?

Best regards,
Krzysztof


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
