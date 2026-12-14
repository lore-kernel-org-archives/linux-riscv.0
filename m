Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14484606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 07:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JwJ6+XyP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=w5ZPZKyQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:References:Message-Id:Mime-Version:
	Date:From:Cc:In-Reply-To:Subject:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KcA14lrPuvIGo3EsFwLeo9XvvxSgrkYtTrLd7GCOtrg=; b=JwJ6+XyPinp6y0jRnHU/UQimD9
	CDuzUWE5B6+vdOYCWNgb+lcMYEYt9XZKwKk8I4mFFNDWjiWP+X2az4/u8cIqqASMTsWThAZZf91mn
	u+eLmG+UeLvE+YjZLgDbeSPT4s0CzyvtdBrN2v9eSIT1iHwx0PtLGIFjnDKoz7BFTFfVmuuJHb3FY
	r1zSo1fN0LcbJP5gtw7zhlaiGfGvY+wzzVYU2rlxan3geEbETSlRFSTrHpg7/vueSvm/kWBWmCSxg
	872GQqOHXYwy5M66kDMuM8dZZaZExrKoAJ8vWN+RHrfMw7VhUBXGo0Z8nWc8jghHUgH6Jjt5r7gpq
	A2Iko/HQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0aK-00000006Vtk-1BqN;
	Mon, 14 Dec 2026 07:35:00 +0000
Received: from va-2-38.ptr.blmpb.com ([209.127.231.38])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0aI-00000006Vs6-0Bfu
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 07:34:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2604151535; d=picoheart.com; t=1797233686; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=Vb8Tub2BTrVOfyF8Li4qLBn5REzIOSpsvSc7Bah0cdU=;
 b=w5ZPZKyQSIKeEjkcn6IiTcatYoDn+9L6DbVhBwmRdyzpYmDQRknj0uPhKuwRF380E+6Mmi
 idXLczvf1eGKERH1Z9XcQJxgAakk+5pxrVJHu/wkxgsfyDAONfm93GKBz3wrUWwYgPfi0E
 4mgDUcFRhylDYBxDdP9Ao85sEtklrtaRZzFNBtz6dn/75fdWZoOEv/lsZKDNbb8MNQ56J+
 lM2DEHA/iuO/7jRNASbb6wkCF+GgqkzH4LtDK3/B98JBQcQDNIKndrWIRVJGy0VVo61sbc
 Fnz+BpUkJaFInGCD3F+R1ca2fh/BWroKKMuJk90GgO4sYEmPtw4vGHqD0wMPjA==
Subject: Re: [PATCH] drivers/perf: riscv: Fix crash after PMU driver unbind/rebind
X-Original-From: Yicong Yang <yang.yicong@picoheart.com>
Content-Language: en-US
In-Reply-To: <20261210055041.60488-1-cuiyunhui@bytedance.com>
Cc: <yang.yicong@picoheart.com>
From: "Yicong Yang" <yang.yicong@picoheart.com>
Date: Mon, 14 Dec 2026 15:34:40 +0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b1f9c14+a8f80a+lists.infradead.org+yang.yicong@picoheart.com>
Message-Id: <bd7b1b20-b4e6-4ec8-971f-707ce374298c@picoheart.com>
Received: from [172.16.155.39] ([120.234.49.250]) by smtp.feishu.cn with ESMTPS; Mon, 14 Dec 2026 15:34:42 +0800
References: <20261210055041.60488-1-cuiyunhui@bytedance.com>
To: "Yunhui Cui" <cuiyunhui@bytedance.com>, <atish.patra@linux.dev>, 
	<anup@brainfault.org>, <will@kernel.org>, <mark.rutland@arm.com>, 
	<pjw@kernel.org>, <palmer@dabbelt.com>, <aou@eecs.berkeley.edu>, 
	<alex@ghiti.fr>, <thecharlesjenkins@gmail.com>, 
	<linux-riscv@lists.infradead.org>, 
	<linux-arm-kernel@lists.infradead.org>, 
	<linux-perf-users@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	<stable@vger.kernel.org>
User-Agent: Mozilla Thunderbird
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_233458_153685_8C52ED0B 
X-CRM114-Status: GOOD (  13.60  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MSGID_FROM_MTA_HEADER,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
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

Acked-by: Yicong Yang <yang.yicong@picoheart.com>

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
>  	},
>  };
>  
> 
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
