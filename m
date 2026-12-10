Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 454EE606A338
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 08:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nV8Xsi7d;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=GxD+luCA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:From:Cc:In-Reply-To:Message-Id:Date:
	Subject:References:To:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lGAItZT17gysAb9oFlbwMLErIxf0Gd1lC9oEC+7M/Ac=; b=nV8Xsi7dkZtS5pE8FJ92zHr37A
	72Isp8IC62bsgGFe9dsFzVHhK8ruDK8nmpVOnpBSQ9p26exgtJuRQot1fomff/13svHjm4u/9FshH
	LJ4cAgFX+Z1YlOZRsVEG1kMFH88yPXs/OF8pNaUvmKcRuc4wYCBxBq9E+40NYlm9btEe3uCGM84b/
	hrshByGMYFc+XpktBfJsHQZgAFhNH81dnlDnHyM5mCORwPRgLHNis3lkcBVYQRxqw4w2Jafbmx03D
	4EJl15/qwwE2LO6Oun8pAhKJkAnzIxjzH+eMqLu4HL+GZbATT72aOHpArUffHrLygyV5lMoss/cD+
	y8Q6m5NQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZlk-0000000EDZS-3IB4;
	Thu, 10 Dec 2026 08:44:52 +0000
Received: from va-2-26.ptr.blmpb.com ([209.127.231.26])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZlh-0000000EDT7-1CpD
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 08:44:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2604151535; d=picoheart.com; t=1796892275; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=e4r93+gFuBqb+sNuAKm2WV535bE3EMmS8lHHGvv2btA=;
 b=GxD+luCA04LAadPBmUkrf0eUiQbeehGfTQisHO8mD8kdsEUmihxjyV27U9p7DBt8QOB8LI
 xpiUgIEQXVk6XJyAuatMiKOPPWuI0mcFIqLtUrvHK/HKZz6rmis3+Ac9dATb0Ac/JDY078
 vZAkV0IRERDFubTLW1nZHCHQYGvBnUQSvGk5VaFw9n6qkyHoxF7iPf6vV2WFHuMRJT6bFR
 OqJ196nvHUDG1nNFo93NCOAjOKoSJCxJvXftyb+27PIENjTzJgd7aAfERp8Dr+EBVadrEo
 N/XoCpK42NhBfoFhz0oCfYE94zgYu/g9DLfeDpIKvoS3y1CGIlo7eBIYUZ/w8w==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Received: from [172.16.155.39] ([120.234.49.250]) by smtp.feishu.cn with ESMTPS; Thu, 10 Dec 2026 16:44:32 +0800
To: "Yunhui Cui" <cuiyunhui@bytedance.com>
References: <20261210055041.60488-1-cuiyunhui@bytedance.com>
X-Lms-Return-Path: <lba+26b1a6671+68fb70+lists.infradead.org+yang.yicong@picoheart.com>
Content-Language: en-US
Subject: Re: [PATCH] drivers/perf: riscv: Fix crash after PMU driver unbind/rebind
Date: Thu, 10 Dec 2026 16:44:28 +0800
Message-Id: <abd14d56-0293-430e-8492-cc45e4adbdd5@picoheart.com>
User-Agent: Mozilla Thunderbird
In-Reply-To: <20261210055041.60488-1-cuiyunhui@bytedance.com>
Cc: <atish.patra@linux.dev>, <anup@brainfault.org>, <will@kernel.org>, 
	<mark.rutland@arm.com>, <pjw@kernel.org>, <palmer@dabbelt.com>, 
	<aou@eecs.berkeley.edu>, <alex@ghiti.fr>, <thecharlesjenkins@gmail.com>, 
	<linux-riscv@lists.infradead.org>, 
	<linux-arm-kernel@lists.infradead.org>, 
	<linux-perf-users@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	<stable@vger.kernel.org>, <yang.yicong@picoheart.com>
From: "Yicong Yang" <yang.yicong@picoheart.com>
X-Original-From: Yicong Yang <yang.yicong@picoheart.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_004449_570210_67E8C29A 
X-CRM114-Status: GOOD (  11.80  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/12/10 13:50, Yunhui Cui wrote:
> After unbinding the riscv-pmu-sbi driver and attempting to bind it again
> through sysfs, a subsequent perf_event_open() dereferences NULL in
> pmu_sbi_ctr_get_width().
> 
> The built-in driver initializes a single PMU at boot and has no remove
> callback. Unbinding therefore leaves the original PMU registered.
> Rebinding fails with -EEXIST, and the probe failure path frees and clears
> the global pmu_ctr_list still used by the original PMU.
> 
> CPU PMU drivers generally do not need manual binding or unbinding. Set
> suppress_bind_attrs to disable these sysfs interfaces.
> 
> Fixes: e9991434596f ("RISC-V: Add perf platform driver based on SBI PMU extension")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
> ---
>  drivers/perf/riscv_pmu_sbi.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> --- a/drivers/perf/riscv_pmu_sbi.c
> +++ b/drivers/perf/riscv_pmu_sbi.c
> @@ -1587,6 +1587,7 @@
>  	.probe		= pmu_sbi_device_probe,
>  	.driver		= {
>  		.name	= RISCV_PMU_SBI_PDEV_NAME,
> +		.suppress_bind_attrs = true,

reason for not fixing the legacy driver as well? the
issue also exists there.

thanks.

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
