Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1570B606A31A
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 10:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IedSRN81;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q+HLPi/o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ixPVPlNJqX75DS+zTjqtKmBVj2vr5uhOOdRbEYMQSzI=; b=IedSRN81weVrhezIa/jcWgQoLm
	M2tsUPINsLhOS4yvqLZn6KWekPXTiNmn98Ox2ZgxYl4sblZYpcIRX62imH6doFJm1D2OOPapcbM7e
	NjmiCWy5tXZMuCePGAXJpKG/zOzfvrPuRrKyLuFXIqiUW+HPnRyDyCYf7rNY6Bq5FrzrFT1QltXCl
	kixvCYLCtY0bgFrqHlXpYiHxQ8PQSzhTUx19IfTay4QrTY6DU/6/DfAn65zeGqGvA7XGZN64k+mq4
	cdftdQMyXeawwbSPeqrfB8mhGD0FygJniP8H1stqfrVbFOQydjf2toN+7vT5WjeF0yE/YDCoBTHCY
	k3LCVPBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfalH-00000007jQa-1ajW;
	Mon, 21 Dec 2026 10:36:59 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfalG-00000007jQP-0OyB
	for linux-riscv@lists.infradead.org;
	Mon, 21 Dec 2026 10:36:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3BF0460A77;
	Mon, 21 Dec 2026 10:36:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B5221F000D9;
	Mon, 21 Dec 2026 10:36:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849416;
	bh=8X408YEaQcvsSGIqsydW21DO7cgvQkZy71zQW6rnPj8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Q+HLPi/oi/elpr8GKAlMF6jr3HJ5ggLOTJzfkc5RoyzOKOfxpVFeKZgCKcufPhmJ2
	 vY3CGcK6dtYKI9Q8sXWDFfhKHKf4adAhcF6duTqxeBh/PiiQM0xgsDF1FdD/h8rR1S
	 98fMyiPt1fj3XfHaypawQrk3I41KTQ6OgVlEzdsX4X9MgH9u7gA8OKs+DnG4ig9nB4
	 Y7PRDE9wVy3rnGXbH/eFRAJlkfpConLahj1/XMxtJ3g+Ee2kBTnIkKjFCKtRFZRvrA
	 vHsObZsUwbpOqn6knYIYfVi27eCbLKkQ6eN8rLRyRIOb1G1MG6z2oMb2Z6rIjWs2n/
	 DAbHOk+GMKEeA==
Date: Mon, 21 Dec 2026 11:36:54 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yu-Chien Peter Lin <peter.lin@sifive.com>
Cc: devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	pjw@kernel.org, samuel.holland@sifive.com, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, jim.shu@sifive.com, zong.li@sifive.com, 
	greentime.hu@sifive.com, robin.randhawa@sifive.com, raymond.mao@riscstar.com, 
	anup@brainfault.org
Subject: Re: [PATCH] dt-bindings: access-controllers: Add SiFive WorldGuard
 Checker
Message-ID: <20261221-crazy-raven-of-gaiety-fabd6e@quoll>
References: <20261209104031.190581-1-peter.lin@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261209104031.190581-1-peter.lin@sifive.com>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 06:40:31PM +0800, Yu-Chien Peter Lin wrote:
> Add binding for the SiFive wgChecker, a programmable access controller
> integrated in the interconnect fabric of RISC-V Worlds-capable SoCs.
> 
> At this initial stage, the binding is designed for M-mode firmware
> to configure wgChecker partitions during platform initialization.
> Linux typically runs as an untrusted World and does not require a

"world", or is it some proper noun?

> wgChecker driver; instead, it operates within the constraints enforced
> by firmware-configured partitions.
> 
> wgChecker acts as an access-controllers provider, with consumers
> (protected devices) referencing it via the standard access-controllers
> phandle to declare their access requirements.

Yeah, but where is the user of this binding?

