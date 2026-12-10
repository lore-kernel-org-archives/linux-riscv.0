Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B4C8606A32E
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 08:41:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wlp2jwrQ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Kji4hVgt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:MIME-Version:
	Date:Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y8Hjmz6fpXyeys7HAtSzlJL2Edy/j3J2hIsTs9sGsbk=; b=Wlp2jwrQukjSvlAV4ajOZjVweH
	kEQ55OFltNa+LzuWIxXshJFe0ECa9qSVLTjmnOTzDYgskLPjMoLFrQLwznpnzc69C3eHJCVYSbQFV
	O7DgQ5b1HVepXZoK5aRLWIJCXMlUBb0jb2HTTjiSt85+bgiHWrKPbP7ksBNXmQ79r2+Soc6KKMFZs
	m9LlTCaRWElFqgYzQBZIBtU5RZ175KQG/etFj0Ce2ffX9nT3+RYcQi+jSvapHM71ZZQCpBeXVT3IY
	MYlFv9RMirJExiyUzb8fSPZV0laz/7h0c3zOtZKk50EjEv9dgPLhsN4vFCvR8V0jrc3FJHEcHxeRX
	k0k/EyRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZi3-0000000EC71-40V5;
	Thu, 10 Dec 2026 08:41:03 +0000
Received: from out-79.mta1.migadu.com ([2001:41d0:203:375::4f] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZi1-0000000EC5f-1qCl
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 08:41:02 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=AeLPRw0hrsxWkK9ZI43udLCcaQyBxyWeoVkBNTSjFZ4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796892055; v=1; x=1797496855;
 b=Kji4hVgtlNdE0FvcP0P92bmEyYqnLqic1IiCBXuPsMJYBxEjySwcQqlv7JEf6lwwBIAr6urS
 5/2OQAkcxT4Vh++HYBGaW4zjDlIncd2Itbvo5Ccigbnglp7kcKaqREaHio54cIefPGW4AUR0asj
 zrp5J18g6fyXdPRQe67bgM0c=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 9f778e30476a7733;
	Thu, 10 Dec 2026 08:40:55 +0000
X-Mizu-Trace-ID: 9f778e30476a7733
X-Migadu-Flow: FLOW_OUT
Message-ID: <a0f387ca-60a6-4c96-bdb3-7ce8fe368565@linux.dev>
Date: Thu, 10 Dec 2026 00:40:46 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drivers/perf: riscv: Fix crash after PMU driver
 unbind/rebind
To: Yunhui Cui <cuiyunhui@bytedance.com>, anup@brainfault.org,
 will@kernel.org, mark.rutland@arm.com, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, thecharlesjenkins@gmail.com,
 linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261210055041.60488-1-cuiyunhui@bytedance.com>
Content-Language: en-US
From: Atish Patra <atish.patra@linux.dev>
In-Reply-To: <20261210055041.60488-1-cuiyunhui@bytedance.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_004101_656180_FD06B600 
X-CRM114-Status: GOOD (  12.96  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/9/26 9:50 PM, Yunhui Cui wrote:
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
>   drivers/perf/riscv_pmu_sbi.c | 1 +
>   1 file changed, 1 insertion(+)
>
> --- a/drivers/perf/riscv_pmu_sbi.c
> +++ b/drivers/perf/riscv_pmu_sbi.c
> @@ -1587,6 +1587,7 @@
>   	.probe		= pmu_sbi_device_probe,
>   	.driver		= {
>   		.name	= RISCV_PMU_SBI_PDEV_NAME,
> +		.suppress_bind_attrs = true,
>   	},
>   };
>   

Reviewed-by: Atish Patra <atish.patra@linux.dev>

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
