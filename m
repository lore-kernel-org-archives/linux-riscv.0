Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 780ED606A685
	for <linux-riscv@archiver.kernel.org>; Fri,  1 Jan 2027 10:15:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ni0LZqQo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=REX/CFHN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id
	:Date:Subject:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hf3iYlXRnE8SItbqlP42GD7dKivOlihz5mzVixSfDgs=; b=ni0LZqQoWjjM2mdFN+T83HiJZP
	bDwCNKFYmHQRqO7YWtrwRHuKwiW7Tof4/St+bIxPZGrSv8mPRrj2I4Ghe580/0sa5No/ZUFQp6mqb
	h4L5HBvOPXY19T9UNR8OfkHhxAdWxHMZmgyUwrNk847y6RAum8t+rJEgVg/vPuXakTma8C+LRG9ML
	zJoAXt2khlmf/YqKsd32AKfoHyIHKFcCcMuyyBgFD6RI+xeTHP+EPiLQr2/D6Gb2oBb5e734IuI6M
	7ac/AP8LhwC9rP3pcaZ1hPBSD/gP74GAkS3svbIN3PsgXTlKvNdE3XVA9l3XYgWK8x0d1Mn3yBwzv
	w01WMsQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjZej-000000014mT-2at8;
	Fri, 01 Jan 2027 10:14:41 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjZeh-000000014m4-3gUz
	for linux-riscv@lists.infradead.org;
	Fri, 01 Jan 2027 10:14:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F249B60621;
	Fri,  1 Jan 2027 10:14:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798798478;
	b=M0+f2hUXoNPQm2AAG/s2tWhMs0+cUHiKL83t8HbbecR0Q0qc+4Ugw7LY5yvsgzZaspJy
	 atspkaA+46VtS/mDuxAu5kt6WZrHIKW5OkPAhdqXvj27kKHsHU1K5XBDIMp/sXSAi5Pix
	 etrizrUF+BJSebVoi8CqJjA6uP7Xm1YVWVmMhXHB8KuWXugFkMSvMdCXczrDGmHNFJvp+
	 J+tK0ap61K3oVkrRiylBXz43cKE7R2PuE6m2RSkFu+vhwqXZh3CKZuc3bOJcKu+GwEj4S
	 klYIIK/U8SH7NRzOIm+DgsfmufjrLyaea6a7Hy61J+w2KugtK7qeXNXHqz23rOrHkyQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798798478;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=+xaCnI5T9NdtoN6zuCtVqE7Dui7DLjyIDbl3VOgKF28=;
	b=WmNthqcw+zzTDvlmZcedu7BONRnKFnvLNHRPx1cJNgIyr+Eo5eGw36taEUG8nJ/It83c
	 zZpCJckwelT+FC29J//anmQrJ8wSoh4ki7Qnesr8hhqkauYjLIXU/StrE3gDIUTRD3Yc+
	 Q2uqTs9crcf6PY1iwoX5otSN5vv9LTyxl/NIWe1K7WGC7ZwTmRonjYWkvndRcIWuY20Tp
	 nRpPmCgdJhQO8DSlzgFhzPRN4UpJdLd7eFQpZ32bjKA7+kXXz42XElbnYlfqaFT0S/0YT
	 dkGYKRo3YXhz+tfyzSpUp8gDv99jnp6L4s61zcEv8DsyXwx3BV2AcL7FyO7xN58eHIA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 20CC51F000C4;
	Fri,  1 Jan 2027 10:14:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798798478;
	bh=+xaCnI5T9NdtoN6zuCtVqE7Dui7DLjyIDbl3VOgKF28=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=REX/CFHNAgIvg/p4QszizpQGqcN0YOU5sSJepFTwk02gTtnnRJCZmFtv3LZNdoQ84
	 YCCEYSUktpD0BD54Q5N3iSfr8sfrgGRQacMv92wDY2z/cpnfYpWijzxzooMtO2J71j
	 B50zY5AADXOc1jhPhyYxf6XwrRRXNQd648j0a9DD4ylROi6qaUIWpgKbj5mO1WxEFf
	 jOdeTUjec3mIV7uXLRY0SqttBduxAnTfYgtuQJZilBc+tiDqtXq6O/197t580T5nb4
	 fq3S6BwftPcxcYCM2HNFCHZHjcQ5pNc6ipVOOFd5bdWFoYNReryV0h1NFLxTUoXWk0
	 hiPilNejreh2A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6D34B55056;
	Fri,  1 Jan 2027 10:14:37 +0000 (UTC)
