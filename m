Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 091F4606A32E
	for <linux-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 15:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MvuRqFcg;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=H3IAVNtB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:From:Subject:
	Cc:Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=42pf6yqEQWbH6IryNoU9wDiWU1SznC+aUJjw2/H11jc=; b=MvuRqFcgPgEyJP4sFqUtqu38MI
	+M2wowk2va8YZvmln2uMJHgyow72LLF3HNYMLz+ohLiXCGEnf4HSFoU6LBTg70uH6QONxt5zNKuIO
	hCV0Cbs0An3ddSqN4NiolXBPqRoNoqjy4U3uwqmw56DAC9dKkss+NQ14bZN1AvD2oVB/FU6pzdLgi
	NsN7ZKErwhWWKgkZTw7qo5Ljraum0GJ0Tcsi6iOjP9KAZPSLTnm/VYfHhnRjWYUR+cPAXiC5uQCWE
	Yk0k0DEY/S0PV/aEIx/r00EIuIJ0lwEUcwnuktQ3QGXwLYK84j7xwiySrbPqTih2dn45dCRrRXR4e
	jfEm7etA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xea2l-00000002wpM-07Ay;
	Fri, 18 Dec 2026 15:38:51 +0000
Received: from out-248.mta0.migadu.com ([2001:41d0:1004:224b::f8] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xea2h-00000002wiM-0e6z
	for linux-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 15:38:50 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=knaslzPfgMYCTlTXfgP3ZsLFY3y9K4b2HY9A9q+oVF0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797608323; v=1; x=1798213123;
 b=H3IAVNtBuzl3q4GNdBQiZ9utNRJWj+i/78IlPaFpuSrRh528iv06j+9FXPMonMiNBNk8gfgO
 U2kA/1pEh6NRUJPZMRlmKBwdmGPKF+U7qIbJthql4JRpsMEQywyxgUjsG0FCEBx/WEnEehdSlqI
 0Ov0F7T7Y9N9FKGZBSltfRO8=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id a780391a86fb1f81;
	Fri, 18 Dec 2026 15:38:42 +0000
X-Mizu-Trace-ID: a780391a86fb1f81
X-Migadu-Flow: FLOW_OUT
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Fri, 18 Dec 2026 23:38:01 +0800
Message-Id: <DNNYYC26HE6D.3OW51WV3J6RLS@linux.dev>
Cc: "Linus Walleij" <linusw@kernel.org>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley"
 <conor+dt@kernel.org>, "Ze Huang" <18771902331@163.com>, "Conor Dooley"
 <conor@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt"
 <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre
 Ghiti" <alex@ghiti.fr>, "Xukai Wang" <kingxukai@zohomail.com>, "Troy
 Mitchell" <TroyMitchell988@gmail.com>, <linux-gpio@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-riscv@lists.infradead.org>, "Conor Dooley"
 <conor.dooley@microchip.com>
Subject: Re: [PATCH v2 1/4] dt-bindings: pinctrl: canaan,k230: Require the
 APB clock
From: "Ze Huang" <huang.ze@linux.dev>
To: "Krzysztof Kozlowski" <krzk@kernel.org>, "Ze Huang" <huang.ze@linux.dev>
X-Mailer: aerc 0.22.1.r2.gd81c772c
References: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-0-c22810a91272@linux.dev> <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-1-c22810a91272@linux.dev> <20261218-pastoral-finch-of-correction-722d2e@quoll>
In-Reply-To: <20261218-pastoral-finch-of-correction-722d2e@quoll>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_073847_599855_9E1432CB 
X-CRM114-Status: GOOD (  11.14  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 18, 2026 at 6:32 PM CST, Krzysztof Kozlowski wrote:
> On Thu, Dec 17, 2026 at 12:59:48AM +0800, Ze Huang wrote:
>> The K230 IOMUX registers cannot be accessed with the APB clock gated.
>> Require the clock in the binding so DTs describe the hardware
>> dependency.
>
> So how did it ever work if it cannot be accessed?
>

This issue only showed up after the K230 clock driver was merged into
mainline. Linux did not manage IOMUX APB clk before the clock driver was
added.

>> 
>> Fixes: 561f3e9d21a1 ("dt-bindings: pinctrl: Add support for canaan,k230 SoC")
>
> Describe observable bug - device was never working?

Once the K230 clock driver registers the gate, the common clock
framework can disable it during late boot because the pinctrl node has
no clock reference. After that, pinctrl can no longer change the pin
mux.

I'll explain this in the commit message.

>
> Best regards,
> Krzysztof

Thanks,
Ze

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