> 
> Link: https://github.com/riscvarchive/security/blob/main/papers/worldguard%20proposal.pdf
> Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
> ---
> Note: This patch is split from the RISC-V Worlds and SiFive WorldGuard DT
> bindings series v3 [1]. It is submitted separately so that the pending
> RV-Worlds ISA DT bindings do not block the review and integration of this
> SiFive wgChecker binding.
> 
> [1] https://lore.kernel.org/linux-devicetree/20260812122131.1534906-1-peter.lin@sifive.com/
> ---
>  .../access-controllers/sifive,wgchecker2.yaml | 178 ++++++++++++++++++
>  1 file changed, 178 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/access-controllers/sifive,wgchecker2.yaml
> 
> diff --git a/Documentation/devicetree/bindings/access-controllers/sifive,wgchecker2.yaml b/Documentation/devicetree/bindings/access-controllers/sifive,wgchecker2.yaml
> new file mode 100644
> index 000000000000..a43dc737bfeb
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/access-controllers/sifive,wgchecker2.yaml
> @@ -0,0 +1,178 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +# Copyright (C) 2026 SiFive, Inc.
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/access-controllers/sifive,wgchecker2.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: SiFive WorldGuard Checker
> +
> +maintainers:
> +  - Yu-Chien Peter Lin <peter.lin@sifive.com>
> +
> +description: |
> +  The RISC-V Worlds ISA extension defines World IDs (WIDs) as architectural
> +  identifiers that tag each system transaction with its originating context.
> +  System integrators assign WIDs to execution contexts such as privilege
> +  modes, trusted execution environments, or other isolation boundaries.
> +
> +  The SiFive WorldGuard Checker is a hardware firewall positioned in the
> +  system interconnect fabric. It supports up to 32 WIDs and inspects every
> +  transaction, evaluating the WID against access control policies encoded
> +  in checker slots for each protected resource. Transactions from
> +  unauthorized WIDs are blocked and reported as bus errors, interrupts, or
> +  both.
> +
> +  This enables spatial partitioning of memory regions and memory-mapped
> +  devices across execution contexts. Different address ranges can enforce
> +  distinct policies, allowing isolated workloads to coexist with
> +  hardware-enforced protection.
> +
> +  The wgChecker acts as an access-controller provider as defined in the
> +  access-controllers framework. Protected devices are consumers that
> +  declare their access policy via the access-controllers property.
> +
> +allOf:
> +  - $ref: /schemas/access-controllers/access-controllers.yaml#
> +
> +properties:
> +  compatible:
> +    items:
> +      - enum:
> +          - qemu,wgchecker2
> +      - const: sifive,wgchecker2

Why isn't this SoC specific? And why QEMU implementation is compatible
with sifive, not generic riscv one?

> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +    description:
> +      Interrupt line asserted when a WID access violation is detected and
> +      interrupt reporting is enabled in the slot configuration (IR or IW
> +      bits set).
> +
> +  "#access-controller-cells":
> +    const: 1
> +    description:
> +      Specifies the partition identifier to reference a partition child
> +      node that defines the access control region, WID permissions, and
> +      access failure configuration. The special ID 0xFFFFFFFF indicates
> +      that the consumer is not associated with any partition. No partition
> +      applies to it and no access is granted.
> +
> +  "#address-cells":
> +    const: 1
> +
> +  "#size-cells":
> +    const: 0
> +
> +patternProperties:
> +  "^partition@[0-9a-f]+$":
> +    type: object
> +    additionalProperties: false
> +
> +    properties:
> +      reg:
> +        maximum: 0xFFFFFFFE
> +        description:
> +          Partition identifier. Must be unique within the wgChecker node.
> +          The value 0xFFFFFFFF is reserved and must not be used.
> +
> +      sifive,wg-region:
> +        $ref: /schemas/types.yaml#/definitions/uint32-array
> +        description:
> +          Protected memory region encoded as a base address and size.

Memory region of what?

> +        items:
> +          - description: Upper 32 bits of the base address
> +          - description: Lower 32 bits of the base address
> +          - description: Upper 32 bits of the region size
> +          - description: Lower 32 bits of the region size
> +
> +      sifive,slot-permissions:
> +        $ref: /schemas/types.yaml#/definitions/uint64
> +        description: |
> +          64-bit WID permission bitmap. Each WID N uses two consecutive bits:
> +            - bit[2*N]  : Read  permission for WID N
> +            - bit[2*N+1]: Write permission for WID N
> +          Set bits grant access.
> +
> +      sifive,slot-config:
> +        $ref: /schemas/types.yaml#/definitions/uint32
> +        maximum: 0x1F

All numbers are lowercase hex

> +        description: |
> +          Access failure configuration flags for this slot:
> +            bit[0] (ER): report read  violations as bus errors
> +            bit[1] (EW): report write violations as bus errors
> +            bit[2] (IR): report read  violations via interrupt
> +            bit[3] (IW): report write violations via interrupt
> +            bit[4] (L) : lock this slot against further modification
> +          Bits[5:31] are reserved and must be zero.

How binding can have reserved bits? For what and why would we even want
to reserve something? Looks like you just put here hardware register
stuff.

Best regards,
Krzysztof


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
