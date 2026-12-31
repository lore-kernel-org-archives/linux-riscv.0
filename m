Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77563606A684
	for <linux-riscv@archiver.kernel.org>; Thu, 31 Dec 2026 07:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BNUAMQPE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=J+hJGsyY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=nNb6l24NMGZMx/71qkcf1Tt+/htv8DQL1WWoqsHGLdg=; b=BNUAMQPETU3fLljE+7jaIYCVL3
	w/CXhqPlTIIdWe3AEhBzFnvWpxO53bMKmoefgZm8N2hacaZhRyxT42raw8VsQfuZ1z8l4PcH8qm97
	OUGlwH1CO6vrF238jQz/2uZUSuEzz68K2ZaDBoqQyuaDn4cFn5sdkltIitYwP5sXtluInx/NqTg1z
	LEa+cVr1XjWXpOO5RUfeim1U2kqYM0jO5ozBOImgsHb2UbWsXPBTd9MzUSqtD+KFl++t82xWm39D2
	44UZEb4tP6tU/GVhH3NHrnVGNtPWxRK6RDQ4Kf1J4wyCBAjXPmuCWY86CNifHKzGN7JFgFOZvtwLy
	EKRolC6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjATj-00000006ytl-1EHt;
	Thu, 31 Dec 2026 07:21:39 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjATg-00000006ysr-1dSF
	for linux-riscv@lists.infradead.org;
	Thu, 31 Dec 2026 07:21:37 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-38d387cb0a3so3821151eec.1
        for <linux-riscv@lists.infradead.org>; Wed, 30 Dec 2026 23:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798701695; x=1799306495; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pSX1o+zzg5TLYKpEsPZgSTD/WULuQFxheEdMnJaHetM=;
        b=J+hJGsyYtNnwAkuda9zYQ3R/ZDH8vOiS1bZS/UtFbweEBEeB3ZzDPm5gzAil8BAZ+y
         YHLG3jpT4ARgm40GsDMNSJyx5UG+huqdi0eNu4GM5ZlnTn0GK1T0Ib57+YTR89Loo5cd
         PdirGhXrIHdouLs5hDVKeJ2qTW3Ynig6RR/mw6aNxHieAVt/qZ87r77Ic3B7YjSis7NC
         FElcFbI8kupExCWFFpAHKvMyxGicVjfer2kAy0YrPzATvkiwYVKKj1YIjYzRQg5B+FI8
         NiMdUVo8oYy5BS8o3YrEE0DtWeVIQ4b88fRKjhRMdBsHXVxBJc5KDe5wncJ/DRk24IRo
         DSVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798701695; x=1799306495;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pSX1o+zzg5TLYKpEsPZgSTD/WULuQFxheEdMnJaHetM=;
        b=FZY2PA0n8YrNrQroqyTi88VjAXFgwaqAnbLtCswet1kG4G7/lERRvsma2ggNfDp2Xu
         JN6Vt3lorv141pjjCKDu5VgtD3mFNZ2VtSjEnM5MXYC+ghw4UUM5kjs47nQXn21Qt/VY
         hK9rh0/HfZqJe+JuPApMck5EBXan/o/VMljKvWYgf83T7IIMl5wEr7wbBZq8vJJkoh0Z
         Ib9Jh0Dshx5SOqB4/qjRYSvDy9/Uoobkm5c12q7CGZ+kYMrWtHwzzCWul/xbAgZ1vkkD
         5IalQHpylu7EWNGsbQ5xxBvWorz63QlSPWSmchHLI8ckQdnIFizuQP8aLO24pZ/QZHFo
         3+uA==
X-Forwarded-Encrypted: i=1; AL+hErG0BQekw4u/cvke5ghEEVQsam3A4iULsysue7jEse/lffU8p/q8qrSciW0Jb/OvfWth0oDFGIeBEr5BcQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uE+6lg4Nv4W+FJ/5C0Cv5ZNj+pgxwufIEg7jbGSlIBSlZ7MOCLl
	vuSZyXrfkSMxcIPOd+1yPRmKkCv4NtMru+5wOfwO7P5VTF57AutDtrzyadQTSRoQRU8=
