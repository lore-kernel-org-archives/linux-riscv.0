Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB3CB606A327
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 04:08:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2xpK9OHY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=VE/sqJBR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:From:Subject:
	Cc:Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5GHalk+SvoPsij2f57ppZ9ZLOpjvxXz284bYRYyw7Ig=; b=2xpK9OHYwPt5NQjSFOHS4FsYmf
	cueXk2mFxV8YaOlwJS6X/N55Jz/HIwOWcB6g+P7vyqe9ANfIRQxvTclvl6BA3DhST+CW/8LoV0ZbE
	oCDfztQXPbma/BfMH/CJClgQwZ0tbjCds83PgJjhxwEPNsrcnosDTnZtUyY1mhan7ztDrFVtE7Zff
	Oc1MvB/eY+rA9MSa4GQUUffpgmx4oQACXpMbEVGiWFXbnNDHgqY4LK4P5Pe1dK42wrpi/fiG4YwlE
	hIY7MeazHtNb+m/E8AXq1vl1FlUftlj26VARYPuBUZAKMmFnz7QittVs/zuV/OkwOhj0uZ6zVu5VS
	W8Wobq8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgJb-0000000CM03-02al;
	Wed, 16 Dec 2026 04:08:31 +0000
Received: from mout-p-202.mailbox.org ([2001:67c:2050:0:465::202])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgJY-0000000CLzT-0hxS
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 04:08:29 +0000
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jq0lB6WnvzMlw0;
	Wed, 16 Dec 2026 05:08:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797394102;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UHqpv6sHnn8ZTB9L8eN7FlA/oQ7NnZAJ+hKeBa6x12E=;
	b=VE/sqJBRV+XdbEuXKN91K0sBEAtgQncS9WE7SMhqCs1Fe9kPTYSeXJt+ZSYv7GR8XpsV9U
	lRdBS+3fY6gcaNbSn/NB1Lv6rWSmkeevV1bxRwG2idEU6yLNmRvKfQNz+QCC2PPWL0Liuj
	ko1lhnBrVaV8z/cgHG6JIJsfh1jIq2VnEB2Y0sjNoVJNSUJVzeXqAZEP12U3MFOpqeTCQ6
	cPZ7OEgjQMuvJSfIWhFhR6CADkVlW6uXWn7J2j5yz08Wb1ziezD1dUM/xaM0Yqp65FBjtF
	4WXHr/4qVDcpgtMmaiQRq10EpPLmq1DRE2hDMucY+/Tq+yoD0Uws14IP8W/xpw==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Wed, 16 Dec 2026 12:08:11 +0800
Message-Id: <DNLV12IRAWKF.37FCV2ALIY6K6@mailbox.org>
Cc: "Viresh Kumar" <vireshk@kernel.org>, "Nishanth Menon" <nm@ti.com>,
 "Stephen Boyd" <sboyd@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
 "Viresh Kumar" <viresh.kumar@linaro.org>, "Troy Mitchell"
 <troy.mitchell@linux.spacemit.com>, "Aurelien Jarno"
 <aurelien@aurel32.net>, <linux-pm@vger.kernel.org>,
 <linux-riscv@lists.infradead.org>, <spacemit@lists.linux.dev>
Subject: Re: [PATCH 2/3] cpufreq: dt: Support initial OPP synchronization
From: "Shuwei Wu" <shuwei.wu@mailbox.org>
To: "Yixun Lan" <dlan@kernel.org>, "Shuwei Wu" <shuwei.wu@mailbox.org>
X-Mailer: aerc 0.21.0
References: <20261215-k1-cpufreq-fix-v7-4-rc6-v1-0-a0a03cd70564@mailbox.org>
 <20261215-k1-cpufreq-fix-v7-4-rc6-v1-2-a0a03cd70564@mailbox.org>
 <20261215221310-GKD253862@kernel.org>
