Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A18606A322
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 19:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SlOOh04Q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=YAP4jVxB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=soEuc0oAgFJ41+1ZylIqyz/zMznhEQHyBG416O6RkqI=; b=SlOOh04QKE6n0cZYviTtNNuFb7
	ILDP3tYbX/sbniIt/dMAYNt5EopG4C2kfUHm7RKFcS0SbyiCPH59QWPMjb4zc32hxVdTYbynA7ER4
	OnyWWy5p3iNTvAP4BO2YKnsMsqxaIpNvHxdRguhueIldSj3si3qZtWv5KQ6zidA6IHwXRNbuZSViU
	JclPq4zLD7tM4RIhMKxLJvIneOc9VW/zw5EozC4AlZcT53h0oomEe4EInifMeMZY1ENmjTXjLiE1V
	gCbLnVb2lVcLZSqXv2XJBnubbEkVq6dMamKtyxqqu4kS2ibvRixHy4MACapjcCcf93MJCALejgaei
	cmeZxlhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCJD-0000000FjM4-20ln;
	Thu, 03 Dec 2026 19:17:35 +0000
Received: from outgoing2021.csail.mit.edu ([128.30.2.78])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCJ6-0000000FjFW-026P;
	Thu, 03 Dec 2026 19:17:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=Cc:To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-Id:Date:Subject:From:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=8JF5+c5/oqYg6pPvufuYihbbXZjh7XQ35v+Fc1oYMfw=; t=1796325447; x=1797189447; 
	b=YAP4jVxBlDJlRGabKaH6QCVk4ilAx/lXorx9LGgiAXl9HNZe4NA2zNBmMAzmzoAyGwJrIMAFnWU
	N2CUjiVPMHlo1UYEZYRlue9ZFAGlksNTkT6thDPfPphvCFi4TXqZp+zxwnjs3ygeFYKDobtFkB9W7
	1dFhrYZdYUcrY96fecOn+XLUpDz1JgTGTQAIpqKsPD3rb5Ocv6UizlTMryyKFMuZn9S9xSlvXpwtu
	9zgcZldb8HFxgN/StX0TS6EHdONIZx1PzZfYegT6Gandu1c88kQj6tQy9WCWJAuICxPiUBMYFhuN5
	ta9zbkuNXBAZsQ2WklmcMRH/yFFZJsqOrMjA==;
Received: from [49.207.236.52] (helo=[127.0.1.1])
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xZCIf-0028Iw-Ex;
	Thu, 03 Dec 2026 14:17:01 -0500
From: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Subject: [PATCH 00/14] treewide, cpu/hotplug: Align state and callback
 names with their sections
Date: Fri, 04 Dec 2026 00:46:32 +0530
Message-Id: <20261204-fix-cpuhp-state-names-v1-0-32e62361ce1d@csail.mit.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIABHAEWsC/x2MSwqAMAwFryJZG6jFD3gVcdHWqFlYS6MiFO9uK
 cxmYN5LIBSZBMYqQaSHhU+fpakrcLvxGyEv2UEr3Tdatbjyiy7ce0C5zEXozUGCnbVGFwYLeRs
 i5bD8TvP3/SFNKuJnAAAA
To: Jassi Brar <jassisinghbrar@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, 
 Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>, 
 Tejas Patel <tejas.patel@xilinx.com>, Rajan Vaja <rajan.vaja@xilinx.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Abhyuday Godhasara <abhyuday.godhasara@xilinx.com>, 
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
 Etienne Carriere <etienne.carriere@linaro.org>, 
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
X-CRM114-CacheID: sfid-20261203_111728_305952_058FA4F3 
X-CRM114-Status: GOOD (  10.73  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CPU hotplug state names should identify the section in which their
callbacks execute. Documentation/core-api/cpu_hotplug.rst distinguishes
PREPARE callbacks on a control CPU, STARTING callbacks on the hotplugged
CPU with interrupts disabled, and ONLINE callbacks in that CPU's hotplug
thread with interrupts and preemption enabled.

Currently, several CPU hotplug state registrations use name suffixes
that are mismatched from the sections where their callbacks actually
run. For example, the ZynqMP IPI mailbox driver registers
CPUHP_AP_ONLINE_DYN callbacks under "mailbox/sgi:starting". Hence, such
names can be misleading (ex: as viewed from
/sys/devices/system/cpu/hotplug/states) about the callbacks' execution
context. Callback function names can be similarly misleading even when
the registered state-name strings match with their hotplug state and
section.

This series corrects state-name strings and related callback identifiers
across the tree to fix mismatched instances.

No functional change is intended, apart from the renamed strings and
symbols appearing in sysfs output and instrumentation.

Thank you very much!

---
Srivatsa S. Bhat (Microsoft) (14):
      mailbox/zynqmp, cpu/hotplug: Update name & callbacks to match their hotplug states
      soc/xilinx, cpu/hotplug: Update name & callbacks to match their hotplug states
      riscv, cpu/hotplug: Update name & callbacks to match their hotplug states
      clocksource/drivers, hotplug: Update name & callbacks to match their hotplug states
      cpuidle, cpu/hotplug: Update name & callbacks to match their hotplug states
      firmware/arm_ffa, cpu/hotplug: Update name to match the hotplug state
      coresight, cpu/hotplug: Update name & callbacks to match their hotplug states
      irqchip/riscv-aplic, hotplug: Update name & callbacks to match their hotplug states
      leds/trigger/cpu, hotplug: Update name & callbacks to match their hotplug states
      powercap/dtpm_cpu, hotplug: Update name & callback to match the hotplug state
      optee, cpu/hotplug: Update name to match the CPU hotplug state
      debugobjects, cpu/hotplug: Update name & callback to match the hotplug state
      csky, cpu/hotplug: Update name & callbacks to match their hotplug state
      cpuidle/s390, cpu/hotplug: Update teardown callback to match its hotplug state

 arch/csky/kernel/perf_event.c                | 10 +++++-----
 arch/riscv/kernel/cpu.c                      |  6 +++---
 drivers/clocksource/timer-econet-en751221.c  |  6 +++---
 drivers/clocksource/timer-nxp-pit.c          |  6 +++---
 drivers/clocksource/timer-nxp-stm.c          |  6 +++---
 drivers/clocksource/timer-rtl-otto.c         |  2 +-
 drivers/clocksource/timer-rzn1.c             | 10 +++++-----
 drivers/cpuidle/cpuidle-psci.c               | 10 +++++-----
 drivers/cpuidle/cpuidle-riscv-sbi.c          | 10 +++++-----
 drivers/cpuidle/cpuidle-s390.c               |  4 ++--
 drivers/firmware/arm_ffa/driver.c            |  2 +-
 drivers/hwtracing/coresight/coresight-core.c |  6 +++---
 drivers/irqchip/irq-riscv-aplic-direct.c     | 10 +++++-----
 drivers/leds/trigger/ledtrig-cpu.c           |  8 ++++----
 drivers/mailbox/zynqmp-ipi-mailbox.c         |  8 ++++----
 drivers/powercap/dtpm_cpu.c                  |  6 +++---
 drivers/soc/xilinx/xlnx_event_manager.c      |  8 ++++----
 drivers/tee/optee/smc_abi.c                  |  2 +-
 lib/debugobjects.c                           |  6 +++---
 19 files changed, 63 insertions(+), 63 deletions(-)
---
base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
change-id: 20261204-fix-cpuhp-state-names-5bba2ba2ba7b

Regards,
Srivatsa


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
