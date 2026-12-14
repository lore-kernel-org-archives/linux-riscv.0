Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22754606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 09:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0om3EyIE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=MjnhrH0y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yvm0Vuj3syd5tD246e/QYyQ/EdcoCYre6N5RP0DNpQw=; b=0om3EyIEwScM4xYy+pK5mw/Fnh
	5M2zNdaWd/b16uNDi/2lXuwT/gP7JN4+LGW+FfMYE0QR2Dm+Z9c5CvvrQDfmmZLw62Ts31P9FPguU
	2zNskxlgHDOEQ3KODUMIsMdh8pHaZCtkRApPp9sQAbeFC5MQJaVGVXjMfQwO0xnSdH5QUdVnvLaTL
	NiNGdirH+I0VDEVQOybo68kYfB8tUtLpZkpH6E0XuzHQXyYY3KCv04H329wxNjTrp3ZpqbcIkCXd8
	fTXlCcQsZHvJZj9UA5ukrWB2WXJiyNk7tRt4Kdy62nCi8LEwDOZ8oD0Kanlz2cYddSk623kGHV16R
	OV3MVGTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2q2-0000000726w-1Feb;
	Mon, 14 Dec 2026 09:59:22 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2q0-00000007255-1K91
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 09:59:21 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bd84544573so5140335e9.0
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 01:59:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797242358; x=1797847158; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HcuzSiGIZIzMz1kxvEhP4qgQwRGNg4/CGjcxLJOtbL8=;
        b=MjnhrH0yH5bD4GcGueVvUblKA5vsOWmhIqLYz/zF36Uy+6P1LUIc/wINRJ6GziaPC/
         TzElB2YvdfD1heszhGBwXt+3fIWnwl4jgkaO9HNi1Y138echNRcvSuO6iqiExmAO6Ac0
         k4x8eXFs8ETZLtVFWzQrgjJssLUUlZHb/F8pXPiL5JEHbX5qqOX+aLzPfKpmiOYKXMz/
         UUXX3IK5g9JopXJhF/vivvh0yYQIgz5G5PPPm4VlXpp645Dlsn1XmIIIVUycwu+1Zy5x
         qh7pcxemwbhC83vTQ/MAqIi91nMo1rdGiaC5Tv/fA3qE9FO6WxT/IfPZGKkSs9kR5kTL
         45yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242358; x=1797847158;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HcuzSiGIZIzMz1kxvEhP4qgQwRGNg4/CGjcxLJOtbL8=;
        b=FZDEBb4z1DQ6cHdUa1Y3e/eW9MCG3x4Pb16uZeb8bWlXfXNSec+mGEDwYJC22C0gkf
         GBi+bJkj7+BmdXrbvSgFhnn/0EkFys2BRGSkAat7axl6k+kZMyZI/70deKuCHuZX9dIm
         Xbtp6xk+qFRc999rD1EucWiYgnpOBQyPIv1oycCuOhkmX+961j7lnc/IEPOs6a6TuaGO
         kkJn9eUkCKdS9pOs/YWga4uPWeDeNowx1B93P3yVQDkzirmUkIjLsjymJZ9JdnQQ0Ndc
         EqDBeKn/mBPSRsP64Yr81JIrY9IZSSrp23HKolr0LEXN4vZPMdWRd2FuUmH3Hu/ax35K
         Knvg==
X-Forwarded-Encrypted: i=1; AL+hErHVc4hBvLoLccuZluu0YzCknIqDW52rSmb6DoScVnaT+ovCjwvDbCHKaIFG+YBzs3Kw6bPyOVqGLx30Vg==@lists.infradead.org
X-Gm-Message-State: APuU4Z8rO4Yu0AlsXOf929uWfce4PO+I2fq6GUdlsWT96+EUK36xrJNw
	w5DEaz/vK118t+syEV7PtCdevMm0t8gCETLfxfRijBFW8GqcuUkbG6gZaoAZxEU959M=
