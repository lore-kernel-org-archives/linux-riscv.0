Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60795606A31D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 07:25:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y1IvBkGM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WYGZgjuQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lkIZvUlZbYFrjDEUoAm3+4b3pt1VlwDPeO2+0lMGrvg=; b=y1IvBkGMH0bLqNKu7pX/X2D/bH
	GJhfO2sUnpHiuA+RazaEeCG72xxTU5AhHiEWdc27VirRblsCdULucs3p72q2zKcqe/3lITCQaoVLf
	YJYUiPJ7frKzHxQMn3RIT+VfLaweQqz5nFoCiXPcv1eBAHwYRQE+Zd8HUvYdsEyg4VtBJIdsW9/jd
	q/JU6ky1NRbLMkNk6WDBG9gOJPRKHr2ye2OdPHXZdkmVb0C2uxzAEo1eRGI2Se7DSS8TylZMqae63
	Ta31qseppPrrwbtxX7hzECHylegMHMjGnbjndXbHfB7xu03tl3KQCgicoYQ8inNxbb4YVH3r/B/F5
	rsU1uLaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbC3J-0000000B4Gw-2C1N;
	Wed, 09 Dec 2026 07:25:25 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbC3A-0000000B4F6-36af
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 07:25:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3F2034383E;
	Wed,  9 Dec 2026 07:25:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D66371F00936;
	Wed,  9 Dec 2026 07:25:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796801116;
	bh=PJC4GCp6betXN/YkibsPuhoHTzaItC7kXhBcfSP+bHA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WYGZgjuQHE0b2G7Ajv8nsmv4TsFzNHaeJbgVpZwCYHwFZBtHRSNs6NBST4CyGmIT/
	 JqHYvsJL8fo7/fkMy5kQF82vCeVqJshA9ThOjNLCAW7cto6WnCq6TENe592aLjwi5Y
	 t1oka4KThPwFPj0BQ5Z/4NxXnEG1Bu1cZWV1d3pwb+DbplMkWzOBiFQwvIjMqGwliN
	 pY9A7PCPMt75429dK1vu2Bf42czPRWXHszyN7xSu3RLJeAbtZsbDYT5jwkCvXe3sMw
	 fWECP6EBvMVsUAldtCRDHreI4ZPAkMZMfdpjuwwGlgG1rmLG0xujghvQymQ8Kp6TaN
	 Y5fMMElnYpdKQ==
Date: Tue, 8 Dec 2026 23:25:14 -0800
From: Drew Fustini <fustini@kernel.org>
To: "lianfeng.ouyang" <lianfeng.ouyang@starfivetech.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	linux-edac@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org
Subject: Re: [PATCH 1/2] dt-bindings: edac: Add StarFive JHB100 RERI error
 bank
Message-ID: <axkCWvAIbAinduVg@thelio>
References: <20261208083558.2658-1-lianfeng.ouyang@starfivetech.com>
 <20261208083558.2658-2-lianfeng.ouyang@starfivetech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261208083558.2658-2-lianfeng.ouyang@starfivetech.com>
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

On Tue, Dec 08, 2026 at 04:35:57PM +0800, lianfeng.ouyang wrote:
> From: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
> 
> The StarFive JHB100 SoC collects the SRAM ECC and datapath parity errors
> of a partition in an error bank that implements the RISC-V RAS
> Error-record Register Interface (RERI). Each error source of the
> partition is wired to one error record of the bank, and each bank drives
> a high-priority and a low-priority RAS signal.
> 
> The RERI registers do not tell which error source a record belongs to.
> Describe the partition with the standard "label" property and the error
> sources with "starfive,record-names", one name per record, so that an
> error can be attributed to the hardware that reported it.

Thanks for sending this series. I think this should be a common binding
that can be used by other SoCs with RERI error banks.

> Signed-off-by: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
> ---
>  .../bindings/edac/starfive,jhb100-reri.yaml   | 68 +++++++++++++++++++
>  1 file changed, 68 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/edac/starfive,jhb100-reri.yaml
> 
> diff --git a/Documentation/devicetree/bindings/edac/starfive,jhb100-reri.yaml b/Documentation/devicetree/bindings/edac/starfive,jhb100-reri.yaml
> new file mode 100644
> index 000000000000..1f73cf1d0338
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/edac/starfive,jhb100-reri.yaml

I think riscv,reri.yaml would be better.

> @@ -0,0 +1,68 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/edac/starfive,jhb100-reri.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: StarFive JHB100 RERI Error Bank
> +
> +maintainers:
> +  - Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
> +
> +description:
> +  The StarFive JHB100 SoC collects the SRAM ECC and datapath parity errors of
> +  a partition in an error bank that implements the RISC-V RAS Error-record
> +  Register Interface (RERI). Each error source of the partition is wired to
> +  one error record of the bank.
> +
> +properties:
> +  compatible:
> +    const: starfive,jhb100-reri

A generic compatible with an soc compatible in front of it would be
better, like riscv,iommu.yaml and riscv,aplic.yaml. For example:

  compatible:
    items:
      - enum:
          - starfive,jhb100-reri
      - const: riscv,reri

> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    items:
> +      - description: High-priority RAS signal
> +      - description: Low-priority RAS signal
> +
> +  interrupt-names:
> +    items:
> +      - const: hp
> +      - const: lp
> +
> +  label:
> +    description: Name of the partition the error bank belongs to.
> +
> +  starfive,record-names:
> +    $ref: /schemas/types.yaml#/definitions/string-array
> +    minItems: 1
> +    maxItems: 63
> +    description:
> +      Names of the error sources that are wired to the error records, one
> +      for each error record the bank implements, starting with record 0.

This could be a common property since all RERI error banks would need
it.

Is there anything in the JHB100 error banks that differs from the RERI
spec?

The driver could match the generic compatible since it looks like it
would work for any RERI error bank.

Thanks,
Drew

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
