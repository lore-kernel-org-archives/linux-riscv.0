Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ECDB606A324
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 03:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a/+mCIdU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=CFfHU1zG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XBe7eoe0aO3PF2eusHLRT640T0HCCIbYrbC5lh2FgtQ=; b=a/+mCIdU+LtMhI79rQfbAbSSNH
	OYogRPqbTaDYTz99SNApL3EJNd7R6e900DvAoQwIYIRMARgZXhPY4tPG05cDTo54YzH+92l/KD3Ns
	yRZLiAm0ZnewWgauUGVb8nH8kMjqJdKN6mzT7XmXt7AnXE9FzUBPTE323hidhv2N3i+WXNRDiryRA
	J1w++1TV2LfFML6jlAana4LVF5PAueA9ZAJX3q5OxcCw84BZ0cQnm3aLFq3uMz6yYAsOZOgd4kfgK
	4zFSioOfZhDWMpQ5Ch/p+pwIOh1MIoBo6wJh5zgJMlyM/S7t8w12onsUWBaACbFprAvFkHEp5WGb4
	HkdTlx2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdJa7-00000009Z4z-2PKv;
	Tue, 15 Dec 2026 03:52:03 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdJa5-00000009Z4B-0j6X
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 03:52:02 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-38431138772so334883eec.1
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 19:52:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797306719; x=1797911519; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=InrY1Kf3seZWHaj096jNqKOGLe3J6AER85HpDZ2kgpI=;
        b=CFfHU1zG7Tgmpd1AZfvFjmpd0S/tfSVfsYUBEERLYhg0pY/lcwskL3CUYneMHPXr/l
         gZs118Ca6sDssXQRbmzic0zGu36gjrhFo9Nsoyk8/QqFg/tTcSEvvoRHJ8ZQm4bLOtLg
         parJNgs3dxPsZG6VTt9K6BPR4EChQWLLhC+4LXIZJrZq+ihvtuxv8WxzP6oqUlQ7m70k
         3GFhxoR1/luIREhqLitHfsCSTwwc/LPcwFxc6PKfonaVa0yXvPZe9HUxV/Q4qV5S/HYL
         nU+8C70qBwX9kf3bQFmnwoR4HS3dWpBqjAm+EdDRZE1NAy6bfO3ozrilt7xvs+iTjmZG
         2mnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797306719; x=1797911519;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=InrY1Kf3seZWHaj096jNqKOGLe3J6AER85HpDZ2kgpI=;
        b=Ko1yds9hoVo956b9N3FCxrnIw+mLRdPTTT1KuGKwwRxwEafPMPyvioRTS3McJN90gJ
         k03YKOrtghLOX2KQBK83pRLrFs/tbQ8Z5S58TafEQDpxcsY1N1laThid7JbyyF+Fr1nn
         F3p/llrY6RB3qQ7mubGmOsgI5utAsDXk5zgeci3wq6ZlmDj/FALcVYkyoOeUOizW2Qs3
         0s1cQfMsETgawwACDhnf0I/Zv8FDJrFseKbfLNyR7z6iDZbxUY8btpdSJfK+bR6aHD4d
         qb2HoH1O2JIasfT93tNwNsLL9+t7EvnLhpXmnGV60Lo3kRcl23H9CzUhL1JaumtC13Rt
         r7Tw==
X-Forwarded-Encrypted: i=1; AL+hErGHmpmkM8Ly9yWo4Ggs/TGyxMCn/Vwj/6t1ci+2UrHtRjuZ0hyPFLW5Maos/QoaoiXkdyvHnofBpwX5Og==@lists.infradead.org
X-Gm-Message-State: AB4q+uE7unetrmMGYdLR6s8KgR+6X6/lsM0KnqCW7jvBcKVYV4HYrn/h
	WGxJg3LyFEYVDlcgUZwQnidJBEYEIADIEDRGVA8vkNrPQTXBX+1Zn3/HEoR3fJBMzlQ=
X-Gm-Gg: AZFdTZdtfxo8fHldO3h43y9ClQrhYIskXjqu80IZ0hc22+x6VzZ6QX7Vfq9FCqCWMW9
	vli7dPsUR7cmS1ScEOiloELs4fRReGZyggTwyd61W/TPbTcaLi6CXuT5XyjrG2b3DGpWI8YDDGJ
	1jDUa/T8pVEZ8toWA6OHN/vUPNPAbktckCcgj2gVaNXECc+n6OkNfjRHqErJV/uhiSopFXn/Xz1
	pcdEBtgYsgu041Ecu/1Zkq3LoECGjoUwXJu+GNPxCMyZ0CHLGhj7S4UAjxpXppUPsX++3nYsqL8
	DATJrjezgMv9VdLqviS52HpwHGfaULUvaYRGCprrjwnt7F79jNqzTlI1uUCp0ZRpx4E6VtACTww
	86ICFj7SHJd9N/vGRX9tvD+l1LYJttfoXoqFropTVt+Gu++JX2WAjBg3S25VtS4bfj3X6KgYi+g
	mp8fEH9NCTRfG0L6gUtUkZcLLAw6ZT5Jnz8nJUeXWyPejucSdEps2fyLN2IKfUKEg5p1/El/aph
	SEbjOhFj7fppeDCKNM8JFumORHJD+lMZ80WV0o3uDwNTmWZg7NII5zRpDIAeoyNC06UIILlVqc4
	HgqB2uXLEFhgMG8F4diMC0mvIc9GYUlXXZDYOGp3ig==