X-Gm-Gg: AZFdTZdWXEpkp0FP/ST6kFNx1o8PvmpId7IC9PTBgWQ2RBuhM8mXd3t/Rm7q54Jehmh
	yrVET9JaAiqgN2Vsz1tfrdrbhZCyAEwm2bWrekgHu7O4g2T7F8nu5GVw9uDuVv4cuT2lDFr0IZX
	fSCyCuSRVI7IRhMwhdTUUrKEQI0NHtuUb8iZorYs124WVOLLurZc06qGoOdhx9sJ6vbG3uUIgnl
	fvyt+q0ZDAgMmxTqcPmakNBlJMglfIgXO4lg8vwy1XlUTFsP3ZewjS7UrXWIYvODCsqxuBr2093
	cOBFFMEpxbiWn42hTRbfd7BfDeDOKFN1Muk62I9M+onzIryYnvPlG76dH/wNcdmACQxnxiFJCGW
	uEQQLnn3kZWGlzjRknBM73ZPUXAHVZRAzI04/rpp5u5X+V0DbOj1WA2fzvVOFyJehQwI8QGpTDz
	rJWgwnStzXeofmTGDg+r++SuuuuzgiTorAEAwzaQmK2+F1skTXJk9MbC+SQVo+F30ZEoMa1BFoi
	2dB8tzdWuKYYhaNXps/Ht9cGoedKJi2w//nAZ4t5A8kf5m7FDMoTd4zVsZGoAONyH9geK6kIewD
	WfXnsLTFa5FLegiT5rOYvXd8WRMsm9uNo4t8LRkIqoeljueld9AaAMwUJz33KBg=
X-Received: by 2002:a05:7301:4206:b0:386:a75c:4a78 with SMTP id 5a478bee46e88-38ad4b287d2mr32444454eec.15.1798701694851;
        Wed, 30 Dec 2026 23:21:34 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm58938324eec.9.2026.12.30.23.21.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:21:34 -0800 (PST)
From: Zong Li <zong.li@sifive.com>
To: tomasz.jeznach@linux.dev,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	mark.rutland@arm.com,
	andrew.jones@oss.qualcomm.com,
	guoren@kernel.org,
	david.laight.linux@gmail.com,
	zhangzhanpeng.jasper@bytedance.com,
	yang.yicong@picoheart.com,
	nutty.liu@hotmail.com,
	iommu@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org
Cc: Zong Li <zong.li@sifive.com>
Subject: [PATCH v21 0/2] RISC-V IOMMU HPM support
Date: Wed, 30 Dec 2026 23:21:28 -0800
Message-ID: <20261231072132.3408333-1-zong.li@sifive.com>
X-Mailer: git-send-email @GIT_VERSION@
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_232136_442599_DD06121B 
X-CRM114-Status: GOOD (  21.34  )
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series implements support for the RISC-V IOMMU hardware performance
monitor.

The RISC-V IOMMU PMU driver is implemented as an auxiliary device driver
created by the parent RISC-V IOMMU driver. Therefore, the child driver
can obtain resources and information from the parent device, such as
the MMIO base address and IRQ number.

Changed in v20:
- Pick one online CPU and set the interrupt affinity once, instead of
  trying every online CPU, which was quadratic. Reported by sashiko-bot

Changed in v19:
- Stop all events from the .shutdown callback and keep them stopped.
  Without CONFIG_HOTPLUG_CPU and CONFIG_KEXEC_CORE, perf core leaves
  them active and they could still access the registers
- Reject events requesting a branch stack
- Document the remaining window between perf_event_open() and CPU offline
All of the above reported by sashiko-bot.

Changed in v18:
- Update on_cpu before migrating the perf context
- Use a per-CPU irq_work, so that a work never runs on two CPUs at once
- Add a .shutdown callback to the PMU driver (hardening)
- Quiesce the HPM counters and clear ipsr.pmip on every IOMMU probe
All of the above reported by sashiko-bot.

Changed in v17:
- Rebased onto v7.4
- Request the PMU interrupt with IRQF_NO_THREAD
- Select AUXILIARY_BUS from RISCV_IOMMU_PMU
- Defer the overflow update to the CPU the event was added on rather than
  on_cpu
- Fall back to the closest online CPU when irq_set_affinity() fails
  (e.g. !CONFIG_SMP), and avoid rescanning CPUs on every online callback
- Inhibit the counter while reprogramming it on overflow
- Fix counts lost by ->stop() without PERF_EF_UPDATE
- Skip ->read() when no counter is assigned or the count is up to date
- Clear stale overflow pending bits in ->start() and ->del()
- Reset counters, OF bits and ipsr.pmip on probe and on teardown
- Reject config bit 63, and hardware without IOCOUNTINH.CY
- Initialise on_cpu before requesting the irq and read it with READ_ONCE()
- Fix IDA id leak when the HPM auxiliary device cannot be created
- Quiesce the HPM counters and clear ipsr.pmip in riscv_iommu_disable()
All of the above reported by sashiko-bot unless stated otherwise.

Changed in v16:
- Rebased onto v7.4-rc7
- Add irq_work mechanism for IRQCHIP_MOVE_DEFERRED

Changed in v15:
- Rebasd onto v7.3-rc6
- Use devm_add_action() instead of devm_add_action_or_reset() for pmu
  unregister. Reported by sashiko-bot
- Move local64_set() before riscv_iommu_pmu_set_counter() in
  set_period(). Reported by sashiko-bot

