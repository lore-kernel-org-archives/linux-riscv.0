Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6958D606A331
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 09:59:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B+adCpj8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=QCfHugZM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yvm0Vuj3syd5tD246e/QYyQ/EdcoCYre6N5RP0DNpQw=; b=B+adCpj8rAu8OyAvMDCt+zlNg3
	EMaNxNu6FZwN59tw4eYqeRgFNGyFFzQ8vRIdIFGYdLTaI1LCwwmASCUvO0OxalffPUsYQdh3y2HTc
	xIp9ZsUh6reWKnRPP5PbdfSSxSEkGOGndW5C+DrlrCrvUok8SEJrr3IGcuijYbe+97jzjqikOZ5nQ
	xEoXwdluY84y22eEjWCm45MC+jnl/zcvOhlI/jY+7lEBV268P7/clOAK8QRdLEEom+GLEEOzHwPZP
	iyNXhoJ+1dw80SkYz5vIs4Rx40FQQ8ZORmlMeANJ5f6FmkbCBm3SYTDX+yb2BSe1l/m+gamqp0NhY
	gvLf9WMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2pw-0000000721p-0iea;
	Mon, 14 Dec 2026 09:59:16 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2ps-000000071yq-1p4N
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 09:59:14 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-48e3b22e971so1413654f8f.0
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 01:59:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797242350; x=1797847150; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HcuzSiGIZIzMz1kxvEhP4qgQwRGNg4/CGjcxLJOtbL8=;
        b=QCfHugZMEryUvWxHfRMkHviFEyw+LYHw60maInZsW8a2iMwkUweY5rCvUjp/EmbaS7
         m3YOGjdRLcqzn18+qw27fgv+G1vYgTdtqqbtZLGCR/yWrL1kv5E32/BUuw80SDJZ4Zz+
         qtLnuSR02wG01xOo7bRFbT79/fGmcrYWDW5TrgjGar6k7UBPwxnqysmgn2zfZCM+fzat
         /zAnRfVqpjM4ZpT1UUN6AiqHjpDT/w3LrOyZiFGQR/ZZNgCXkB8CrhvAjW+uMOZoI53r
         CGlq/AaIKsqB94GtmKRpSMN8mN6N1bHx8GBnops+bjX2pGBeRN4wbl82Ig7YGZ/Q1Udv
         BPcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242350; x=1797847150;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HcuzSiGIZIzMz1kxvEhP4qgQwRGNg4/CGjcxLJOtbL8=;
        b=GuvHuAvkJnVUVtzM/DWLjPTDzC/jBR+ywn6h0mE+sFCBSFXtHCns7bjrC8El9CRATC
         n7ut6LVh2z9Xv2E28qISag6RPWPyRK++51lalYQRb8i11RzACTRLCi5hJwkhB7cZNi9f
         tji3lDpPmiEejVQvxT5Qps5VyQ5z+EmfLdeZ3kscHK1V8/VhEFT2tVabeh7C3Pb4R8Mo
         uuFA95LZ/mlNI+iy+PQx8OC8QN8quHUVZYGsG1Gl8vpWjWhESG+WX1NKwuiLJ4taPMIu
         LuWxMUvek7M7ytiOmOcMygI8aWhxaF63mur1OzsJVeKKhbWDuTza+LWmrzjyhWS9Kl0t
         /Z9Q==
X-Forwarded-Encrypted: i=1; AL+hErFOXB38p6eaOrE5kRi0fQiURqzNyR2ehJp4khvnXOQSTVI1wkIXlpHtswG2uGJfsKxZMmHxgOCDjwXzMQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEL8dbXs1R4d8CkJlQPQYczQAiqGf3ZjQTEjnTQBFdD9LgLrcNn
	8WJnx754Ke1INqRRzs4/a5ZsjgjALYG9WUKbv27RoDCz3Wa+UCTP8NNzMB/VD6uQUTA=
X-Gm-Gg: AZFdTZfbEp61wca4kg2fUPdt0q3Yg0/yWlrdXkUNPlfL7ZQW0usfvCv2T0t6w7KKQpf
	iTdOoSek875MLKq/h2wKxPkPSkiiiDRbqMLcUL30qQr/FtTLrE8AxOIqlpS6WqcP5RPBzmnoEIK
	tBY69cuRm8Poystn4OgJ6WFu4gidIVnDYx53PtHFVMKaSLMOp+iqJtmI2k4bVeQz9uxk2CYlSZ6
	IfvwOjMTS4f+jFVnYOMt79ssjASjUMLdmPiwMfCPZK/j/TEh9j5Ld5aTc2/cogho98oSRf+POEb
	PnM0FPcEImsrk0x3ewj5TwB695bDeCi1zWljuNOxjGBlYBWdw6Jdl+Hj8dLipShMR19HBr5rFqa
	GWG/oqCYgtJtduZP969ZYYGgF1bI5CKxAq0YauysSP/E1QSZRShpbu8ESJh2ypkaam3DS1LfW4E
	lJo+/iyFouE7pu8m3TXquZ5ngVVBn+vKusDnyV/FVbJeKnCSN1F+jsYcm+N9HmIMfgRYlY4p3zq
	pPSrccQ7QzMrGp7xWrFRQyplG0QE70HHm2FB+fUG1/QiMp4U7OLE8PWF2onETTTCUTO3IQCzRq+
	eCS0wzE67NPYlwCgbQGxwChQXQAF4Oy5FVQDCLZclVwC4FnNnPZWK4BDqWD1Zg4U36mdyKA16f2
	0N0Bf+0cAIU8Wpo5DENIfi9PRc2g=
X-Received: by 2002:adf:e00e:0:10b0:4a6:bc53:246c with SMTP id ffacd0b85a97d-4e4e837f047mr7997621f8f.42.1797242349649;
        Mon, 14 Dec 2026 01:59:09 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209425sm8999327f8f.10.2026.12.14.01.59.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 01:59:09 -0800 (PST)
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
Date: Mon, 14 Dec 2026 10:59:08 +0100
Message-ID: <20261214095908.40719-1-varadi@v-m.hu>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_015912_561855_6B4B7279 
X-CRM114-Status: GOOD (  16.06  )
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
