Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB3D606A31F
	for <linux-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 02:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q5v9DaK3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=i9SoCtJ8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Bi5Ouq09vDu2pFEl2jK6kntE1L8xe+Y8PnqbWY7Q9to=; b=q5v9DaK31NJ4xp2rklxI3In4Z5
	yOx3PT9cWfsv0ICQr/dDso+/zGjIOhyFWZjWw50Nszxzw/WqeRU4c0PkZF8f8l67nh7HFgj1yfJpg
	0UurQ4bVBLnCiZX/sym7wdNsmhnrCthWeavsjdUT02wwmLE5NRgrWUQYIIdTvHw2PB4nr6yw+g1ux
	xKukHM4PCJYma5sGS+IZwnvS4t5R3M8ouOv/l47auHKKWz5q6HjHREfLodRQBgHxJXxnI58OClxca
	8fEgra2IM4qOqshZ6T1oKS+33NDJS5UunTRElDEZbVY717hDKKicn/cbHlUzWSfq0Dhz/hHVbgAz8
	LmGNOJRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xijbj-00000004xb8-2y1O;
	Wed, 30 Dec 2026 02:40:07 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xijbg-00000004xaW-3TRn
	for linux-riscv@lists.infradead.org;
	Wed, 30 Dec 2026 02:40:06 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-38abd922fc3so10638592eec.0
        for <linux-riscv@lists.infradead.org>; Tue, 29 Dec 2026 18:40:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798598403; x=1799203203; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RJmnR7JkegW/7SBj5PB1B1uevnrponGkXTOAL2zeY6w=;
        b=i9SoCtJ8AYcpzyAYHYbOSp5hYUeiNCqWj3c8S7CPGHHyJkgdVdnMDOa90a375MZYGB
         nXXFWPv5Y3S6Gzs1uC+hZWizvzszVhSoJDuL9EONO1eZZmxsHHb76eHTmGAU4zKxBiqO
         WyNz8tMYrBhbWFKWn2JirdWbFD8VywuilAJUT0xmMIDQmwtU5r4TbNWdhQ/yQcqVG0EE
         WW3L8HsBmdSWdTHj8CHi5nmgL8zzYXRw/ydpVpPRGjx8f6YQjG+oHg1UBmsAcI5L9oVQ
         HBLRldwiVVqSVWsgBwALRff0ZW6EhH8d+7jfcW5AoyfeIu1KprzIMp4ET7lgb1tX5jra
         5Rdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798598403; x=1799203203;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJmnR7JkegW/7SBj5PB1B1uevnrponGkXTOAL2zeY6w=;
        b=1kbZHHGgUDAl5X9Z1fvVBUritVZTJ34RMDL4un1EcAz7ZXyLAbzGKPlO3+zwyyAttX
         aPdxYjGj26LD0aedVRiSqnT6CN4eT/AaQhiLUvuSoLrIaqK8mngS8iBvbceaEhHeZkKY
         pA9l42/yChQ/uYmxx5Xcd1zpK2v/WCFWMnMaYbDPT5KPkxoyWB/9yLKgqPsNLPVqsadz
         qPdzhRbO9r7wDyesJ/Nc2OT73gc5ng64PNxJFfr3f2QagtTXtiXY+/Hg6Dg37i9rjhO7
         dUmWSvdN+GHH/WMRWUXa3Vo2VcFhtN3aoyIvCB7u22KIeVCyhh9/s0PB9UzRs5f/xiTx
         XMyA==
X-Forwarded-Encrypted: i=1; AL+hErEE9TE4Fg0E5XCsb1NU87sVZzZPjkRmIO+SNqD/eV8jnKbfcvmXVVV3qkbFdELOvVgWvpEt5zJ3sWQ7Fw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGcsqYDkmyZgSbD/yjupwiC10M6477LT0OTYkAd9G9mu7fZLx8K
	kppDJ0fLVFX54EJVhUT+ozArR/zH9Q2BU0MN1Iy/sANps9gbkJ0GrPjic2H9r3VDPQk=
X-Gm-Gg: AZFdTZdlWYuhykScKwdrBVIXsqDG6FZGAepxVcWVLL7Fm+cBVX0QgipfBGGZjsPViAn
	DR08x6eh2AjWuOo9C7KIHf6+AUkuSi57G25Frlz4XWzRJDyit+VYH3XpdZKZYd56x9GhYdBL1Su
	+8NRNAQHyL8fvkRActDXJyr45hG+Lv5MFhLLkVeuLlYfDe5fpjqfRoztTQymZH0MxlmpWWI66nd
	wjC1iAdPpVYj8Q3OY/92gSqTJBqCCsI0AwuvlHZH5yZeUjf60SpDJfA4LbcTuFbzgsT1NZZYTQG
	YOMro6MkwbBniJO9PUfI/D7bivI02KnsOpZ3Ggr/2VlrO4U9HKkUibMhgSYT+NlZtCk2XoAA3v4
	391TvCTRq92yr7lXiexXMn7q4Nn30jpUZlT0d498WwQdzbKaf5qdSFImWK0QWTymuMImwEb6RnH
	Q4PgRbXQG3nvgE6d6JQVQ1JiLbWEt0MsdhXalJbKipVXDGxn/L+yfVAPu3MQGABXsl7RLghjNWN
	shWrEl1TD23wX0WqofNkhe1nFv0eG4GqU8cCk9R9sbmuuJCmadC4Ecw+0Q3f8rvMxCzghL5k1Rr
	0Vi7HEBFfMV23heyqbKDNBMSqIGlJiN21hMQGbKEFrI7n6alm3QMSdEKVo8iG04=
X-Received: by 2002:a05:701b:4651:20b0:1c5:ee0e:cf12 with SMTP id a92af1059eb24-1c9b78e390emr24667264c88.24.1798598402541;
        Tue, 29 Dec 2026 18:40:02 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm92239778c88.15.2026.12.29.18.40.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:40:02 -0800 (PST)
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
Subject: [PATCH v20 0/2] RISC-V IOMMU HPM support
Date: Tue, 29 Dec 2026 18:39:56 -0800
Message-ID: <20261230023959.2339566-1-zong.li@sifive.com>
X-Mailer: git-send-email @GIT_VERSION@
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_184004_895564_4B31BDF3 
X-CRM114-Status: GOOD (  21.05  )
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 drivers/perf/riscv_iommu_pmu.c   | 1400 ++++++++++++++++++++++++++++++
 7 files changed, 1504 insertions(+), 58 deletions(-)
 create mode 100644 drivers/perf/riscv_iommu_pmu.c

-- 
2.43.7


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
