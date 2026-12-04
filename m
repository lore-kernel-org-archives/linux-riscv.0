Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C997606A330
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 14:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L+gjv6Gc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R7HMXrOB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:To
	:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CSW1A2jbuw78TCX12JqnND+q/v7eMj1jOpC0M75rGTA=; b=L+gjv6GcRhjuoNOqlUZRtDwZ4B
	jjWvFT/4yabuSFqkp4XPqFtdDRs38YjXUucfi5k7wpvLBwHem9U8OAt1APDsw0CC3GeHs7Kh6mM1D
	ELzmS7wqMMMjA32WxT1sfZmvcuMhE5eUCAKqO3bYYfvnSncdCxMp+jgmvWYp6vTUkY0JbZbNBViOc
	iU2ynVehEV37JoQvv9w20a30qneUcUqayC8zenT47bT8Mt6OAvihVRelVyPsWr56L/g548o/VrPRS
	HGoX1i001xmoQYjOHrmc8cyjjwE8ljk1JcCp7cfYYRa4VBUo9+JLqq8OlMlr5Ba6msc9/3FtAxy25
	ZvKFZeFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUCX-00000000Z30-0c0Y;
	Fri, 04 Dec 2026 14:23:53 +0000
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUC8-00000000YwI-0Art
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 14:23:46 +0000
Received: by mail-pg1-x530.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso777956a12.2
        for <linux-riscv@lists.infradead.org>; Fri, 04 Dec 2026 06:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394207; x=1796999007; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kW0CCa2N8r1womBNpVEzxGc8jEcZJARh8+J1RKwkTbE=;
        b=R7HMXrOBj73Q1zJcoKU3gP0+/fkLicsQLxNIWKptbKclkPSVQKuP6O1bjjNphffOta
         ceeOdkI1Z/iS9cfJwnIwGZJQtwfUKkY1RVC1yOUpGv2kxu+rLXswD2nwJ1quXkq60AgV
         tM5VfxVLCqtIhz8g5HPifKy+sw8GmoMC6PJL2h9l7Y9TZLjjfg6wrF+klnHe0yzP3pJk
         Gf0JZg5OYgcuGWQgaibMMt3vChefp3nQwk9yK/9dugHdYFx6thUtEPjXXoCa98BgGRgK
         AVFJyzod/fjfbUD3tD9NX77uHPcb2G5d5ncBSqUKUSQ5aT/fUIpuCl1+/fQXDhPUHsLl
         wtZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394207; x=1796999007;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kW0CCa2N8r1womBNpVEzxGc8jEcZJARh8+J1RKwkTbE=;
        b=skIksNNGFMhAcilVWOR4zDm7TFfGhzb29aXetSFkMxnn8cisGPqeFAhta+2FPtMGSK
         F8+jKLKQS4mbSOqx1QCuBM6yoDLYqz1sMQTwnEV7X5fzL7E3M23vFaV2lpZNsit9UEiv
         WNYHxMhfGmdTLwHjOfjlaR/ZlPMCTPc1KKVKzlyzr4E1+c9tl748Qqj0/ntsFV3ho/sk
         BEnJ/Z1zu8qIiEhy34rs9a4OzFYyuHDle/+inZY7azDX5/MPKO87sq3jd8nHX3pUeUJD
         UZUV7WyJsR7+QlCpom1VUYhtb1kmWYCVBR+/gYFal9mJA6LND/biQhpn0BgUgzjc8MM2
         NOsA==
X-Forwarded-Encrypted: i=1; AL+hErF4dWgBzbs4XoR+qkA2mxS79Jl8mx0EfCQNRKoRfuuzFvBQaYSXmT1/ESJUUNfQZkiPAPdYDvZ/9Pdlug==@lists.infradead.org
X-Gm-Message-State: AB4q+uE0LHKULbSKidFc3AzLc/vNAnV3tukSdn/DH8RamMlq5+2O7tg/
	/VdUdwC5tn8fVAdVMRizqnypFME8a8cee7CoxXcA2GH75bOiJlP0CmP7
X-Gm-Gg: AZFdTZcvXQK1GYqVHkp65gxXijY4+AgHcp5FJ1V+83vYR/KzKGPB5K/KVHjk/Sg2uHh
	YUe4nHYeL+Y2W+MivHWkIBIqYFP70DCs0S4+xnbMoDo5paS9kFmqsWDsSZDqqBINrIUBjDoSE9V
	aTMUUd3ziNL9F7fOOcHL47LtRZoZEG3dzoG/uhWbJ4lNma/Kse0GpuUXSIMhnQlORBZESZQuIWa
	4tOk9HhCXUjtUjXPaD+pmT+dHG9HSnate/pxfQWHQx4OKo8VAGg1sUhDl0t+RQRI06qGpfRLHe2
	ApRtW9mZlhf1ZZ63R1se8xUrAqtH4dCVyWIVUAM7MFrGzfPne0/1RCbVJ89jXOY5wkZzLiqHdqz
	FxsbPWOYJbg/hl7llGoD/+ikZqLaIZuVC+ksgaHMBVnz7qmkpOtc2HjrmGcfWaYa97aADB6tzHk
	U/Fb/Y2nqPk+6Tm85LMvNHd+nwAp6Wz5PRzLnGl3Dp4eDhZ6ZI2iZmMwq5gCYDho9UxQOBQffuH
	LDe39UUMlerCG77NaM/wT3JMNx/wJUBoPST708VrbhGJ46fId0zmhol3jbSkLU/WRjgrMsenAmS
	00BoYRbThJt1ztug3m9420TFOansR1jz
