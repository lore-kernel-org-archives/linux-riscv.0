Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F5F606A31D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 13:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x/53DsZH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=codethink.co.uk header.i=@codethink.co.uk header.a=rsa-sha256 header.s=imap6-20260915 header.b=wwbOGsOa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=D1JyRk6MuQntFPoV7h/nyMStcvfh+QWY8pDC5cP69f8=; b=x/53DsZHOopEQ8gt1Iwg9ZmKZj
	a8Jq24es4MvASqQ9mydTRBJKNjF6DYiXA+dO5fbP1zwEJpMz6tUE48y4YB5/0ibMnIFUACRdcSCdX
	MxW1Rm0PIUy/ss/kb9nHQoAE03paCLRFFgPpadHzb1LY/F/EQdW2YYNcr17yPkYu+DFA6+2WTGits
	3dCeg9xSBR3kA2qeAYQJsniNiEcG/FNYxjPL9kN0gi7zOEQwf4BhhL2aoGK8sB5ESzaPO1VaeUKlE
	hGwtB++KhuaD808Ozr+xeVnXbcB5Rb+5Ux5JgcK3+ujEGc714k74SWd1BQ0gB1o8AUPoOhTsWrmS9
	qhptmonA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHop-0000000C8jU-19y2;
	Wed, 09 Dec 2026 13:34:51 +0000
Received: from imap6.mcr3.codethink.co.uk ([46.37.160.117])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHom-0000000C8ix-1O0b
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 13:34:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=codethink.co.uk; s=imap6-20260915; h=Sender:Content-Transfer-Encoding:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:
	Reply-To; bh=eJvZYYvh0T0J5a+Mb6YqR1i10CbO0AId+DQ+kPYyrps=; b=wwbOGsOapdIB5RDt
	qiEQKk2Xmn5GohilSX2K/xb1XYEqqzbwYHMqhTWUfBq8OiRzypbwIB1Awlt8TrS3VR7VFKR9VNMj6
	xFq4sAfv99af2eHOLTjJWTYIgoXRPfl2PxILNaMVSAV3d1LKvezzNGc0LeubPm2S/QpZCor26XQQ/
	c752BG89GmH+kAVF0GfAc3DOQVdi8gBr97LwAC180sX2gM++SakpkLT/nkN1a5QpCSjWCrrJIzyTQ
	enek2S1SvSQcBkTrp9y1sYo5/D5AGZnLk6OIqVlf69a4buDdEGdi/8LZEMKlBrcUUJ3K8WjZaSmOv
	YvL+8VeHeZggbT3Rvw==;
Received: from [63.135.74.212] (helo=[192.168.1.241])
	by imap6.mcr3.codethink.co.uk with esmtpsa  (Exim 4.94.2 #2 (Debian))
	id 1xbHoR-006ERo-30; Wed, 09 Dec 2026 13:34:27 +0000
Message-ID: <06b9c2c4-1a8c-4660-adb8-7598106cd399@codethink.co.uk>
Date: Wed, 9 Dec 2026 13:34:24 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/8] riscv: add OpenHW Group CVA6 APU on Digilent
 Genesys 2
To: Conor Dooley <conor@kernel.org>, marouene.boubakri@oss.nxp.com
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, Daniel Lezcano <daniel.lezcano@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Anup Patel <anup@brainfault.org>,
 Samuel Holland <samuel.holland@sifive.com>, Radu Rendec <radu@rendec.net>,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261126164632.978624-1-marouene.boubakri@oss.nxp.com>
 <20261127-portal-sulfur-cf29c003666a@spud>
Content-Language: en-GB
From: Ben Dooks <ben.dooks@codethink.co.uk>
Organization: Codethink Limited.
In-Reply-To: <20261127-portal-sulfur-cf29c003666a@spud>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_053448_452219_9B3047FB 
X-CRM114-Status: GOOD (  15.82  )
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
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 27/11/2026 18:36, Conor Dooley wrote:
> On Thu, Nov 26, 2026 at 05:46:24PM +0100, marouene.boubakri@oss.nxp.com wrote:
>> From: Marouene Boubakri <marouene.boubakri@oss.nxp.com>
>>
>> This series adds support for the OpenHW Group CVA6 APU, the FPGA SoC
>> built around the CVA6 core (https://github.com/openhwgroup/cva6,
>> corev_apu/fpga, release v5.3.0), running on the Digilent Genesys 2.
>>
>> Both configurations of the core built for this board are covered: the
>> 64-bit cv64a6 (rv64imafdc plus B, Zcb, Zicond and Zkn, Sv39, 1 GiB) and
>> the 32-bit cv32a6 (rv32ima, Sv32, 128 MiB). The SoC description is
>> shared in a dtsi and the two board .dts files only carry the core
>> specific properties and the memory size.
>>
>> The peripherals use existing bindings: 8250 UART, Xilinx SPI with an
>> mmc-spi-slot, Xilinx GPIO with gpio-leds, SiFive compatible CLINT and
>> PLIC. Patches 1 to 5 add the vendor prefix and the compatible strings
>> these bindings need, patch 6 the ARCH_OPENHWGROUP Kconfig option,
>> patch 7 the device trees and the MAINTAINERS entry, patch 8 enables the
>> platform in the defconfig.
>>
>> The lowRISC Ethernet controller and the PULP timer of the platform have
>> no upstream bindings yet and are left out of the device trees.
>>
>> The bindings and the device trees have been validated with
>> dt_binding_check and dtbs_check. The v1 device trees were booted with
>> the cv64a6 configuration on the Genesys 2 from U-Boot 2026.10; the v2
>> changes and the cv32a6 configuration are build tested.
> 
> I've applied this stuff, should appear in linux-next soonTM. No b4-ty
> email, I cocked it up messing about with the new (to me) --resolve
> option..

I'm considering going and seeing if I can sort out updating my qemu
work on this and maybe getting that merged if not already sorted?

-- 
Ben Dooks				http://www.codethink.co.uk/
Senior Engineer				Codethink - Providing Genius

https://www.codethink.co.uk/privacy.html

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
