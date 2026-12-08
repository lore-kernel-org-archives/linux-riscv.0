Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C932606A33B
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 08:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iU44u+Ny;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=XHKqTkrX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=cjdns.fr header.i=@cjdns.fr header.a=rsa-sha256 header.s=dkim header.b=SMgkIsvw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eQvCJqhgF7v4LHCr+vK8zN3MPOZvWVl0rPOeKSQ/dzc=; b=iU44u+NyEgvFpxvhFvpP8KeL2D
	j81wMAtUxYGQSNeKCYCPx/wZdFlmTU2dtV82TAtTfgTeV/A/18B2qc7ZDpyJFP80zYDHTaN/Vm92M
	/+jd5kdH1lLH7Gwb+KqdCBTDt8Mqk2Q24VHMiw3RxgfEBZB4ISBrA+kfDYwS4pVtr8EPaon/cWZSt
	TdY/W1a0yA58tNWh3OemQbMRq1FV4Iz5fdcRzAYTSG4nrC1V39wSTdRE4d+lyCkK1d1N6vHDG/+7V
	uB6ea74mPi7P+fp0UDwvNCr692k7SG9P4WOrgZ0o5nCL0Ya5R6/savLemm7Dz5gwRNFJzA6K0XHVm
	yHuyY2Iw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xar0G-00000008ZEn-2eyt;
	Tue, 08 Dec 2026 08:56:52 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xar0E-00000008ZE8-3qCB;
	Tue, 08 Dec 2026 08:56:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=nnBtgAGz9ra7FGtGIuT5ij6DZl4p69eNOkxcYvyo7wc=; b=XHKqTkrXIixfJWuamUxJzVijmm
	wfZys5OvpsudHugz4eIWs7jAS/8WH2TLhVs5e25WBSmlFK/raJidIU+VLAcleQEMStD0jWtLiZrkg
	DgezA/eE5JEX9faOyj+1xo44UWYFduU/um0DbdZCvtqCqKc8q8DzgsmUB6lO5RcH92JkDb4fOoo+x
	0Q9D3GtZNXJF2ytntc0l9MLOG0hYhrpvCbzmoezO63jfbNuyU5/X++D8j9XF6uXdBY0UN379bXuVk
	FhzLd8VDwuKdUk39NRZCufbqrqLnQAC8bcO1ZbruE7KwguMvPgL9mJLZna2yGbnHuMStKk0dbuJ5x
	F0eG1bxg==;
Received: from mail.cjdns.fr ([5.135.140.105])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqzz-0000000HEWO-0SJY;
	Tue, 08 Dec 2026 08:56:44 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2D865731B39;
	Tue,  8 Dec 2026 09:55:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cjdns.fr; s=dkim;
	t=1796720182; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=nnBtgAGz9ra7FGtGIuT5ij6DZl4p69eNOkxcYvyo7wc=;
	b=SMgkIsvwctuCP+gAQSaKHfzux4/Po3VW+2EcZXYeugGhpN5LHnq5ja+9kPLA6IfVxprRGm
	E5UhvbZahSz35GNXGbQTRLT0nfD8F4U/MQMeyqXavgi4vlkVDvcKw0dlhrQIBMoBOfbSAA
	4KKsToQvjRq6jTe36uk7wa3FJvGsqTdaTTfCUMMxb5f6caS8KOCRzfklZyxKZoMjVnCg+n
	UPwWJ6dER2oXPlHq9/19kFKqNeH/aEIwUbNAR7Jgp5EgmZSJm/YhrzwgsZAho6NPj+Ayy/
	d91yaIrnNN1uZmTQc7suSzWbbXkIkSPSqgko0yRTU9KS2/4U0oBkvAM0OqLKNg==