X-Received: by 2002:a17:90b:2b8f:b0:3b5:67cd:80a7 with SMTP id 98e67ed59e1d1-3b5e0653b5fmr1771805a91.17.1796394207101;
        Fri, 04 Dec 2026 06:23:27 -0800 (PST)
Received: from duge-G3-3500.lan ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5dfeb6e33sm1698969a91.3.2026.12.04.06.23.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:23:26 -0800 (PST)
From: Jiayu Du <duge1256@gmail.com>
To: daniel.lezcano@kernel.org,
	rafael@kernel.org
Subject: [RFC PATCH 0/3] Add polling temperature monitoring for SpacemiT K3
Date: Fri,  4 Dec 2026 22:23:09 +0800
Message-ID: <20261204142313.137015-1-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_062342_469787_5AB23A11 
X-CRM114-Status: GOOD (  10.87  )
X-Spam-Score: 2.8 (++)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: ipedrosa@redhat.com, me@ziyao.cc, linux-riscv@lists.infradead.org, robh@kernel.org, Jiayu Du <duge1256@gmail.com>, alex@ghiti.fr, lukasz.luba@arm.com, dlan@kernel.org, rui.zhang@intel.com, devicetree@vger.kernel.org, conor+dt@kernel.org, aou@eecs.berkeley.edu, srini@kernel.org, linux-pm@vger.kernel.org, spacemit@lists.linux.dev, krzk+dt@kernel.org, linux-kernel@vger.kernel.org, shuwei.wu@mailbox.org, palmer@dabbelt.com, troy.mitchell@linux.spacemit.com, p.zabel@pengutronix.de, pjw@kernel.org, aurelien@aurel32.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds polling temperature monitoring for the SpacemiT K3 SoC.
It exposes seven on-die sensors for the SoC, VPU, GPU and four CPU
clusters through the thermal and hwmon interfaces. It does not add
thermal trips, cooling maps or interrupt-driven updates.

This series depends on the K3 eFuse v4 series [1], which provides the
NVMEM driver and the primary and backup voltage reference calibration
cells.

Tested on a SpacemiT K3 COM260 Kit after a cold boot. All seven channels
reported temperatures through both the thermal and hwmon interfaces.
The test kernel also included the separate SoC information patches,
which are not required by this series.

TSEN CFG bits 25/26 still need clarification. After enabling the sensors,
the downstream driver [2] sets both bits, reads back CFG, clears both
bits and reads it back again. This RFC leaves those bits unchanged.
I have asked SpacemiT what these bits control, whether this sequence is
required, and whether there are any timing or readback requirements.
I am waiting for their reply.

Feedback on the initialization sequence and testing on other K3 boards,
including the Pico-ITX, would be welcome.

[1] https://lore.kernel.org/all/20261129144250.3212056-1-duge1256@gmail.com/
[2] https://github.com/spacemit-com/linux-6.18/blob/k3-br-v1.0.y/drivers/thermal/k3-thermal.c#L242-L251

Jiayu Du (3):
  dt-bindings: thermal: Add SpacemiT K3 temperature sensor
  thermal/drivers/spacemit/k3: Add temperature sensor support
  riscv: dts: spacemit: Describe K3 temperature monitoring

 .../bindings/thermal/spacemit,k3-tsensor.yaml |  82 +++++++
 MAINTAINERS                                   |   6 +
 arch/riscv/boot/dts/spacemit/k3.dtsi          |  51 ++++
 drivers/thermal/spacemit/Kconfig              |  11 +
 drivers/thermal/spacemit/Makefile             |   1 +
 drivers/thermal/spacemit/k3_tsensor.c         | 224 ++++++++++++++++++
 6 files changed, 375 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
 create mode 100644 drivers/thermal/spacemit/k3_tsensor.c


base-commit: d6bcfc94eb4da6e089c5473970cd96727292fd97
prerequisite-patch-id: 46efc135593cf02c0fe0e4ecee64414c6a0bf4ae
prerequisite-patch-id: 90781adce6b9f5e27c5460e3e49b0fa28455fcd9
prerequisite-patch-id: 54588ceef7a5671170d430e464d41ea2cb1cca01
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
