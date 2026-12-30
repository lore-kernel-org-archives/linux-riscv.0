Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD99606A31F
	for <linux-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 12:23:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dvIk6VcV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=cENE+WTN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:From:Subject:
	Cc:Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=r6ul0Pe2uijOH0TF5lm1gFbXRWFw2AjmQn8xT1+Djuw=; b=dvIk6VcVguXyvpf19BghNYI57a
	PAPf3JXQnEsTXs/GKAQJo1u2Xilz2YlZL0nzTvlAxpI0Qccc0SDsRCwsiE1Ytc0ppkkF5BFJgWf1C
	M45ec5qmNCRQTShDhok1pKCQeMwvdkBWvhS9rwV0SsEhV8w+aHZd/Ek43HJe6Sop3+k4oxSGCEL+L
	9gpT6qyzHIxCQjZ/dqDUzjLKKPf/K1lmWW5GwOeA8BwuNhROv93+QTxXhsRz4iq7Km8RrCbMXNl31
	eECATjDX/+3MVrIyGP+JqPM4U+AH0WWrAlSfk+hGAY/hMLXNkQSKdYknwR4MjWTussuTMbBZAzOJ7
	0nAxNnKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xisiW-00000005bqL-0GNZ;
	Wed, 30 Dec 2026 12:23:44 +0000
Received: from mout-p-102.mailbox.org ([2001:67c:2050:0:465::102])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xisiS-00000005bpa-3Uau
	for linux-riscv@lists.infradead.org;
	Wed, 30 Dec 2026 12:23:42 +0000
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jzq475y0SzKqXm;
	Wed, 30 Dec 2026 13:23:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798633416;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BJ6dfFV2/CINjK/zNqMhV5c2xNMcJnOOqX2ORPpvUu4=;
	b=cENE+WTNsKkiGoSkMLbAKbowo7o9a9geSc0tvqDkWLFA1GgSiv+Q/KrOwP4Vaw2mRiWn5C
	WaNW3REglryyk2JY0aAckkF0vNfMQM0wIiaU+ayjfCmC/1WL+/6NTj1ive9Fxm2ksNreA/
	SgIA7N7k/283reF1C+klGtPq8GRZQvaPJiivwPSsqXJR8xgC7V0iehNGBHXdc4KuISq9TE
	LR5/sDpG6ilW22NxkSH4lvBs95mSVDrv8ztGe1QJcNSfKpCACUp3uMUKG6sNSYMbj/xrgU
	yBJPE1cMpSgCWOkXgRA393+aNg/gEdnKOaeJwvp86BMjIQbrKZ7zMAihTdLRfg==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Wed, 30 Dec 2026 20:23:24 +0800
Message-Id: <DNY2BV9CPCCT.24M64IRPUTCAP@mailbox.org>
Cc: "Yixun Lan" <dlan@kernel.org>, "Viresh Kumar" <vireshk@kernel.org>,
 "Nishanth Menon" <nm@ti.com>, "Stephen Boyd" <sboyd@kernel.org>, "Rafael J.
 Wysocki" <rafael@kernel.org>, "Troy Mitchell"
 <troy.mitchell@linux.spacemit.com>, "Aurelien Jarno"
 <aurelien@aurel32.net>, <linux-pm@vger.kernel.org>,
 <linux-riscv@lists.infradead.org>, <spacemit@lists.linux.dev>
Subject: Re: [PATCH 2/3] cpufreq: dt: Support initial OPP synchronization
From: "Shuwei Wu" <shuwei.wu@mailbox.org>
To: "Viresh Kumar" <viresh.kumar@linaro.org>, "Shuwei Wu"
 <shuwei.wu@mailbox.org>, "Natanael Copa" <ncopa@alpinelinux.org>
X-Mailer: aerc 0.21.0
References: <20261215-k1-cpufreq-fix-v7-4-rc6-v1-0-a0a03cd70564@mailbox.org>
 <20261215-k1-cpufreq-fix-v7-4-rc6-v1-2-a0a03cd70564@mailbox.org>
 <20261215221310-GKD253862@kernel.org>
 <DNLV12IRAWKF.37FCV2ALIY6K6@mailbox.org>
 <ayOUO7Av8-yH8Iog@vireshk-B250M-D3H>
In-Reply-To: <ayOUO7Av8-yH8Iog@vireshk-B250M-D3H>
X-MBO-RS-ID: ba8f8274f507be7d276
X-MBO-RS-META: dkp7ytdp7akgsqidkawge7ypqzq8ipes
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_042341_008079_84A90EC5 
X-CRM114-Status: GOOD (  13.20  )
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Viresh, Natanael,

On Thu Dec 17, 2026 at 3:50 PM CST, Viresh Kumar wrote:
> +Natanael,
>
> On 16-12-26, 12:08, Shuwei Wu wrote:
>> Hi Yixun,
>> 
>> Thanks for the feedback.
>> 
>> On Wed Dec 16, 2026 at 6:13 AM CST, Yixun Lan wrote:
>> > Hi Shuwei,
>> >
>> > On 20:24 Tue 15 Dec     , Shuwei Wu wrote:
>> >> Add a sync_initial_opp flag for platforms where multiple policies
>> >
>> > I'm just wondering if introducing the flag is really necessary?
>> 
>> As Viresh suggested earlier [1], I use the flag simply limited the
>> change to K1, the only platform where multiple policies share
>> a regulator.
>> 
>> [1] https://lore.kernel.org/spacemit/20261205195637.GA35858@air/T/#t
>
> I was expecting Natanael to come up with a solution this problem as a
> V2 of his earlier patch. Do both of you work for the same organization
> ? Natanael, are you also looking to send a proposal for this or want
> Shuwei to go ahead instead ?

No, we don't work for the same organization.

Sorry, I didn't mean to step on your toes, Natanael.

If you're planning to send a v2, I'm happy to wait and help test it on K1.

-- 
Best regards,
Shuwei Wu

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
