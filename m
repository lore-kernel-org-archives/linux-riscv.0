Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED90606A320
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 15:39:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=48N1R3i6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Z0c+V7lz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:From:Subject:
	Cc:Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QH5F4AxhmOifbnP24OSdMPDNgBxxApCNih5KR1O23t4=; b=48N1R3i6Fyj1Jw306NFlRZMAAA
	pFj1+DY7ZzTumcP1iRcc0v8rnuuI0cmKGOCltS1EJGPTkOxOyxGZOwBXSTQ4bWpFLo5J4QHXFQ3pw
	auIE4SUKOC0fi05BwEsKg8Ef2+nAHIMU2bRCYRIBfND0lISeSHIx3RNasIiUgqPstPEx6FadcAYq0
	mrvM0gKv2IAgrMcJKqHCtkMt9TRgH7m8b6awggniIvxakEaQi3ngk0o2Pf7QFvRns5m5PW+PtO3CS
	goy0tLAJGXGiUzZewzY+CcohZksF5onjfVW6AIbYyWkTCh/H7clzztrgmh+YTttXOvYUoKKbxlCrQ
	Y1vkiv5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdr5m-0000000ECur-0G7Q;
	Wed, 16 Dec 2026 15:38:59 +0000
Received: from mout-p-201.mailbox.org ([2001:67c:2050:0:465::201])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdr5h-0000000ECtB-2i9r
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 15:38:55 +0000
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jqJ3n4gV6zMlNH;
	Wed, 16 Dec 2026 16:38:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797435526;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Zmvnehg2vuR8lXdY5KdoLV4cNrUglo4XVgzdSGvkPfE=;
	b=Z0c+V7lzvq702rDiHLPfGHfVVVuJG5KVNAZfrc5AviV0HbykJWFFoHBbfGYYA5DCY/lJtm
	4e9vZRAB4VMpHcTThD8zqNY7MzCPmUCgRPEWv7XeUoE2W17caDNhdy7+zdrz05xrdmrqLo
	5TjvMQNiYZNpRmKCagnWNiBPT9F+nzOF/KVFh5ZawdcO+QTcuNklvkaFXOA4vnkGMbwiR7
	4jkNryyCkXfhOYJAwskhxSgUBkPTlB8Cnheb2pTSmMAr5DtJzAnFwmaDmqM3754w/9k0VQ
	EWDRgGhkxVbL4glTs81Qdc+aH2CohKFP5x5UhVdoEpWxKlPfqyZa22OU7V29yw==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Wed, 16 Dec 2026 23:38:32 +0800
Message-Id: <DNM9PN6PE2U7.2XGGC56BOPN3U@mailbox.org>
Cc: <linux-pm@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
 <spacemit@lists.linux.dev>
Subject: Re: [PATCH 2/3] cpufreq: dt: Support initial OPP synchronization
From: "Shuwei Wu" <shuwei.wu@mailbox.org>
To: "Chuan Liu" <chuan.liu@amlogic.com>, "Shuwei Wu"
 <shuwei.wu@mailbox.org>, "Viresh Kumar" <vireshk@kernel.org>, "Nishanth
 Menon" <nm@ti.com>, "Stephen Boyd" <sboyd@kernel.org>, "Rafael J. Wysocki"
 <rafael@kernel.org>, "Viresh Kumar" <viresh.kumar@linaro.org>, "Yixun Lan"
 <dlan@kernel.org>, "Troy Mitchell" <troy.mitchell@linux.spacemit.com>,
 "Aurelien Jarno" <aurelien@aurel32.net>
X-Mailer: aerc 0.21.0
References: <20261215-k1-cpufreq-fix-v7-4-rc6-v1-0-a0a03cd70564@mailbox.org>
 <20261215-k1-cpufreq-fix-v7-4-rc6-v1-2-a0a03cd70564@mailbox.org>
 <3171e457-051e-4d7c-821f-54224ca33a10@amlogic.com>
In-Reply-To: <3171e457-051e-4d7c-821f-54224ca33a10@amlogic.com>
X-MBO-RS-ID: 939b13d7808b662be05
X-MBO-RS-META: g4mwyop4c6z6oue3bpio4hcmtswrhs7r
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_073854_001078_8BA5AA8F 
X-CRM114-Status: GOOD (  26.19  )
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chuan,