Message-ID: <70b7e0cf-308d-44c6-9cc1-abe99233e795@cjdns.fr>
Date: Tue, 8 Dec 2026 09:55:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH v2 04/15] clocksource/drivers, hotplug: Update name &
 callbacks to match their hotplug states
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>,
 Jassi Brar <jassisinghbrar@gmail.com>, Michal Simek <michal.simek@amd.com>,
 Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Anup Patel <apatel@ventanamicro.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner
 <tglx@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Herve Codina <herve.codina@bootlin.com>,
 Chris Packham <chris.packham@alliedtelesis.co.nz>,
 Markus Stockhausen <markus.stockhausen@gmx.de>,
 Sander Vanheule <sander@svanheule.net>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Sudeep Holla <sudeep.holla@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Christian Loehle <christian.loehle@arm.com>, Anup Patel
 <anup@brainfault.org>, Atish Patra <atishp@rivosinc.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
 James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Yeoreum Yun <yeoreum.yun@arm.com>, Radu Rendec <radu@rendec.net>,
 =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@rivosinc.com>,
 Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
 Griffin Kroah-Hartman <griffin@kroah.com>, Lukasz Luba
 <lukasz.luba@arm.com>, Jens Wiklander <jenswi@kernel.org>,
 Sumit Garg <sumit.garg@kernel.org>, Andrew Morton
 <akpm@linux-foundation.org>, Zqiang <qiang.zhang@windriver.com>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, Guo Ren <guoren@kernel.org>,
 Mao Han <han_mao@c-sky.com>, Mete Durlu <meted@linux.ibm.com>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org,
 linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org,
 coresight@lists.linaro.org, linux-leds@vger.kernel.org,
 op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org,
 linux-csky@vger.kernel.org, linux-s390@vger.kernel.org,
 Prasanna Kumar T S M <ptsm@linux.microsoft.com>,
 Saurabh Sengar <ssengar@linux.microsoft.com>,
 Thara Gopinath <tgopinath@linux.microsoft.com>
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu>
 <20261208-fix-cpuhp-state-names-v2-4-c358f263e6de@csail.mit.edu>
Content-Language: en-US
From: Caleb James DeLisle <cjd@cjdns.fr>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-4-c358f263e6de@csail.mit.edu>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_085642_373178_98289563 
X-CRM114-Status: GOOD (  19.05  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 08/12/2026 09:17, Srivatsa S. Bhat (Microsoft) wrote:
> The EcoNet, NXP PIT, NXP STM and Renesas RZ/N1 timer drivers register
> CPUHP_AP_ONLINE_DYN states but name them using the ':starting' suffix.
> Conversely, the Realtek Otto timer labels
> CPUHP_AP_REALTEK_TIMER_STARTING with an ':online' suffix.
>
> Use ':online' for the ONLINE states and ':starting' for the STARTING
> state, as documented in Documentation/core-api/cpu_hotplug.rst. This
> makes the hotplug state names describe the actual callback execution
> sections.
>
> Also, rename the registered CPU hotplug startup and teardown callbacks
> to match the states that they are associated with.
>
> No functional change intended, except for the update to the name string,
> which gets reflected in sysfs output and instrumentation.
>
> Reviewed-by: Herve Codina <herve.codina@bootlin.com>
> Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
> Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
> ---
>   drivers/clocksource/timer-econet-en751221.c |  6 +++---
>   drivers/clocksource/timer-nxp-pit.c         |  6 +++---
>   drivers/clocksource/timer-nxp-stm.c         |  6 +++---
>   drivers/clocksource/timer-rtl-otto.c        |  2 +-
>   drivers/clocksource/timer-rzn1.c            | 10 +++++-----
>   5 files changed, 15 insertions(+), 15 deletions(-)
>
> diff --git a/drivers/clocksource/timer-econet-en751221.c b/drivers/clocksource/timer-econet-en751221.c
> index 1859335345b5..9faa54becba2 100644
> --- a/drivers/clocksource/timer-econet-en751221.c
> +++ b/drivers/clocksource/timer-econet-en751221.c
> @@ -93,7 +93,7 @@ static int cevt_set_next_event(ulong delta, struct clock_event_device *dev)
>   	return 0;
>   }
>   
> -static int cevt_init_cpu(uint cpu)
> +static int cevt_cpu_online(uint cpu)
>   {
>   	struct clock_event_device *cd = &per_cpu(econet_timer_pcpu, cpu);
>   	u32 reg;
> @@ -159,8 +159,8 @@ static int __init cevt_init(struct device_node *np)
>   	}
>   
>   	cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
> -			  "clockevents/econet/timer:starting",
> -			  cevt_init_cpu, NULL);
> +			  "clockevents/econet/timer:online",
> +			  cevt_cpu_online, NULL);
>   	return 0;
>   
>   err_unmap_irq:
>

Regarding timer-econet-en751221.c


Acked-by: Caleb James DeLisle <cjd@cjdns.fr>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
