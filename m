Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A40606A31D
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 22:13:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QMMSrAEK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzX77rkg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=95f3EtLgtQrHpM7MCteOqRn9HYo7jxfQ9MFiUARIAcU=; b=QMMSrAEKN7cEDI7dSd3lYPlgxU
	oRazsRAAVx8psDigeh6BOJfs9S8oODqfbBmoMLf6wYQ37ArRAY5xpSs4Ce5CsS5ydDb8cNWCTIbQz
	9K/YzJibGx+/tC1QO5p6tAXGv+j8VVeyrrnIWmmuecBjuiSfjuhT94ooOUO2YBnAufmepRZUjkHNb
	Q9co5Lri1WiDdWEF3pfxbOoF4tSxyroAPcDCWdNePNzDSo/lf7BOfV/cpYBMdUQ8Ccleb+8GRXwKm
	o8asjK0+j3Pej6nkH6PeZytXx/h9i3J85yAlMWAQFE7GT6rcuhwjZ0es5CKzp3UGd2/Hnq8hgzppj
	IQsPYlCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdaln-0000000Bgym-0TTZ;
	Tue, 15 Dec 2026 22:13:15 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdall-0000000BgyZ-1vcU
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 22:13:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 838406133B;
	Tue, 15 Dec 2026 22:13:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B46591F01566;
	Tue, 15 Dec 2026 22:13:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797372792;
	bh=hMHmXOxL+6GuZ1yJHzHx3wFYFbrGnX+9iTNKHe2tkAM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bzX77rkgyNmmpyT9CIWMRPn69LYyeCianftdBYyJLgphSHzigLs6wcNVIlIsXpKvZ
	 MramTtExBei3BL/NI7/Z9eJCVSKXStJPJ4BIPS5FW2GnjDRPgnEmGrfQsCegkH9lHq
	 8V+CV88mXFYz0SKL5Z/RRRiMAZJFCNFlDf6CzXph+ExEZv1aKAmluJhIvvFipKA3H4
	 o8lvKVQhtMd2zQ0Fql7WU789F7h0oQ1oeLB7NtDk2iGXfj9/HRzrNVGHfAv8Fy1IBA
	 i37gh9anubiv0+/ap3gJtC9M1fMkyO57XtvbK7ebKFUUl/klgMKt2CUFVRS1X+fM5S
	 KnqJi+CVJc+mw==
Date: Tue, 15 Dec 2026 22:13:10 +0000
From: Yixun Lan <dlan@kernel.org>
To: Shuwei Wu <shuwei.wu@mailbox.org>
Cc: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
	Stephen Boyd <sboyd@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Aurelien Jarno <aurelien@aurel32.net>, linux-pm@vger.kernel.org,
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev
Subject: Re: [PATCH 2/3] cpufreq: dt: Support initial OPP synchronization
Message-ID: <20261215221310-GKD253862@kernel.org>
References: <20261215-k1-cpufreq-fix-v7-4-rc6-v1-0-a0a03cd70564@mailbox.org>
 <20261215-k1-cpufreq-fix-v7-4-rc6-v1-2-a0a03cd70564@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261215-k1-cpufreq-fix-v7-4-rc6-v1-2-a0a03cd70564@mailbox.org>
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

Hi Shuwei,

On 20:24 Tue 15 Dec     , Shuwei Wu wrote:
> Add a sync_initial_opp flag for platforms where multiple policies

I'm just wondering if introducing the flag is really necessary?
If possible to do the sync on condition of a) multiple policies +
b) with shared regulator (probably doesn't hurt? even is false)

BTW, if the flag is still needed, suggest name to 'need_sync_initial_opp'
which more readable for the goal..

> share a regulator. When set, apply each policy's initial OPP before
> calling cpufreq_register_driver().
> 
> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
> ---
>  drivers/cpufreq/cpufreq-dt.c | 13 +++++++++++++
>  drivers/cpufreq/cpufreq-dt.h |  1 +
>  2 files changed, 14 insertions(+)
> 
> diff --git a/drivers/cpufreq/cpufreq-dt.c b/drivers/cpufreq/cpufreq-dt.c
> index eb15650f99bf..f4a861bc88dd 100644
> --- a/drivers/cpufreq/cpufreq-dt.c
> +++ b/drivers/cpufreq/cpufreq-dt.c
> @@ -280,6 +280,7 @@ static void dt_cpufreq_release(void)
>  static int dt_cpufreq_probe(struct platform_device *pdev)
>  {
>  	struct cpufreq_dt_platform_data *data = dev_get_platdata(&pdev->dev);
> +	struct private_data *priv;
>  	int ret, cpu;
>  
>  	/* Request resources early so we can return in case of -EPROBE_DEFER */
> @@ -293,6 +294,18 @@ static int dt_cpufreq_probe(struct platform_device *pdev)
>  		if (data->have_governor_per_policy)
>  			dt_cpufreq_driver.flags |= CPUFREQ_HAVE_GOVERNOR_PER_POLICY;
>  
..
> +		if (data->sync_initial_opp) {
see above, can drop this 'if'? which mean no need to add compatible data

> +			list_for_each_entry(priv, &priv_list, node) {
> +				ret = dev_pm_opp_sync(priv->cpu_dev);
> +				if (ret) {
> +					dev_err(priv->cpu_dev,
> +						"failed to sync initial OPP: %d\n",
> +						ret);
> +					goto err;
> +				}
> +			}
> +		}
> +
>  		dt_cpufreq_driver.resume = data->resume;
>  		if (data->suspend)
>  			dt_cpufreq_driver.suspend = data->suspend;
> diff --git a/drivers/cpufreq/cpufreq-dt.h b/drivers/cpufreq/cpufreq-dt.h
> index fc1889aeb4f1..e926298520fa 100644
> --- a/drivers/cpufreq/cpufreq-dt.h
> +++ b/drivers/cpufreq/cpufreq-dt.h
> @@ -13,6 +13,7 @@ struct cpufreq_policy;
>  
>  struct cpufreq_dt_platform_data {
>  	bool have_governor_per_policy;
> +	bool sync_initial_opp;
>  
>  	unsigned int	(*get_intermediate)(struct cpufreq_policy *policy,
>  					    unsigned int index);
> 
> -- 
> 2.55.0
> 
> 

-- 
Yixun Lan (dlan)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