In-Reply-To: <20261215221310-GKD253862@kernel.org>
X-MBO-RS-ID: 25e96ea2c16beb06857
X-MBO-RS-META: jqwcsjxdoqx6q5ziqxjyowkixq3papsq
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_200828_373977_382AD05C 
X-CRM114-Status: GOOD (  21.19  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yixun,

Thanks for the feedback.

On Wed Dec 16, 2026 at 6:13 AM CST, Yixun Lan wrote:
> Hi Shuwei,
>
> On 20:24 Tue 15 Dec     , Shuwei Wu wrote:
>> Add a sync_initial_opp flag for platforms where multiple policies
>
> I'm just wondering if introducing the flag is really necessary?

As Viresh suggested earlier [1], I use the flag simply limited the
change to K1, the only platform where multiple policies share
a regulator.

[1] https://lore.kernel.org/spacemit/20261205195637.GA35858@air/T/#t

> If possible to do the sync on condition of a) multiple policies +
> b) with shared regulator (probably doesn't hurt? even is false)

Syncing the initials OPPs on all platforms might be harmless, but it's
unnecessary on other platforms and could have unintend side effects.

Dropping the flag is also an option.
For example, we could add an OPP API to check whether two policies
share a regulator, and use dev_pm_opp_sync to register their initial
voltage constraints.

>
> BTW, if the flag is still needed, suggest name to 'need_sync_initial_opp'
> which more readable for the goal..
>
>> share a regulator. When set, apply each policy's initial OPP before
>> calling cpufreq_register_driver().
>> 
>> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
>> ---
>>  drivers/cpufreq/cpufreq-dt.c | 13 +++++++++++++
>>  drivers/cpufreq/cpufreq-dt.h |  1 +
>>  2 files changed, 14 insertions(+)
>> 
>> diff --git a/drivers/cpufreq/cpufreq-dt.c b/drivers/cpufreq/cpufreq-dt.c
>> index eb15650f99bf..f4a861bc88dd 100644
>> --- a/drivers/cpufreq/cpufreq-dt.c
>> +++ b/drivers/cpufreq/cpufreq-dt.c
>> @@ -280,6 +280,7 @@ static void dt_cpufreq_release(void)
>>  static int dt_cpufreq_probe(struct platform_device *pdev)
>>  {
>>  	struct cpufreq_dt_platform_data *data = dev_get_platdata(&pdev->dev);
>> +	struct private_data *priv;
>>  	int ret, cpu;
>>  
>>  	/* Request resources early so we can return in case of -EPROBE_DEFER */
>> @@ -293,6 +294,18 @@ static int dt_cpufreq_probe(struct platform_device *pdev)
>>  		if (data->have_governor_per_policy)
>>  			dt_cpufreq_driver.flags |= CPUFREQ_HAVE_GOVERNOR_PER_POLICY;
>>  
> ..
>> +		if (data->sync_initial_opp) {
> see above, can drop this 'if'? which mean no need to add compatible data
>
>> +			list_for_each_entry(priv, &priv_list, node) {
>> +				ret = dev_pm_opp_sync(priv->cpu_dev);
>> +				if (ret) {
>> +					dev_err(priv->cpu_dev,
>> +						"failed to sync initial OPP: %d\n",
>> +						ret);
>> +					goto err;
>> +				}
>> +			}
>> +		}
>> +
>>  		dt_cpufreq_driver.resume = data->resume;
>>  		if (data->suspend)
>>  			dt_cpufreq_driver.suspend = data->suspend;
>> diff --git a/drivers/cpufreq/cpufreq-dt.h b/drivers/cpufreq/cpufreq-dt.h
>> index fc1889aeb4f1..e926298520fa 100644
>> --- a/drivers/cpufreq/cpufreq-dt.h
>> +++ b/drivers/cpufreq/cpufreq-dt.h
>> @@ -13,6 +13,7 @@ struct cpufreq_policy;
>>  
>>  struct cpufreq_dt_platform_data {
>>  	bool have_governor_per_policy;
>> +	bool sync_initial_opp;
>>  
>>  	unsigned int	(*get_intermediate)(struct cpufreq_policy *policy,
>>  					    unsigned int index);
>> 
>> -- 
>> 2.55.0
>> 
>> 

-- 
Best regards,
Shuwei Wu

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
