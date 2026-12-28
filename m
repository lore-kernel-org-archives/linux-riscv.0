Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DAF2606A684
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 19:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HMb4CG+8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=x14.nl header.i=@x14.nl header.a=rsa-sha256 header.s=zerosum header.b=GldUsqoY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=B/eNodGP9545StZCa7n9N70vIqcdjMV8+lwhkRPIdd4=; b=HMb4CG+8MS4qH/CcWPOl1LZfVr
	Sm/R0LwEKsPsRTshs5pjTPmwVGAxd0ncU/AMp4uDvIcrKUWfNtCicXlA6gcLfqolO75ZnkexbTRDT
	cXuZ5n1gKdEGSh+PekfY9DpWDm2abIH3wB5bP2a8PdBCDMMGxwfSTPVKU997UeTOeLHG/zOsENa1e
	SRORhu8ZKrFToO8+9qFj9RJSG+4efBQzO12doz60CTukMdh4mbVfDf/OI6kxndeBqDgeBQLryeRTi
	Lrslo6NC2YgCy79LcgMfjKRhmhK6SFusc/0EbP6I1nzO5a5D7IWPG5KCteJZs+PuB9ast9I9CijIK
	lLmrG59A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiGRJ-00000002mBb-3EZn;
	Mon, 28 Dec 2026 19:31:25 +0000
Received: from zerosum.x14.nl ([5.75.143.220])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiGRF-00000002m91-3vfV;
	Mon, 28 Dec 2026 19:31:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=x14.nl; s=zerosum;
	t=1798486278; bh=xVqZe6FqX0zUSZnT9+W1/A2cawGdJfRULRS923FOvPY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=GldUsqoYum/Rg+FJKkPsm+hC1+cvTFpa1Cyoq1YK51M4e3Y9e+BGLRpkYcHPv7Oz4
	 QF/JSH+JmckkbGLEgbt4cnEhJorclqMnpku+PZR1PHUbJbgw9yq95PJgvrNM2kdFgw
	 DT7dc9RxURLsBfW1GkxFxtJvhUSOGW5yg1F3Q3OWn35s+oKDLRmtqtxQweNrDCqnhu
	 egAsHR6eyneYCBjfHoU3h39VQr8bPB2Q3FGOwo5o9mTuSmm+58c577LslheAHSogj4
	 QAkFTehwSRr0ybq6w8vaPinBTnXPrA9oD0kIxko3Da/olMyQA6xBbWPZhABcztUAdz
	 dXE+SE1HzLkAQ==
Received: by zerosum.x14.nl (Postfix, from userid 0)
	id 3DFE4DD93B; Mon, 28 Dec 2026 19:31:18 +0000 (UTC)
From: "Michiel W. Beijen" <mb@x14.nl>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: "Michiel W. Beijen" <mb@x14.nl>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Emil Renner Berthing <kernel@esmil.dk>,
	Hal Feng <hal.feng@starfivetech.com>,
	Owen O'Hehir <oo.hehir@gmail.com>,
	linux-phy@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] phy: starfive: jh7110-inno-hdmi: Fractional pixel clock fixes
Date: Mon, 28 Dec 2026 20:31:12 +0100
Message-ID: <20261228193112.13258-1-mb@x14.nl>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <b6d0551f-8a85-44d2-b736-c5455ff7003f@samsung.com>
References: <20261124-jh7110-inno-hdmi-phy-v8-0-5e3008122cba@samsung.com>  <20261228070406.3306097-1-mb@x14.nl>  <b6f08304-95ad-4e96-8953-ac280223e812@samsung.com>  <b6d0551f-8a85-44d2-b736-c5455ff7003f@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_113122_459000_4A394F0F 
X-CRM114-Status: GOOD (  10.10  )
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/28/26 15:25, Michal Wilczynski wrote:
> On 12/28/26 14:19, Michal Wilczynski wrote:
>> I'll fold your fix into v9 of the PHY driver with:
>>
>>     Co-developed-by: Michiel W. Beijen <mb@x14.nl>
>>     Signed-off-by: Michiel W. Beijen <mb@x14.nl>
>>
>> if that's OK with you.

Yes, that's fine with me, thanks!

>> I'd rather not go this way. The table only lists rates that are known to
>> work, and computing settings for everything in that range would let
>> through modes that nobody has verified on this PHY. If you need
>> 3440x1440@50, please send a patch that adds a 266.58 MHz entry to the
>> table, tested on your monitor, once the PHY driver is merged.

Fair enough. Would you take a single 266.58 MHz entry in v9 instead?
3440x1440@50 (CVT reduced blanking) is stable on my monitor with these
values:

    { 266580000, 266580000, 1, 88, 0, 1, 1, 1, 0, 2, 2, 0, 0xdc28f6 },

If you'd rather keep v9 as it is, I'll send it as a patch after the
merge.

>> I'll send v9 in early January. A Tested-by on your monitor would be
>> very welcome then.

Will do.

> Following up on your question about bit 7: the RK3228H TRM documents
> this PHY (chapter 17, "HDMI PHY"):
>
> https://github.com/DeciHD/rockchip_docs/blob/main/rk3328_rk3228h/RK3228H_TRM.pdf
>
> The TRM says bit 7 only matters with spread spectrum enabled, but your
> results show it also matters with the fractional divider in use.

Thanks for digging that up! The same register table shows bit 7 resets
to 1, down spread. The common helper writes 0xa2 as a whole and clears
it, so the fix restores the hardware default. 

Maybe that's worth a line in the commit message?

--
Michiel

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