X-Gm-Gg: AZFdTZf02otw9gBejiALoeI7KDuA4ZO1sB2qQ5cHn/qfZp49whr5rFQ2D3w3lJq8ufZ
	sWbEzmt3F462by5PflSv3V9vr3BU9x+r10fWEAA7u8UsH6EI25AC2nZJ/E3MjO4SvQ2a7Cofxf8
	ZcA8x1B3fAP0UnZi3jh6riBMyjVA1hUbA0WprLp0P1+xOXUxyzOuxw8/oMN/AFcPPUDqnA0CmXF
	h8+37zfW5LWR2tRwLmCU2Fpmsd3ACC3PJrUTBUWv5cpYpqJ0+32SO5ShhyASMpyIyJOsRGrO/0n
	ldGUNZUa5rXDRaxnv+IBaLBFJg4g7xC0OV/iHd4ohNnikMD0hsEbCudQD0gHxTRTMrdOFCIkN9/
	iGt+gEq3wUKqems5aaQV/22+M7Tb+9VeD1VmB+dsL/NXVS0nnHX4DQlbGkjUv69XthigSSuzIGL
	6HZgmjrtDubIi341CnwdyIgh5sGo8H5D69igRBLXy3M+h5Bn7XbhICbmLCT+dt5DmchwDcUirE2
	Qxk/3bhawdsY2dJX63UoiW4J+vDENS9BPOUa4lPkyElaO9w0jr472r8RQWsZB2IX1xvz7GAONac
	TwbkPiGDdxOnILp9CAiNXIWca53r0Tl+2fdAz5Ql8jBV1Eiuzipnk7gIlXQ3cJd3oE20K+0JNX4
	pvtFbkt6uPeZZ33VAItWvCHJdRyw=
X-Received: by 2002:a05:600c:c4a6:b0:4bd:831c:e8d1 with SMTP id 5b1f17b1804b1-4bd831cf3f6mr36477135e9.26.1797242358269;
        Mon, 14 Dec 2026 01:59:18 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm9988088f8f.21.2026.12.14.01.59.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 01:59:18 -0800 (PST)
From: =?UTF-8?q?Imre=20V=C3=A1radi?= <varadi@v-m.hu>
To: Yixun Lan <dlan@kernel.org>
Cc: Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Shuwei Wu <shuwei.wu@mailbox.org>,
	Andre Heider <a.heider@gmail.com>,
	Vincent Legoll <vincent.legoll@gmail.com>,
	spacemit@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-clk@vger.kernel.org
