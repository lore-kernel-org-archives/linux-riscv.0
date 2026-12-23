Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D24606A687
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 10:01:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T1MeSEur;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UZ3GyesK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oEY5pUiw5WG0FdJvgdk7fdipOaUXp/kwJwM3suVY5RM=; b=T1MeSEurw8NL/MzfIbns9cEIaf
	NfMWCse3GjAcAOHkyqqlxcDO3y63mmw15BBXC1k7T/mFaqa1zNZK3KtWiztC0JpYdVcWeq+QyR0ns
	5oMmL51V4M+L1zS56l2M1DRktlXYQovaXK7KGqVdNErzbRYKCtka2zuXLGdnt3YWSikvUhg4JRpi3
	TaQ7vlrJiRqLZrolW+1xzG1kXLn/qL37JwBnYnfuwYhcZyJKoA4fWKx8mFEvCIIiPo54LYk/ajfMa
	tk8QYinsSh0lUg/cDtrAEGj2EKunwdqd4dywTCuOdjpFIlJkGPzA+0hoNkifevx+NUNyqC+T2wkfa
	N7CwM28Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJ9I-0000000CwQb-3Rlg;
	Wed, 23 Dec 2026 10:00:46 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJ9H-0000000CwQG-0v1v
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 10:00:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3B1CE6122C;
	Wed, 23 Dec 2026 10:00:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D22D1F000DA;
	Wed, 23 Dec 2026 10:00:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798020041;
	bh=4dVVp/bNcAxY4vaoDeZpRe9DZ8jwp7AMbTNDP5Xes+I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UZ3GyesKZeKmw091GBMffKBFZWQWZED3qArrwr701ULBcXe8w99W+r4qMXt0nxtbh
	 gkRzsJWhRZTAgT7wDAUGDt7WGZAS+gClChpMSgXdPOVFQw4tBRfRHobIVxaCdNvv2F
	 DtGJWWDh9WfWXsBp6HDsnqdLde4kmx6UZTi5RceVYmIX/vMTHLQ9Q4LTfF5rVZElBj
	 oKrlcpD9lxAfxhj6i5yvFyi4RyP1IAGPEOh8WiVXpskvEA2fE9pb1W6fl3alGvFCEJ
	 LO+27hh520NIK/IOR4SyqoWbEB6hPxUFlndCL9mHnGrv7jYDQS7pug+pKiqN/hp4R/
	 2S2zLPTXozWkQ==
Date: Wed, 23 Dec 2026 11:00:39 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: "lianfeng.ouyang" <lianfeng.ouyang@starfivetech.com>
Cc: Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Alexandre Ghiti <alex@ghiti.fr>, linux-edac@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	devicetree@vger.kernel.org, Albert Ou <aou@eecs.berkeley.edu>, 
	Paul Walmsley <pjw@kernel.org>, Rob Herring <robh@kernel.org>, linux-riscv@lists.infradead.org
Subject: Re: [PATCH v3 1/2] dt-bindings: edac: Add RISC-V RERI error bank
Message-ID: <20261223-wise-tested-bull-941ef4@quoll>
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 22 Dec 2026 20:25:06 +0800, lianfeng.ouyang wrote:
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
> [...]

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