Changed in v14:
- Rebased onto v7.3-rc5
- Support sparse counters and the different width of each counter
- Accecpt custom event ranges
- Verify IDT supported in event
- Add warning message if riscv_iommu_hpm_enable is failure
- Remove raw_spin_lock for ->read() flow

Changed in v13:
- Reorder the registration of cpuhp action

Changed in v12:
- Rebased onto v7.3-rc4
- Add raw_spin_trylock_irqsave for ->read() flow

Changed in v11:
- Rebased onto v7.3-rc3
- Add riscv_iommu_hpm_disaable to destroy aux dev before MSI is freed
- Fix CPU hotplug race risks reported by sashiko-bot as follows
- Re-validate pre_count after reading hw counter
- Move hwc-state into atomic critical section (pmu->lock)

Changed in v10:
- Optimize hi-lo-hi by do while for hypervisor case
- Add raw spinlock for cpu hotplug race and IRQCHIP_MOVE_DEFERRED
- Remove irq work mechanism for IRQCHIP_MOVE_DEFERRED

Changed in v9:
- Clear PMIP in irq handler on wrong CPU for re-triggering IRQ
- Add a lock in offline_cpu to avoid cpu hotplug race condition

Changed in v8:
- Rebased onto v7.3-rc2
- Add irq work mechanism for IRQCHIP_MOVE_DEFERRED case
- Filter multiple cycle event case

Changed in v7:
- Rebased onto the v7.3-rc1
- Remove raw spinlock
- Check CPU matching at the beginning of irq handler
- Add PERF_HES_STOPPED check before overflow handling

Changed in v6:
- Rebased onto the latest v7.3-rc
- Use sysfs_emit instead of cpumap_print_to_pagebuf
- Set up on_cpu and irq affinity by cpuhp callbacks
- Change type of on_cpu from unsigned int to int
- Reject filter operands of cycle event in event_init
- Check return value of counter number and  masks in probe
- Add raw spinlock for race condition (third commit)

Changed in v5:
- Pick up suggestions from sashiko-bot as follows
- Fix event group validation for sw event
- Bind IRQ to aux PMU dev instead of parent IOMMU dev
- Clear OF bit when event is NULL
- Improve hi-lo-hi patten
- Add back IRQF_SHARED flag due to mismatch
- Manage cpuhp and pmu register by devre

Changed in v4:
- Rebased onto v7.3-rc
- Use is_sampling_event() instead of accessing vairable directly
- Rename the matching name from "iommu.pmu" to "riscv-iommu.pmu"
- Change the naming of PMU device for avoid ":" in PCIe case
- Add suppress_bind_attrs attribute
- Remove IRQF_SHARED flag
- Set irq affinity to local CPU of IOMMU
- Allocate ID by IDA for auxiliary device
- Pick up suggestions from sashiko-bot

Changed in v3:
- Rebased onto v7.2-rc3
- Use hi_lo_writeq/readq to access register
- Pick comments from sashiko-bot as follows
- Set IRQ CPU affinity
- Remove IRQF_ONESHOT flag when request irq
- Adjust cycle event check by checking event_id field only
- Fix bug for group events verificaiton
- Fix KASAN issue about casting 32-bit variable to unsigned long pointer
- Clear IPSR pending bit before starting counter
- Clear OF bit in event selector register in irq handler
- Release irq by devm instead of explicit free_irq

Changed in v2:
- Rebased onto v7.2-rc1
- Use hi-lo-hi mechanism to read counter.
  Suggested by Guo Ren and David Laight

Changed in v1:
- Rebased onto v6.19-rc8
- Pick all suggestions and feedbacks from v1 series
- Add cpu hotplug implementation to avoid race enablement
- Move PMU-related definition from header to c file
- Change PMU driver to auxiliary device driver

Changed in RFC:
- Rebase onto v6.13-rc7
- Clear interrupt pending before handling interrupt
- Fix the counter value issue caused by OF bit in the cycle counter.
- Invoke riscv_iommu_hpm_disable() instead of riscv_iommu_pmu_uninit()
  in riscv_iommu_remove()

Zong Li (2):
  drivers/perf: riscv-iommu: add risc-v iommu pmu driver
  iommu/riscv: create a auxiliary device for HPM

 drivers/iommu/riscv/Kconfig      |    1 +
 drivers/iommu/riscv/iommu-bits.h |   63 +-
 drivers/iommu/riscv/iommu.c      |   80 ++
 drivers/iommu/riscv/iommu.h      |    4 +
 drivers/perf/Kconfig             |   13 +
 drivers/perf/Makefile            |    1 +
 drivers/perf/riscv_iommu_pmu.c   | 1402 ++++++++++++++++++++++++++++++
 7 files changed, 1506 insertions(+), 58 deletions(-)
 create mode 100644 drivers/perf/riscv_iommu_pmu.c

-- 
2.43.7


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