Subject: [BUG] SpacemiT K1 (Orange Pi RV2): crashes and hangs with cpufreq-dt DVFS, stable with a single OPP
Date: Mon, 14 Dec 2026 10:59:14 +0100
Message-ID: <20261214095914.40797-1-varadi@v-m.hu>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_015920_379521_39CA1FCA 
X-CRM114-Status: GOOD (  16.03  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

I am reporting crashes and silent hangs on an Orange Pi RV2 (SpacemiT K1)
that go away when the CPU frequency is fixed. Since the CPU scaling for
this board is now in mainline (k1-opp.dtsi + cpu-supply in
k1-orangepi-rv2.dts), this probably affects mainline users as well.

Caveats first:
- One board only (Orange Pi RV2, 4 GB).
- The kernel was 7.3.5 with Armbian's SpacemiT patches plus some
  out-of-tree additions (watchdog driver, Wi-Fi/BT DT nodes). However, the
  K1 clock and OPP sources were identical to current mainline (v7.4-rc6):
  drivers/clk/spacemit/{ccu-k1.c,ccu_mix.c,ccu_pll.c,ccu_ddn.c,
  ccu_common.h} and arch/riscv/boot/dts/spacemit/k1-opp.dtsi, compared
  file by file. cpufreq driver: cpufreq-dt (dt-platdev, "spacemit,k1").
  None of the Armbian patches touch drivers/clk or drivers/cpufreq.
- I have not reproduced this on v7.4-rc yet.
- Firmware: OpenSBI v1.3 (SBI implementation version 0x10003) and U-Boot
  from the Armbian image.

Symptoms (with the stock OPP table, schedutil governor):
- At boot, ~19-22 s, shortly after userspace switches the governor from
  performance to schedutil: "Unable to handle kernel paging request" on
  valid linear-map addresses (a 2M RW leaf mapping that is present),
  several CPUs faulting on their own per-CPU data, often on IRQ entry
  (add_interrupt_randomness); then "failed to stop secondary CPUs".
  Also SIGILL on a plain "bge" instruction and random userspace segfaults.
- Later, under fork/exec load or just the normal workload, a silent
  hang after 37 minutes to ~26 hours: no oops in the console log or the
  ramoops record, only the hardware watchdog resets the board.

Load used ("churn"): two loops of
  while :; do dd if=/dev/zero of=/dev/null bs=4k count=1; sleep 0.01; done
(the second with sleep 0.05), roughly 100-200 fork/exec per second; no
disk I/O.

Results (measured, same board; boot series reboot the board and check
for kernel faults ~5 min after boot; numbers are failed boots / total):

  configuration                                  failed boots  load test
  ---------------------------------------------  ------------  ---------------------
  stock OPPs, schedutil                          6/13          hang after 14.6 h (a)
  stock OPPs, schedutil, max freq 1228.8 MHz,
    buck1 fixed at 0.95 V                        -             hang after 8.2 h (b)
  stock OPPs, schedutil, all OPPs at 1.05 V      0/12          hang after 37 min
  stock OPPs, performance governor (1.6 GHz)     0/12          52 h clean
  single OPP (1.6 GHz) in the DT                 0/97          48 h clean
  single OPP, later build (c)                    0/36          24 h clean (d)

  Variations under schedutil that did NOT help (failed boots / total):
  ASID allocator disabled 5/10 (4 kernel crashes, 1 userspace segfault),
  4K-only linear map 2/4 (series stopped), CLK_IS_CRITICAL on the CPU
  clock parents 9/12, reserved-memory changes 7/12, delaying the start of
  tailscaled 8/12, removing zicbop from the DT 7/12.

(a) an earlier build of the same tree, churn load.
(b) normal workload of the board, without the synthetic load.
(c) adds an unrelated 8250 patch; same kernel config.
(d) churn load, with the Wi-Fi and Bluetooth drivers loaded.

What I infer (not proven): the problems are tied to the use of DVFS, not
to the 1.6 GHz OPP or to the voltage alone: a constant 1.05 V fixed the
boot-time faults but not the hang under load. Note that every stable
configuration ran at 1.6 GHz; I have not tested a fixed low frequency, so
frequency transitions and the low-frequency clock configuration itself
are not yet separated. I can run that test (e.g. a single 1228.8 MHz
OPP) if useful.

For comparison, the vendor kernel on the same board (Armbian "current"
6.18 SpacemiT build; its config has both CPUFREQ_DT and
SPACEMIT_K1X_CPUFREQ, I have not checked which one binds) has run the
schedutil governor with a 614.4 MHz - 1.8 GHz range since mid-November
without these faults (it has an unrelated NVMe problem after warm
reboots).

Questions:
- Is there a required sequence or errata for changing the K1 CPU cluster
  clock (the ccu_mix frequency-change/FC path) that the mainline clock
  driver does not follow yet, e.g. switching through a safe parent or
  extra delays as in the vendor driver?
- Has anyone seen this on other K1 boards (BPI-F3, Jupiter, Muse Pi)?

I can test patches on this board. Logs (boot oopses from ramoops, the
series results) are available on request.

Workaround in use: a single opp-1600000000 entry in both cluster OPP
tables (deleting the 614.4/819/1000/1228.8 MHz entries).

This investigation (running the boot series, log analysis, and drafting
this report) was done with the help of an AI coding assistant (Claude,
Anthropic); I have reviewed the content.

Thanks,
Imre

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
