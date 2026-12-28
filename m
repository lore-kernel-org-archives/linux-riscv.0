Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CAC6606A31F
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 03:41:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MYjgtdxJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=AjUd3xd1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Fpbhb8CzfN/uOTXi1g+vniKydfH4wNbxEhA91yoWD44=; b=MYjgtdxJjkvZy2mGpId5pvmVB+
	j0FBEYdQsd2JmljPGqS+Zzz0EjM8wS5DCvJDKD0BVtYcyeh47i2OIqihBp4EikqpNamde49rTr+kw
	AotFS02LcLBynfMPqcikGGr4nYAA2r0HDjGRdRXvMl2vkXZLc4PkTW4OkxSg9Hqd3RvUBrX6agObt
	g9+jI1/xpmMpSGxUJzotSMgh2/qW7JaGYYXIay4gS9G4vg06CwXbhuTymaGVZ0mgrvgql+eBz5RHn
	vOvGqjKre/1D2VS1tql+XKF2AC7RTTaiS9hloxX40/LOOVh3uIAcLd9ef52DWNnFOlPwpREcDj0kJ
	E2TC+BAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi1bg-00000001WzC-2dSv;
	Mon, 28 Dec 2026 03:41:08 +0000
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi1bd-00000001Wy8-1hl7
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 03:41:06 +0000
Received: by mail-dl1-x122a.google.com with SMTP id a92af1059eb24-1a3c08d6928so5187356c88.0
        for <linux-riscv@lists.infradead.org>; Sun, 27 Dec 2026 19:41:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798429264; x=1799034064; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ldwT9aesmQZJ/VyjU6pZxxU9cAz24FsxhS76isiyB/o=;
        b=AjUd3xd1m4QMSEFlQt3O3BOVnuXgXlUooGj//C10GpgumnT14Sef/Wla6sw8YKQ+6e
         aY/2yrGCvyBnPuu1fu62t3Mw492o9tHpP/Pe5xCwej/P672jP/I7lNputWKwWv9iwVY3
         afmMaaEpe65cxRWISekOst/viaoIeYfJ6ggNL4kTTtmT+Z8otv0ZXN2z/uEa0qhAIX6z
         LVB5lwuaYwwGvOjutJD/I+AXeW1UGw0fgPuEvITHiFwFqPRZ2n7qvJPzknBTx/z2ce63
         2GB66VBOnMB1jQzazmJkKuMX7PGDs2NV8CaZfP1CnZi15M/a6VjCF9PbxtUCmgORbxOd
         ewjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798429264; x=1799034064;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ldwT9aesmQZJ/VyjU6pZxxU9cAz24FsxhS76isiyB/o=;
        b=zlk6d7Y3F/0yyYfrMrF7PAmBVWid3mC2/5VFf/S2sFNAsfs3F2dn9qz0dGg2wnou9T
         h4o+yQt3xS6y/XfrERI+bjfCSKsL5gA6mUNnR/K2PbK8wcDNg4DwdzBuwWmkXQ74S+l1
         dri/9n6DdsZWpTaLkH7eyynNQIVRqRX3azL4aRGnmKHjoyTGGbpfOoJbGx7WNO302OvW
         X0Nbuh86mcjvTk7TH8JLEqiy/RdSvWgb96g54iUey1kbivDrTDS1FR/dA9K62huPYunj
         uyI2JMD5UgnBIz7Ed0begX+KLMmlh8uj0xT4pPfydoBZ+JSGYXfB/VojhwdXiwJqNiRq
         Nrkg==
X-Forwarded-Encrypted: i=1; AL+hErFTGZoEphRWAlXhu3U7kxlgYMKWhKwQd1w6LN34Cztg4vPcnp+JcCiXDO2+3E2FacD9L4hoNtZWOfM1dA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEDclXNjRcHFPuzJO/C19k1I7XHtOZR3RoOl9brHLHA6Jzc3hHO
	MdDVUySKU2zMoR/EcMOZs6oKN9/EUg/6i9ABX+QrkC9Yw9uPofWhilWIC0J1fAqubKQ=
X-Gm-Gg: AZFdTZeWSoEpvAUUikt2oymy104VCFpp80vUaGtZ6Y72+hKF28ACE/HPsUkuDf/7nc4
	52EaHk4odDRMLc12V2Xq4psPTzPGeCPYfl8hEWjD2P1PNWQt8HKhwlTWFhhy0Ua1bCdcW/3qZnk
	yIlR4g0x7jvSX1OGx+3hED27yGCOQw4ThkmV09nVPUPNGzvYo3MnMU6F9W9bCO2t3sK96ITwqvC
	o0LXR+r1OdYbxRcxe7VxI4jGqkbbHguQ4Cd74SigXuf08l3YtNBzgoMvX+qJaN08KM17Z+GwUrP
	DbWfAE9X8j8fHwMv5D1JMRcdmS4+yfzTf8FmimfmcyIFNDx87042U0SGc5GPE9daQddSOlwR9lW
	6+N+/s/NmAP6v8GJrZp85LEG2VGuqBe6B423SMj7tWSrNPVxuJqeM5XS6OaQto5YpoAPBAyFjZu
	boj+hNZ+jhIHiK4rRLeOVoEQsejXR8HeuGs4jVfdu7HpjgZ7Z8YghfdyljsEXzkQsVjtdThQJBW
	w1xCWe0edpmX/D+QVzmpWHx/UtnmiabNpJLRNb96Dr4d42RbY5jNzDp1rENFIPwmqxspK/sMTCe
	9RUgdkPhXA0wI0TIDJ+4A7ffUFtK+9wyxOJlxapPOGFVCc7GYaQ3T78MfoNKYss=
X-Received: by 2002:a05:701b:4186:10b0:1bc:64fe:a247 with SMTP id a92af1059eb24-1c9b731bd69mr18361121c88.25.1798429263782;
        Sun, 27 Dec 2026 19:41:03 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm68811164c88.2.2026.12.27.19.41.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 19:41:03 -0800 (PST)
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
Subject: [PATCH v19 0/2] RISC-V IOMMU HPM support
Date: Sun, 27 Dec 2026 19:40:57 -0800
Message-ID: <20261228034100.3734698-1-zong.li@sifive.com>
X-Mailer: git-send-email @GIT_VERSION@
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_194105_460046_BA4D9721 
X-CRM114-Status: GOOD (  19.59  )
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
 drivers/perf/riscv_iommu_pmu.c   | 1344 ++++++++++++++++++++++++++++++
 7 files changed, 1448 insertions(+), 58 deletions(-)
 create mode 100644 drivers/perf/riscv_iommu_pmu.c

-- 
2.43.7


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
