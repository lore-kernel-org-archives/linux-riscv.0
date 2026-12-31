Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 990A6606A68B
	for <linux-riscv@archiver.kernel.org>; Thu, 31 Dec 2026 09:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pv/K4CPy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=SFXcrTAv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7eeRm2Wo93nEdm02DqsJQfFiQxDbjPlCWjhjkMSMgm0=; b=pv/K4CPy3URFhY6wCH5CGPbyYR
	h9NDdWas+pZr/5TVd1BMXVDSOf3sFbjbVIhGg2yUF95zXJGsV8cbkDC559xbrqfmawX6ubqZNLuhk
	EZ200akpd3omY1DkQve5iw8c6bya3gd96LqKlm162JrD5Y9EGJrfD7572EKtAJmc9AEUd6lJaZ/xs
	F27jhWpj4jsMKOvpxlfFpUQufZwwjf1vKo1OgRMhvjPprgQi0sq48C5yu7KTuC9BVEeVLqjWDWe2b
	q3Uo1j08jgPtMAgsstZPmHPYMuKKN/XVNUqNkvaTIZzYk9/V5IP0WUGI76Qddo37xFKtkjBtXCCIS
	Su8QQKoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCjI-000000078NG-2QHW;
	Thu, 31 Dec 2026 09:45:52 +0000
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCjE-000000078Mu-3FfL
	for linux-riscv@lists.infradead.org;
	Thu, 31 Dec 2026 09:45:50 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-38ab327ff1bso5035708eec.0
        for <linux-riscv@lists.infradead.org>; Thu, 31 Dec 2026 01:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798710348; x=1799315148; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vTqLEzrBsiISVw+BIofsaRZ1YbGVOg8HdKES8bFiYLQ=;
        b=SFXcrTAvz183xdrVB7tgH/QZHLaF5/7P5a+Mfq04wg+tEl/yBM7svQ+sSBQWUuS9V2
         4iCeaSWOKt7Ja4PI+MBXhNVzWDGHNgys5iNr1WT0SNsuug8/eCezWhXXGD3U5PL8X7Q9
         NG2QTWbosAXT7u4KDoyM9JhgrKsdch2ZUO24Uu+F7jhjyLx0tYP20sMVfPkhMwI1Np1X
         03b21W2Va0tvqhWOp+dfxXHPnIaS+TRiNCYaf8YAOvBwae36+v9cJZslL/lm7sHhN90k
         WlVjnRXdb5zAioDIDqy9fIAkSZ6yFWhyEZqDoXVDwrKNfZAvIDhkvRu3jGonmDfD7CC6
         l+6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710348; x=1799315148;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vTqLEzrBsiISVw+BIofsaRZ1YbGVOg8HdKES8bFiYLQ=;
        b=z2JZeEMdBR9iocpW0t1a+DaMFOln303EDB+VhnnCjw1YXVmR/Y21bldBI+iDlxVhmc
         r7VxFVIjqpeHu4n+txLXauBLMKQEZiKgxvS7oc0w+8mh8mYa2mRCvVVlhQNw3f49FPW6
         +tcDvv+40rQEjnugJP/X0DyceJqUBEuz50dP0uXqyTvOSaN63BW9/hBCRfdUH3guD/C+
         6i1Fe+iP9+5vqOuOFklnaVdJ1yuinq9nHWnHRArGhoODrBkg6bz4L4oqtTONcCLU6B2h
         UeYvvtrElyBc36p7dFUET6B1KMh5/rvPjkPW0iBunsNWs5vq6Xuy1fGeySTUqGARQjD2
         aNPg==
X-Forwarded-Encrypted: i=1; AL+hErGVe3d2LuHz6qN2K2yLuG+UDGrLokXK6lBmTeQRh2FtEj6hzhuaD0yAM/opg1PjS1v+AmKoLkZ0CAadZw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGUlE6kkSjzT8OZ2PN5LhmthNpLHD3K6P6rPZqDL8ZZsgQCreUJ
	WxSXSFSfu+xlAgCFff+ccqXphkNmRSdWlBJ40bPssNFTMARQdOiVoagL2Sufpi/kjbw=
X-Gm-Gg: AZFdTZcVQls45/Oh8Iq8Hw9D/YYTKLJWgFh1IuZh4I/G0IIQ+71zmtdrE6KWXLcfNnC
	0ZaGf9e1xl+1Kq+1cp6cViUxtqpUpHGH2LYxk7wNaWO+WkE9jXO3aqsY5aun68AEgK5k2EjJt/n
	lprf5nVQVYhIOzJIDfmA/eI3c9I2J7AOJNqtglx5XUMZX4eLn/8GcUh39GNEOLK/ikrmJOhvHW/
	mYH1F91qDiOcnfIsOb1XRjyQC4rSGwXIlnKEfYyA829n1PWbQVnNBZc9EgHjaZz1HXWbX8Jp3Lb
	pDjEMxq7/yNVSz+ThAwekq3SoiPuZeWoPTjcDC/MOZG7EFzLALM1dP+39Y88iwORn0TcEmAy08U
	V/5rs1NkKVOSLDQHimc0fv3hLBSX8+MqERax6QGxKCQiBEzwMqcWkwJWDns9p5/6ShH6hBs7J4u
	JlC6Fk0+kuBlEHZGWTZsDdJaMXhdnFZ9gBxb/+NSRT16jZNIYAreh2Yy1FVbVZ4EaJEUuqeDcTA
	iKUY79f4TlGv/co7tbq3zN361n+YQdni3P90Wf31y+rxJOucG6a++1C06VddDHaycaNP9MD2NMU
	4ksSSPLS+J5iDnIiP/uBLY6PpEzMEauCfzgsrSDQfcP0jScCuEUjA5aFSGa5qLz07XtxdIvpGNQ
	+YBrHve6nLlkWiDFe2N5t9GmBhgz4