From: Albert Wong via B4 Relay <devnull+nanami.yosoro.hk@kernel.org>
Subject: [PATCH 0/3] iio: adc: Add Canaan Kendryte K230 SAR ADC driver
Date: Fri, 01 Jan 2027 18:14:22 +0800
Message-Id: <20270101-k230-adc-v1-v1-0-44bda47fdd35@yosoro.hk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MUQqDMAwG4KuE/9lAUtFhrzJ8KDXVMNDRggji3
 Qf7DvDdaFbdGiLdqHZ682NHJO0IeUv7auwLIiFIeImK8if0wmnJfCpPYygly6BlSOgI32rFr//
 2np/nB9ykjHhdAAAA
X-Change-ID: 20270101-k230-adc-v1-962ffc051f5a
To: Albert Wong <nanami@yosoro.hk>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Conor Dooley <conor@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798798472; l=2643;
 i=nanami@yosoro.hk; h=from:subject:message-id;
 bh=ckiH5wKL4VGxr5/sEqkp1PahWmfCMFZ45StfXl+US10=;
 b=xk0ak4oN0MjBHQvxtDQuGSodS9p0mF2we/XkxVBLSYlTLcxeeXwagl2oPHhW8MQFjDe34reGT
 efyFFkY4y+KCRBINbsk2PUpQR2AlGrkbtBrFX1+el6AezXgDU5y6SUU
X-Developer-Key: i=nanami@yosoro.hk; a=ed25519;
 pk=547Q2jsqEWm9bjQGtAn/OBVUeMr6sXvlFoaDP8VMPnc=
X-Endpoint-Received: by B4 Relay for nanami@yosoro.hk/default with
 auth_id=1742
X-Original-From: Albert Wong <nanami@yosoro.hk>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Reply-To: nanami@yosoro.hk
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds the Device Tree binding, IIO driver, and SoC DT node
for the 6-channel 12-bit low-speed SAR ADC (LSADC) in the Canaan
Kendryte K230 SoC.

Mainline has no Canaan/Kendryte IIO ADC driver, and the K230 LSADC is a
Canaan in-house IP block with its own register layout and calibration
sequence, so it is added as a standalone driver. This v1 intentionally
supports single-shot direct mode only (raw and scale from avdd-supply);
continuous/DMA modes, threshold interrupts, and runtime PM are left for
follow-up work.

Two observed hardware behaviors differ from TRM V0.3.1:
- TRIM_REG.OSCAL_DONE (BIT(24)) was not observed to assert on tested
  hardware (consistent with vendor SDK and RT-Smart drivers), so probe
  waits the documented 2064-cycle calibration window (+ 100 us margin)
  via fsleep() before clearing OSCAL_EN.
- CFG_REG status flags (OUTEN, EOC, BUSY) are latched read-to-clear and
  not cleared by writes; the driver flushes stale flags with a dummy
  read before asserting SOC and polls OUTEN alone.

Tested on a 01Studio CanMV-K230 board (AVDD1P8_ADC wired to VDD_1V8)
using an out-of-tree board DTS; mainline k230-canmv.dts is left
untouched as that board was not available for testing. Verified probe
with clk-k230 (16 MHz adc / 100 MHz apb), reset-k230, and 1.8 V
avdd-supply, rmmod/insmod reload, 60 alternating reads across all
6 channels without errors, in_voltage_scale = 0.439453125 mV, and raw
readings at GND (0) and 3.3 V via a 1:2 board divider (3768..3774,
~1.65 V nominal at the chip pin).

All referenced clock and reset IDs in canaan,k230-clk.h and
canaan,k230-rst.h are already upstream, so there are no cross-tree
build dependencies. Checked on this base with checkpatch.pl --strict,
dt_binding_check, CHECK_DTBS on canaan/k230-canmv.dtb, and ARCH=riscv
W=1 C=1.

---
Albert Wong (3):
      dt-bindings: iio: adc: Add Canaan Kendryte K230 SAR ADC
      iio: adc: canaan-k230: Add Canaan Kendryte K230 SAR ADC driver
      riscv: dts: canaan: k230: Add SAR ADC node

 .../bindings/iio/adc/canaan,k230-adc.yaml          |  84 ++++++
 MAINTAINERS                                        |   7 +
 arch/riscv/boot/dts/canaan/k230.dtsi               |  14 +
 drivers/iio/adc/Kconfig                            |  13 +
 drivers/iio/adc/Makefile                           |   1 +
 drivers/iio/adc/canaan-k230-adc.c                  | 311 +++++++++++++++++++++
 6 files changed, 430 insertions(+)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20270101-k230-adc-v1-962ffc051f5a

Best regards,
-- 
Albert Wong <nanami@yosoro.hk>



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
