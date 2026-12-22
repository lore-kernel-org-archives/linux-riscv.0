Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20AC9606A31A
	for <linux-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 02:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X7TPhu+m;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=VNhFN9a2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=U1TaXdGSfVibAcfTQMEgP/407hapKG5YlKeHi+uxATc=; b=X7TPhu+mjf72zOnqW/8znuOKPN
	7F0XETlc3/raDgl3g63zJEaUnMBeoAxrKMq/XzVspg6LcbJH/aDCZECTzbm+D9XpbndBWIUZewHX9
	9VCJcTvD5U4za22aFwfq6WFMJ2DZz3ZzsUMYQmLml+MAfWBS1vxIUezbrennGbt1MYZD4+MByGkOU
	p+FlMFepfVLUNSP0mwMsZsdEDNpBFKP4SrwJSlh3cBciwrTKZHQuOJZ705ZquFuJCU7HrLKZ93K/h
	8gJz1IOc6bSTOrh0SzuxayAsrbf+gD0vNOOxERkaWlrPyjE6NTKqJXRk9/7O5tHa9Qxgubxiq56yV
	qEavqIHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfpDL-00000009SMo-37Ne;
	Tue, 22 Dec 2026 02:02:55 +0000
Received: from mail-dl1-x122e.google.com ([2607:f8b0:4864:20::122e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfpDI-00000009SMC-1wEH
	for linux-riscv@lists.infradead.org;
	Tue, 22 Dec 2026 02:02:53 +0000
Received: by mail-dl1-x122e.google.com with SMTP id a92af1059eb24-1aefd1bf74aso312090c88.1
        for <linux-riscv@lists.infradead.org>; Mon, 21 Dec 2026 18:02:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797904971; x=1798509771; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GAgNuo8ny3s/3WgZ08v0U/mZxzvlPwt3wMdmlRbckkQ=;
        b=VNhFN9a2F5X6mRy4rGuKA1hkCeOp2ik5I8yrx4j85lCFqtO+ItB5m6pGmxsYoFfCg4
         BGZfuwnJIRRGsePb+5Rcp1Pub2nivAh1qHOAI5w6rfvcpDGVkhzYUDr/owacfCZxpRGo
         6tQkd4w4RlOWRcMxUQl/UE1lt2O8X8GbEe5csjjHzDI7XTlL0NtaBowTX9qjlJcMHRxb
         SvJQ9KAT+PLW7DlYwl2Kp+V6F0astFSq7NMvfSHKoXlNKIRA8nGvklNOdPQAwJpar9mS
         tNZadkfZe5spD7BK+vI93gR85pdjzv1+sGThvFPAhy+r0/EzD+DD2fMuf1k3+RSuiujK
         d1zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904971; x=1798509771;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GAgNuo8ny3s/3WgZ08v0U/mZxzvlPwt3wMdmlRbckkQ=;
        b=NiPxo/SGzKPpNWfcuTHqOUWQAfHfPgAoh33YXwhs1bkb8xk7jzeeoNZIddZXDNwYKn
         GKCjPuROkmxFXdkB6bMXoe/tmjdh/4RhQ1sgejZ8ZdL9KRVIzJNht1FIcp0PbJrWKY8H
         KVonaXznsSBxW177G4whLdZxGiQQQRfNAWl+E1TLCd/0oQJlOen1qO5XdCtFmhHAWpGM
         JMluLHTeBb0H2w5QQcAReMjP1r4p+vuGMh4sslwtJWjxjl+AlVUBFShF5519df1D3ar7
         rBsW6JI06EEejyZHLh9VN0vE8IhGxZdAOZQY9lAA61KC8uTq6doISCoXltnS3aWpHOk1
         sUCA==
X-Forwarded-Encrypted: i=1; AL+hErHsfXcxZCAO93O7o0qmj3BnBmIyi15meqXAmbNXQMplDeGDuOcMJfwoSE72wY5UTgZ3b4Acc0wWobkucQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFqylQzLVlTxvSsF3uStG2lkyyhbuot9+uqqIdyWO839x8ikDW2
	d6c8xCfGqdYLoFK75aoFhOgD/0cuTgFO2y2T+HcueeYAK97oYstuaB7sxLEB6EABUxk=
X-Gm-Gg: AZFdTZd/gNVpP9lyE0WkB0YNsrvv+j7Ci11x4CAlcSHrHydR404jipaSFvhElYWslfk
	FLEaNkZVIBPn4eiMHmm9c6QByQ7eGn3o5PCz1+6g572vooD2YAeW5kJ/975FszWRnfUnUJMBxKL
	KGOhjG2c3SilopHFadxgEk8a2laYlap7Jf/Q0iiPYF9ozvEUcmMaukRTdleS0WGFbanW/vGB8K8
	9FeQEj/8/Z0Z2Lu3rIFcvEFVqvNnUrpSFIxM9zeuWroRJ1tl93cFTtrEcWd+KwbN4mz3mIv6LOt
	JRcuAL4cWWDbx5BF+pmtu7lAPUYcDLEmHGqy8Rq9Pm7359SMj172G6CRFkJDNvjtwyYGWR/S04Y
	Yvgr/GHd2Qmzh3u0Y/0uP2afWRAqWPBVuvNEqEwKwerusrhd9d4qPI40ZI3jfuA36BD2I55dsUx
	q1kzsACvhBO9LqvWOPfFt3IL5pYR4oU42NIDSiaAPJL0ofAkAKVjTjHY4S0KaFarnUFuAxR4T6A
	ysqT6GQfyOirCshXtW/l/MEVj6cTuB9lYUg9WxuVlUsrSPhJ76ZGJX4ex2/EIRuRqGm1DJuBzYz
	bjqNLswRCDT0U4xMZQ8sDa49jZsH72uEF8zAzIuFhEGVqwHLwJZ+TYKCr3d/ffc=
X-Received: by 2002:a05:7022:28b:10b0:1b2:6b17:28e6 with SMTP id a92af1059eb24-1c9bb0c06d6mr541739c88.9.1797904970737;
        Mon, 21 Dec 2026 18:02:50 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm28502979c88.6.2026.12.21.18.02.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:02:50 -0800 (PST)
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
Subject: [PATCH v18 0/2] RISC-V IOMMU HPM support
Date: Mon, 21 Dec 2026 18:02:45 -0800
Message-ID: <20261222020248.80240-1-zong.li@sifive.com>
X-Mailer: git-send-email @GIT_VERSION@
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_180252_530391_4C409BA9 
X-CRM114-Status: GOOD (  19.29  )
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
 drivers/iommu/riscv/iommu.c      |   67 ++
 drivers/iommu/riscv/iommu.h      |    4 +
 drivers/perf/Kconfig             |   13 +
 drivers/perf/Makefile            |    1 +
 drivers/perf/riscv_iommu_pmu.c   | 1296 ++++++++++++++++++++++++++++++
 7 files changed, 1387 insertions(+), 58 deletions(-)
 create mode 100644 drivers/perf/riscv_iommu_pmu.c

-- 
2.43.7


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
