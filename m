Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 322E2606A33F
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 07:06:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o+c3TVN+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FwUlzGVe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ehFaKAWF+vMrsrsAGcT5z8jEQmdtwHYlNyhclQaXWNI=; b=o+c3TVN+t7rdJZpMX62kaRg4sy
	yGpqY2/cFm+GEExdeRKFPw4K7LE4AOBZU/si3OD3vYIXYv8bKevLGmU3F1R7I3Wpu56PaTJW46kaB
	oVGrs5h9SZQslmyHuiiK3U+V69OH9FwyPrYdss5TJ/V7h0mp0v7Ib48115e+IeOe8aH5BqhP38tXb
	CVpJoKLvgcrgDtXf1pj6CpcERKv1+U+9yqSwziyU6mwkUEcgG7FXYQBeadSJGQ+M9MMmRzQ24Fk9R
	KKcHtAc5skYbt84kQrpNGxCwQLvMEk2lGYX08lRtKqM6BQFbVQOoGRlsTdg+vLC2dgUlQHC+yS6hU
	sr3Vlutw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMby-00000009lgH-2V59;
	Tue, 15 Dec 2026 07:06:10 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMbx-00000009lg9-2u7M
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 07:06:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 258C541A44;
	Tue, 15 Dec 2026 07:06:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B83A91F00936;
	Tue, 15 Dec 2026 07:06:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797318369;
	bh=bW9CsK+O6+Adf1APThm+jOteIOJRnHpIYsup3THnSQM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FwUlzGVe9Z6+Ga0vTn6JCLBG/9EQB/byKPvh3htRwAxFKc98ZC69zjltroLGHm6SA
	 DKdGtuYnl019EXJH8/BYsaGwrgLJ5daRslH130T8ds2YXdUkkU41eGFONVqw+pcCdl
	 +BqXL+BImBZXMNrho8wx/YqG/BX+nkgw/tZ+labh2gUrNwyphiujC/01UVdJCv88v5
	 dHDM3yfbiFmRhUbyIY0AVHHF0Asn5WSsyJzNh85PoAUqMuBDQbFobqoq+Oa7ovPdhx
	 AG/rqN/ppULEQaHrMKADi5FiV9zsOqZ1jYv4lI1kGGXV2Qb/j+1cd5VFzRQH44Z6U0
	 eBWNv46C5sS6A==
Date: Mon, 14 Dec 2026 23:06:07 -0800
From: Drew Fustini <fustini@kernel.org>
To: "lianfeng.ouyang" <lianfeng.ouyang@starfivetech.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	linux-edac@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org
Subject: Re: [PATCH v2 1/2] dt-bindings: edac: Add RISC-V RERI error bank
Message-ID: <ayDm34BWgoYMiDqv@thelio>
References: <20261214073629.3042-1-lianfeng.ouyang@starfivetech.com>
 <20261214073629.3042-2-lianfeng.ouyang@starfivetech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261214073629.3042-2-lianfeng.ouyang@starfivetech.com>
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 03:36:28PM +0800, lianfeng.ouyang wrote:
> From: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
> 
> Add a binding for the error banks that implement the RISC-V RAS
> Error-record Register Interface (RERI). An error bank logs the errors
> detected by a hardware component in its error records, and signals them
> with a high-priority and a low-priority RAS signal. Each error source of
> the component is wired to one error record of the bank.
> 
> The RERI registers do not tell which error source a record belongs to.
> Describe the component with the standard "label" property and the error
> sources with "riscv,record-names", one name per record, so that an error
> can be attributed to the hardware that reported it.
> 
> The first user is the StarFive JHB100 SoC, which collects the SRAM ECC
> and datapath parity errors of its partitions in RERI error banks. Its
> error banks are clocked and reset by the Peripheral-1 clock and reset
> generator. They do not record errors while the clock is gated or the
> reset is asserted, and asserting the reset clears the error records.
> 
> Signed-off-by: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
> 
> ---
> Changes in v2:
> - Make it a common binding for RERI error banks: rename it to
>   riscv,reri.yaml, add the "riscv,reri" fallback compatible and rename
>   "starfive,record-names" to "riscv,record-names" (Drew)

Thanks for making this a common binding.

> - Add the clocks and resets properties, required for the JHB100
>   (Sashiko)
> ---
>  .../devicetree/bindings/edac/riscv,reri.yaml  | 96 +++++++++++++++++++
>  1 file changed, 96 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/edac/riscv,reri.yaml
[..]
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - interrupt-names

This requires both interrupts for every error bank, but RERI does not
say how the RAS signals are wired. I think interrupts and
interrupt-names should only be required for the JHB100.

> +  - label
> +  - riscv,record-names
> +
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: starfive,jhb100-reri
> +    then:
> +      required:
> +        - clocks
> +        - resets

Add the interrupt properties here.

> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/starfive,jhb100-crg.h>
> +    #include <dt-bindings/reset/starfive,jhb100-crg.h>
> +
> +    reri@130e0000 {

The node name should be generic so I think edac@ would be better.

Thanks,
Drew

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