Thanks for the review.

On Wed Dec 16, 2026 at 10:22 PM CST, Chuan Liu wrote:
> Hi Shuwei,
>
> On 12/15/2026 8:24 PM, Shuwei Wu wrote:
>> Add a sync_initial_opp flag for platforms where multiple policies
>> share a regulator. When set, apply each policy's initial OPP before
>> calling cpufreq_register_driver().
>> 
>> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
>> ---
>>   drivers/cpufreq/cpufreq-dt.c | 13 +++++++++++++
>>   drivers/cpufreq/cpufreq-dt.h |  1 +
>>   2 files changed, 14 insertions(+)
>> 
>> diff --git a/drivers/cpufreq/cpufreq-dt.c b/drivers/cpufreq/cpufreq-dt.c
>> index eb15650f99bf..f4a861bc88dd 100644
>> --- a/drivers/cpufreq/cpufreq-dt.c
>> +++ b/drivers/cpufreq/cpufreq-dt.c
>> @@ -280,6 +280,7 @@ static void dt_cpufreq_release(void)
>>   static int dt_cpufreq_probe(struct platform_device *pdev)
>>   {
>>   	struct cpufreq_dt_platform_data *data = dev_get_platdata(&pdev->dev);
>> +	struct private_data *priv;
>>   	int ret, cpu;
>>   
>>   	/* Request resources early so we can return in case of -EPROBE_DEFER */
>> @@ -293,6 +294,18 @@ static int dt_cpufreq_probe(struct platform_device *pdev)
>>   		if (data->have_governor_per_policy)
>>   			dt_cpufreq_driver.flags |= CPUFREQ_HAVE_GOVERNOR_PER_POLICY;
>>   
>> +		if (data->sync_initial_opp) {
>> +			list_for_each_entry(priv, &priv_list, node) {
>> +				ret = dev_pm_opp_sync(priv->cpu_dev);
>
> I think there is still a potential issue when the clusters have 
> different initial OPPs.
>
> For example, suppose two clusters share a regulator, but their initial 
> voltage requirements are different:
>    - Cluster0 requires 0.9V.
>    - Cluster1 requires 1.0V.
>
> If dev_pm_opp_sync() is called for Cluster0 first, the shared regulator 
> may be lowered to 0.9V before Cluster1 has registered its voltage 
> constraint. Cluster1 is still running at its initial frequency and 
> requires 1.0V, so this can still cause an undervoltage condition.
>
> The current implementation synchronizes the initial OPPs sequentially, 
> so it does not seem to protect against this case.
>
> I think we need to ensure that the voltage requirements of all clusters 
> sharing a regulator are accounted for before applying any individual OPP 
> that could lower the shared voltage. This is exactly the problem we are 
> currently facing and trying to solve in Amlogic [1].
>
> [1] 
> https://github.com/chuan-aml/linux/blob/61a0f014f33ca73ec77737c13891f5f451b870ba/drivers/cpufreq/amlogic-cpufreq.c#L467

In my tests, both clusters ran at 1.6GHz from boot and the regulator
voltage is 1.05V.

This caused me overlook the edge cases that the API should account for.
I will collect feedback form the other reviewers, and address it in the
next version.

>
>> +				if (ret) {
>> +					dev_err(priv->cpu_dev,
>> +						"failed to sync initial OPP: %d\n",
>> +						ret);
>> +					goto err;
>> +				}
>> +			}
>> +		}
>> +
>>   		dt_cpufreq_driver.resume = data->resume;
>>   		if (data->suspend)
>>   			dt_cpufreq_driver.suspend = data->suspend;
>> diff --git a/drivers/cpufreq/cpufreq-dt.h b/drivers/cpufreq/cpufreq-dt.h
>> index fc1889aeb4f1..e926298520fa 100644
>> --- a/drivers/cpufreq/cpufreq-dt.h
>> +++ b/drivers/cpufreq/cpufreq-dt.h
>> @@ -13,6 +13,7 @@ struct cpufreq_policy;
>>   
>>   struct cpufreq_dt_platform_data {
>>   	bool have_governor_per_policy;
>> +	bool sync_initial_opp;
>>   
>>   	unsigned int	(*get_intermediate)(struct cpufreq_policy *policy,
>>   					    unsigned int index);
>> 

-- 
Best regards,
Shuwei Wu

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
