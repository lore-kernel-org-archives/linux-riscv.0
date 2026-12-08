Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50002606A6B9
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 08:33:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zcIMF0EE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=fL6H+HmP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KLdZb5DAe/FzHW8Y5sU5KmAgB7FjgNIRuaesMtoWgZI=; b=zcIMF0EERUATfRTvn+3LDX9H29
	42i7xHlfozaWeqpFkUh0ba3JdAGsBTFx+HVxENVSVq/HzQ241FjSdfe/w2Fr65CFg/TYiXaWnIv2w
	jLN+hMzby6mEFp51KkxG+s5S1UjyuAa0ytd8DLpQdEaVcuQcsjhC5e1N75edT08m0D3s+X6HVFZ9m
	i/tQqpfedg6x37X0vfp7S2BpsEu0dQk8EEugzN+z8yI/+z5618mTw0C43m1MPNQxiAdgdnCEICLuv
	wHZ4QchKgIMLWPZNDWuHwP6gq8ZrYhdODXQPiK15Zh8Q3KDTBGNjnbUiaAiWa/O5Oh+Wkl0ryzfMo
	1Z0I5aIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqdc-00000008Veu-3jrh;
	Tue, 08 Dec 2026 08:33:28 +0000
Received: from outgoing2021.csail.mit.edu ([128.30.2.78])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqdZ-00000008VdG-3HJA;
	Tue, 08 Dec 2026 08:33:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=/7QUwSXaEXU6x37vUrZlee90yHIriXH/wvi0aOca8w0=; t=1796718805; x=1797582805; 
	b=fL6H+HmPX/cany827YmxF1iaZvuxfvCweh7OV/QxP9OhKnBbAp2xZnCUn7VSRIvGarrm2zT8wph
	Ua6VcR4nECtwHB6AsGoWZS8pCUWX+RSQZO4mx8X2yVV5mFf+xh8XFU12nr0Y5LhQJxB5tsuKDHuv3
	YNOec7t1oBbakcGJQ4jXoauhiCzJuM90LvZar/BmLlQ6/0dwT/1xIC50Za6rrmftOYmTiIlTM5vwx
	kbRMTH/fgfF2GZCsb2QqIGKVDn2/k91ZB9/fcuxGRrYshwK4j5RqjbuB3MFEdbGinRNXy17UJplor
	20wwEZ4/IH+5Jg0g0LupLbfwAhzMJxLyV3pQ==;
Received: from [167.220.238.219] (helo=[127.0.1.1])
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xaqdG-005w1B-7d;
	Tue, 08 Dec 2026 03:33:06 -0500
From: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Date: Tue, 08 Dec 2026 13:47:30 +0530
Subject: [PATCH v2 12/15] optee, cpu/hotplug: Update name to match the CPU
 hotplug state
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261208-fix-cpuhp-state-names-v2-12-c358f263e6de@csail.mit.edu>
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu>
To: Jassi Brar <jassisinghbrar@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, 
 Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, 
 Anup Patel <apatel@ventanamicro.com>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Caleb James DeLisle <cjd@cjdns.fr>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Herve Codina <herve.codina@bootlin.com>, 
 Chris Packham <chris.packham@alliedtelesis.co.nz>, 
 Markus Stockhausen <markus.stockhausen@gmx.de>, 
 Sander Vanheule <sander@svanheule.net>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Sudeep Holla <sudeep.holla@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Christian Loehle <christian.loehle@arm.com>, 
 Anup Patel <anup@brainfault.org>, Atish Patra <atishp@rivosinc.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
 James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Yeoreum Yun <yeoreum.yun@arm.com>, Radu Rendec <radu@rendec.net>, 
 =?utf-8?q?Bj=C3=B6rn_T=C3=B6pel?= <bjorn@rivosinc.com>, 
 Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Jens Wiklander <jenswi@kernel.org>, 
 Sumit Garg <sumit.garg@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Zqiang <qiang.zhang@windriver.com>, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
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
 "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>, 
 Prasanna Kumar T S M <ptsm@linux.microsoft.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, 
 Thara Gopinath <tgopinath@linux.microsoft.com>
X-Mailer: b4 0.13.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_003326_380974_50E9133E 
X-CRM114-Status: GOOD (  13.30  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The per-CPU notification IRQ callbacks are registered at
CPUHP_AP_ONLINE_DYN, but their state name is
"optee/pcpu-notif:starting". This is misleading because the 'starting'
suffix denotes the earlier, interrupts-disabled STARTING section, and
not the ONLINE section.

Rename it to "optee/pcpu-notif:online", following the naming convention
documented in Documentation/core-api/cpu_hotplug.rst.

No functional change intended, except for the update to the name string,
which gets reflected in sysfs output and instrumentation.

Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
---
 drivers/tee/optee/smc_abi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tee/optee/smc_abi.c b/drivers/tee/optee/smc_abi.c
index 51624443359b..152f51b526e6 100644
--- a/drivers/tee/optee/smc_abi.c
+++ b/drivers/tee/optee/smc_abi.c
@@ -1153,7 +1153,7 @@ static int init_pcpu_irq(struct optee *optee, u_int irq)
 	optee->smc.notif_irq = irq;
 
 	pcpu_irq_num = irq;
-	rc = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "optee/pcpu-notif:starting",
+	rc = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "optee/pcpu-notif:online",
 			       optee_cpuhp_enable_pcpu_irq,
 			       optee_cpuhp_disable_pcpu_irq);
 	if (!rc)

-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