X-Received: by 2002:a05:693c:a8c2:20b0:38a:9d80:b4c4 with SMTP id 5a478bee46e88-38ad34a9506mr30343596eec.0.1798710347719;
        Thu, 31 Dec 2026 01:45:47 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm68901157eec.27.2026.12.31.01.45.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 01:45:47 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: Atish Patra <atish.patra@linux.dev>,
	Anup Patel <anup@brainfault.org>
Cc: cuiyunhui@bytedance.com,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/7] drivers/perf: riscv: Fix PMU counter restarts after overflow and CPU PM
Date: Thu, 31 Dec 2026 17:45:35 +0800
Message-ID: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_014548_820010_6AE8EB0C 
X-CRM114-Status: GOOD (  11.28  )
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Happy New Year!

This series fixes how the RISC-V PMU driver decides which counters
to restart after an overflow or a CPU power transition.

  - A throttled event keeps its counter while it is stopped.
  - An SBI START request can fail, leaving the previous counter
    value in place.
  - An overflow callback can throttle an entire group or, in KVM,
    restart a counter before returning.
  - CPU PM should resume only the events it stopped on entry.

For example, if A and B overflow together, handling B can throttle
the group after the driver has queued A for reload. The driver now
checks which counters still need restarting after all callbacks
have run.

These combinations are easy to miss in routine perf stat and
perf record runs.

This series applies on top of Atish Patra's v2 counter delegation
fixes [1]. Patch 1 is liutong's snapshot restart fix. Patch 3 builds
on my earlier throttling fix [2].

Patch 5 uses the regular counter read path if the snapshot write
fails. On RV32 this reads both CSR halves. The current KVM handler
subtracts CSR_CYCLE for both ranges in kvm_riscv_vcpu_pmu_read_hpm(),
so a high-half read can raise an illegal instruction exception. This
also affects ordinary live reads.

Changes since v1 [3]

Sashiko's review of v1 [4] prompted the following changes.

  - Patch 2 distinguishes a failed START from a temporary stop
    during overflow accounting when enabling user access.
  - Patch 4 preserves the result of a callback's restart attempt,
    including a failed START.
  - Patch 5 uses the current overflow mask even when it is empty.
    If KVM stops the counters but fails to write the snapshot,
    the driver reads the counters and checks each sampling period.
  - Patch 7 preserves counter zero's saved value when a single
    STOP reuses the first snapshot slot.
  - Updated Fixes tags in patches 2, 4, 5 and 6.

[1] https://lore.kernel.org/r/20261228-riscv-pmu-cdeleg-fixes-v2-0-b89216655b07@meta.com
[2] https://lore.kernel.org/r/20260415032017.10712-1-zhangzhanpeng.jasper@bytedance.com
[3] https://lore.kernel.org/r/20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com
[4] https://lore.kernel.org/r/sashiko-outbox-292542@kernel.org/

Zhanpeng Zhang (6):
  drivers/perf: riscv: Restore event state on SBI START failure
  drivers/perf: riscv: Keep throttled events stopped after overflow
  drivers/perf: riscv: Track counters rearmed by overflow callbacks
  drivers/perf: riscv: Resume counters on an empty overflow interrupt
  drivers/perf: riscv: Restart only counters stopped for CPU PM
  drivers/perf: riscv: Preserve counter snapshots across single stops

liutong (1):
  perf: riscv: Fix counter_idx_base in PMU snapshot restart

 drivers/perf/riscv_pmu_sbi.c | 226 +++++++++++++++++++++--------------
 1 file changed, 135 insertions(+), 91 deletions(-)


base-commit: 5789f030ad976beaa78f5231fca6a6c0409853ea
prerequisite-patch-id: 204b27315907f20b7380e5114406663192939df0
prerequisite-patch-id: 137c0d6208e22ce0edb7d613e99ab54b5c54a14c
prerequisite-patch-id: 27bdac83efaabbee0fc856ad6cc1457acd5ab903
prerequisite-patch-id: a2b4c648d13ec9ff8208ec0abb66286456e91852
prerequisite-patch-id: 002ee57a7f276b240d7f00f2ccd86365e10a4eec
prerequisite-patch-id: 7c863ef7eb6a5f453a978b8eb72bccfbb0004ee7
prerequisite-patch-id: e65c1846e277f31ac06ea99917b0f028c85d6807
prerequisite-patch-id: 450c9714708f8e12bcff85f12f501f3d9b259f15

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
