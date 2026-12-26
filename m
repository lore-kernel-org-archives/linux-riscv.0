Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB61606A31A
	for <linux-riscv@archiver.kernel.org>; Sat, 26 Dec 2026 20:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g8s9KvRJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iYGkEaFX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qPQLdXVrLC4YgpZJf7gPQOxVAtispXRiKWSltlKADO0=; b=g8s9KvRJZ8+IOuyhzz31IQF7TW
	sswMAUCuxBSr7oqyLpwDgFVxnd+VezWIOikQS3yINsdMCyGhfybbecWO6TVuhzI5PygVAF2pMYoHI
	bARrIg74KYE7BkBBZVZSxHJOXY43BmqmserXKkWD4SmmVB8Fl1GOfvCqPqGlc2g6Sf8KaZYHIyrqO
	ieLzogL7b2Q2dUsHB00uccHeGQBQQf9o2NlBZxpi7gJFdHVbFYqCS22oTUnVBM13jYMnnF3sxz88G
	cbOWZwKyf78q3ht5jLh8wDod55Kszpz0fRRKfI+1PoB3FjRakV9HTvCkA2nID7kHMEsPKMw3ISFMk
	AwsPCHXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYWG-00000000C0S-32a0;
	Sat, 26 Dec 2026 20:37:36 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYWF-00000000C0M-1sXz
	for linux-riscv@lists.infradead.org;
	Sat, 26 Dec 2026 20:37:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7816343C70;
	Sat, 26 Dec 2026 20:37:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 249DA1F000D9;
	Sat, 26 Dec 2026 20:37:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798317454;
	bh=9WhJiRABJVg5YiVC6BX6BJjJEZ5w4easez+qNCvNrjQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iYGkEaFXoiFjMuQEdjMxvT1ZCazoRuS+REXtgWETisk4Ztc4VhqoETD150r9xr5R5
	 Ua0qOqbmzFsCC1/ugAJLoGyugPfX5LT0cV2mC3owiysy9vU4TXChKizUL+RdmoGHlG
	 tGD5+F38RErSmOPcmw/kNYIkbjwqRWk8xLOZn+5v4kJQqyo9BhdM1ZQ56ehUCmOj7G
	 evTH8nR4n67c7F1+Kv2gn2HUi5nYcDpsAtRZlmgPgDx8YTeklI80YBKRNkriH/lpgY
	 ku+fWQVFJQAxaCRt8ViLrgntBTQdZVOmwVsGDl7RRxaXYILgYRj5hjXE/0qvQWSqEC
	 ctHZ1Tzn5f04g==
Date: Sat, 26 Dec 2026 12:37:32 -0800
From: Drew Fustini <fustini@kernel.org>
To: "lianfeng.ouyang" <lianfeng.ouyang@starfivetech.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	linux-edac@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org
Subject: Re: [PATCH v3 1/2] dt-bindings: edac: Add RISC-V RERI error bank
Message-ID: <azAljBndl9mbvFTk@thelio>
References: <20261222122507.3572-1-lianfeng.ouyang@starfivetech.com>
 <20261222122507.3572-2-lianfeng.ouyang@starfivetech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261222122507.3572-2-lianfeng.ouyang@starfivetech.com>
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 08:25:06PM +0800, lianfeng.ouyang wrote:
> From: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
> 
> Add a binding for the error banks that implement the RISC-V RAS
> Error-record Register Interface (RERI). An error bank logs the errors
> detected by a hardware component in its error records, and can signal
> them with a high-priority and a low-priority RAS signal. Each error
> source of the component is wired to one error record of the bank.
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
> RERI does not specify how the RAS signals are wired, so only require the
> interrupts for the JHB100, which wires both signals of its error banks
> to interrupt controllers.
> 
> Signed-off-by: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
> ---
> Changes in v3:
> - Only require interrupts and interrupt-names for the JHB100, RERI does
>   not specify how the RAS signals are wired, and use edac as the node
>   name in the example (Drew)

Thanks for making these changes.

[..]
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
> +        - interrupts
> +        - interrupt-names

sashiko reported that this rejects interrupts-extended but that is not a
problem. dt_binding_check passes for me with dtschema 2026.9.

Reviewed-by: Drew Fustini <fustini@kernel.org>

Drew

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