X-Received: by 2002:a05:7300:8c14:b0:38a:654:a30d with SMTP id 5a478bee46e88-38a40a8cd38mr994108eec.6.1797306719480;
        Mon, 14 Dec 2026 19:51:59 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm1726943eec.22.2026.12.14.19.51.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 19:51:59 -0800 (PST)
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
Subject: [PATCH v17 0/2] RISC-V IOMMU HPM support
Date: Mon, 14 Dec 2026 19:51:52 -0800
Message-ID: <20261215035156.3008945-1-zong.li@sifive.com>
X-Mailer: git-send-email @GIT_VERSION@
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_195201_230748_C65E71A7 
X-CRM114-Status: GOOD (  27.92  )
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
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

It seems sashiko-bot is giving conflicting advice about whether to add
a lock to ->read(). No matter if we add it or not, the sashiko-bot always
suggests the opposite:

  - Taking pmu->lock in ->read() (which is literally the diff suggested
    here) was in v7-resend. It was rejected: a BPF program reading an
    IOMMU PMU event from NMI context via bpf_perf_event_read() invokes
    pmu->read(), and if that NMI lands on a CPU already holding
    pmu->lock in the IRQ handler or in ->add(), the read callback spins
    forever.
  - raw_spin_trylock_irqsave() in ->read() was the v13 answer to that.
    It was rejected in v14: on cross-CPU contention the trylock fails,
    ->read() returns without updating, and userspace silently gets a
    stale count.
  - The lockless form is what v15 and v16 are objecting to.

So the three obvious shapes for ->read() have each been rejected, in
each case for a valid reason. That is a strong hint that ->read() is
the wrong place to fix this: the actual root cause is that the
overflow handler may run off the bound CPU at all. PCI MSI/MSI-X on
IMSIC sets IRQCHIP_MOVE_DEFERRED, so the affinity change is only
recorded and takes effect on a later interrupt. Until then, the overflow
handler can run on a CPU other than on_cpu, which is what actually
breaks the prev_count/hardware-counter pairing that ->read() depends on.

Fix the actual race instead: split overflow handling into a hardware ack
that can run on any CPU (clear the OF bits and PMIP, record which
counters overflowed) and a software update that only ever runs on
on_cpu (update prev_count and reprogram the counter), bounced there with
irq_work when the interrupt lands elsewhere. prev_count is then only
ever touched on the same CPU, and with interrupts disabled, that ->read()
runs on, so the two cannot interleave and ->read() goes back to being
lockless like the rest of drivers/perf/.

v10 (75c5173ad403) already tried an irq_work bounce and was reverted in
v11 for CPU hotplug races. This version differs from it in three ways:

  - pmu->lock is kept. The hotplug race v10 hit is ->add()/->del()/
    ->start()/->stop() running on a different CPU while on_cpu is
    changing, not the overflow path - bouncing the IRQ handler does
    nothing for that, so it still needs the lock.
  - disable_irq() is not brought back. That line is IRQF_SHARED with the
    IOMMU's command and fault queues, and masking it stalls command
    completion and page faults. irq_work_sync() in the CPU offline path
    replaces it.
  - Both the overflow bit and PMIP are cleared in the ack stage, not
    deferred with the rest. ipsr.pmip only latches on a 0->1 edge of a
    counter's own overflow bit, so leaving it set would stop that
    counter from ever interrupting again until the deferred work
    happens to run.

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
 drivers/iommu/riscv/iommu-bits.h |   61 --
 drivers/iommu/riscv/iommu.c      |   58 ++
 drivers/iommu/riscv/iommu.h      |    4 +
 drivers/perf/Kconfig             |   12 +
 drivers/perf/Makefile            |    1 +
 drivers/perf/riscv_iommu_pmu.c   | 1200 ++++++++++++++++++++++++++++++
 7 files changed, 1276 insertions(+), 61 deletions(-)
 create mode 100644 drivers/perf/riscv_iommu_pmu.c

-- 
2.43.7


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
