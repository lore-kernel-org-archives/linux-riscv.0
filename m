Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12851606A31F
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 13:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GZoW1qiM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=eHeXnIv+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:From:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t/QZv4aKPqgBAHbCQnY89x3Azh8MJNkOiJV40+VNnbY=; b=GZoW1qiMZbrenrxIvp6Gxiutgo
	jzW9RFORJeccJapq/0ejO4oaM3VaTiy4bRCqjLn7PQQY2mD8450IxwdKYZx6FnUMAZckgPEkSt8vI
	Qosl//SHcydeRTsJ+gjnSsjKwgMDb43OA45L0nHTpyxYFfE8iqTCxBhWgjm2flxi0in6HXXGWRD/V
	BdDSEDE/S1sL1xtzIGR6t4si2rBKLvUDiw3Jhtf4POOV/8Z3QGd2pOLV9HrzYJCpxIgRxJLJjJCCu
	CPGHJCF9p3CHHBc601WvpHpXecOqpEzcRCbkenpZvJHYM9CPfCGzyqo+MUsfyL3t4fwJGmKCnCJbK
	CQRJbyqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAdm-00000002LOt-44J8;
	Mon, 28 Dec 2026 13:19:54 +0000
Received: from mailout1.w1.samsung.com ([210.118.77.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAdj-00000002LO5-2PPm
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 13:19:54 +0000
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261228131947euoutp0127d12d7d769699584497961fa6f24b19~1bXfedI3J0864208642euoutp01a
	for <linux-riscv@lists.infradead.org>; Mon, 28 Dec 2026 13:19:47 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261228131947euoutp0127d12d7d769699584497961fa6f24b19~1bXfedI3J0864208642euoutp01a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1798463987;
	bh=mMbUzIHrZnBV1RC1K1pZGPNXyB4UD2oEEiMR50DCUeE=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=eHeXnIv+/1bWDjWuDePdNEDReTriu23PLi2AzHlU/6PLYKloWyiec73eYySJTvoq9
	 i8Fq7Hsxm5KToOeXuQ21X6shTehQH2ZlY23jUsjqQ9qWW8aDBQI2K8bSbK4C7lpJNT
	 hZDFraA0NSZuOndCdzgOpASBKax1ulUZcY1YyJZM=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261228131947eucas1p2b2b45a070649ebb1d52b2869925ffa7d~1bXe5mnxB0771307713eucas1p2m;
	Mon, 28 Dec 2026 13:19:47 +0000 (GMT)
Received: from [192.168.1.44] (unknown [106.210.136.40]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261228131946eusmtip13d71d92f93247da687d355d20d5d7d83~1bXeY_jIz0933809338eusmtip1C;
	Mon, 28 Dec 2026 13:19:46 +0000 (GMT)
Message-ID: <b6f08304-95ad-4e96-8953-ac280223e812@samsung.com>
Date: Mon, 28 Dec 2026 14:19:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] phy: starfive: jh7110-inno-hdmi: Fractional pixel
 clock fixes
To: "Michiel W. Beijen" <mb@x14.nl>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
	<neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, Heiko
	Stuebner <heiko@sntech.de>, Emil Renner Berthing <kernel@esmil.dk>, Hal Feng
	<hal.feng@starfivetech.com>, Owen O'Hehir <oo.hehir@gmail.com>,
	linux-phy@lists.infradead.org, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Content-Language: en-US
From: Michal Wilczynski <m.wilczynski@samsung.com>
In-Reply-To: <20261228070406.3306097-1-mb@x14.nl>
X-CMS-MailID: 20261228131947eucas1p2b2b45a070649ebb1d52b2869925ffa7d
X-Msg-Generator: CA
X-RootMTR: 20261228070420eucas1p28e29007d89e84a820721b486fcea25ac
X-EPHeader: CA
X-CMS-RootMailID: 20261228070420eucas1p28e29007d89e84a820721b486fcea25ac
References: <20261124-jh7110-inno-hdmi-phy-v8-0-5e3008122cba@samsung.com>
	<CGME20261228070420eucas1p28e29007d89e84a820721b486fcea25ac@eucas1p2.samsung.com>
	<20261228070406.3306097-1-mb@x14.nl>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_051952_278202_A0B7E725 
X-CRM114-Status: GOOD (  19.91  )
X-Spam-Score: -5.7 (-----)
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/28/26 08:04, Michiel W. Beijen wrote:
> Hi Michal,
> 
> I own a VisionFive 2 Lite board, tested your PHY v8 patch set and ran
> into two things, here are patches:
> 
> The first is a bug in the series. A pixel clock that runs the pre-PLL in
> fractional mode makes my monitor drop the link every five seconds or so.
> That includes 1920x1080@59.94 which you included. Integer rates such as
> 148.5 and 241.5 MHz are fine. The StarFive vendor driver always sets bit
> 7 of register 0x1a2, setting this fixes it for me. Unfortunately I don't
> know what that bit really does, since bit 6 already keeps spread
> spectrum disabled. Do you or Hal have documentation for it?

I can confirm v8 leaves bit 7 of 0x1a2 clear: reading the register back
at 1080p59.94 gives 0x40. My capture device doesn't drop the link either
way, which is probably why I never saw it. I'll fold your fix into v9 of
the PHY driver with:

    Co-developed-by: Michiel W. Beijen <mb@x14.nl>
    Signed-off-by: Michiel W. Beijen <mb@x14.nl>

if that's OK with you.



> 
> The second lets the PHY compute the pre-PLL settings for rates that
> aren't in the table, from 87.5 to 297 MHz. That brings back
> 3440x1440@50 at 266.58 MHz, the resolution I need for my display, which
> the monolithic driver could do.

I'd rather not go this way. The table only lists rates that are known to
work, and computing settings for everything in that range would let
through modes that nobody has verified on this PHY. If you need
3440x1440@50, please send a patch that adds a 266.58 MHz entry to the
table, tested on your monitor, once the PHY driver is merged.

I'll send v9 in early January. A Tested-by on your monitor would be very
welcome then.

> 
> Feel free to squash either of them into your next version, whatever is
> easiest for you.
> 
> I wrote these with Claude Code support. It compared your PHY
> code with the vendor driver, proposed both changes and wrote the
> commit messages, and I tested every step on the board: first the
> fallback, which failed to lock with the dividers of the fractional
> table entries (24x VCO), then the 8x/16x dividers, then the flicker
> fix after narrowing it down to fractional mode with the modes above.
> 
> Thanks!
> Michiel
> 
> Michiel W. Beijen (2):
>   phy: starfive: jh7110-inno-hdmi: Fix fractional pixel clocks
>   phy: starfive: jh7110-inno-hdmi: Compute rates missing from the table
> 
>  drivers/phy/starfive/phy-jh7110-inno-hdmi.c | 105 +++++++++++++++++---
>  1 file changed, 91 insertions(+), 14 deletions(-)
> 

Best regards,
-- 
Michal Wilczynski <m.wilczynski@samsung.com>

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
