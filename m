Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A3EB60A5BEB
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 16:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LypE26vk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CIRwpQe7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:To:MIME-Version:Message-Id:
	Date:Subject:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=F/nJnHhHFKDyXGk+Uvz0uIY6EaTNP64x4hSkD1+vPG8=; b=LypE26vktntnyUe2JVEwbEvHfF
	1OhjrR2G1jHqRErx7s3cLJR7i0Tnn/Kwg57CvxyB1dX1Nf7hJBIu6MaGV9fdx+VBCmLHppGijD7YA
	5jJZuNxUMlY6THwbNT9cmRIBzy7hBWs4LbmQx/boQNjaBkuef//ZVFeG2Xa2UOzppgfencbv02CPK
	tUxV89HCfDMusX2Suz8QjOg1JWqZthT7ZQQgvMCnjViWjuOBwXecgW7y+VMnEJ6FNLoi0YtD3wwF5
	i2mq9cOCLvPvIXANwGqDvEP1A7dFnS/N9G0CHBkKVo0JMMZ97sjSNPW8l8SS6cIsr3t8dM4rLyEAL
	BlUqYaGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabIg-00000006MNJ-2pj8;
	Mon, 07 Dec 2026 16:10:51 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabIV-00000006MBq-0uAj;
	Mon, 07 Dec 2026 16:10:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EFFEC40502;
	Mon,  7 Dec 2026 16:10:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796659838;
	b=Wn+b6CuNcg2U2ucahmbs4agpJf34KEaHCmM4n+tczGz7026X4SuSscVmiDVBdh8oToOC
	 Gqauduuu7Ibfj3oFsK5nS1YjKRVjEwUKQJPf2tbF3vCkesv6U5xxLnQcuZI/DYZWa3Ve9
	 vd/2H/EjkZtFCWC0JAWUpG3QHUoxhqJ+YzKfisWAkFnMyUv3x79+DzIATOV6W+XK6t8YF
	 0mowQkRBTDR6LrxteJKWO++xwkorXs2jKJjLDc6QnM4UIt1cbw4/f+W9a9jr1gyr8ynQc
	 Cvrp7/KQiwshSjxIDfP9p0mcesG8g0S4YwDdA0MhKJm+yI2tksV6gUUdVFj///dTZdQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796659838;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=rFdolALhunAxqnGRqdQ3FFQe5+PAhVX2fZomSXqU3Rw=;
	b=z/ek9eTVWrnYrkNg7N5xo1xCpjFZMhsoCoJO8a2+iBKpDNt/gOiCRmzkQczYqCQaDzEU
	 plCABSB8Mh795jlR72wW0EmfsLgbFOl9oAcKHdZHDaHSqKQgLHJ3a2a0XwaYv1Z+rQxdT
	 /WQReRxVZe6mm+6UXxqfwRC4sAvgVi5eNf2niHFoIjaJpXMnrcq+uXE0MjVkkXyK2gR/W
	 gtOmE0cIR+zKjLvULTODd0hdqqjW7+JiV0d1m1y2SeoCfL4GDyk/b+SqdeHlkKk1p7iy8
	 w+3lFKUqJkGYxs2jtHOSGEbldxBxc9OEs7XTLQ4AAIKYe/IPgOkUelhm3C7XbnrJlWw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 875D51F00A07;
	Mon,  7 Dec 2026 16:10:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659838;
	bh=rFdolALhunAxqnGRqdQ3FFQe5+PAhVX2fZomSXqU3Rw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=CIRwpQe7VC/tqabs106WM118/9m2ww14kVNMVLF+tLknb7XX3JX21y0Mgsk/vPpiw
	 cP+u/8iGGwvbJ3yJEM4aZxCDZFymVhSOPu/JsXpLALuNBG35iyEuIPrChttGlbanut
	 Kk/cmnqGO+FNLIvAf7D/gY9CMIO8u+nDjPSIX2tH6QtdWwbEI0eUEMUUn+hOkezRaQ
	 9y/JE7GltqckceBxW6vLwF5Q45fDxtYzAxnempCYLM92cqroJelsgoU5yRs++nhL4a
	 UuLnCll6rfqlq1yM5HoK5YArcNkqTi21OJ64OmwHy05Lv88fislBbwbLlc7YHpVS3b
	 KdyOvjPP5UHXg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DBFBB50DEB;
	Mon,  7 Dec 2026 16:10:33 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Subject: [PATCH v2 00/17] riscv: add initial support for the Allwinner V861
 and Avaota F2
Date: Tue, 08 Dec 2026 00:09:39 +0800
Message-Id: <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/13OTW7DIBAF4KtYrEvEYAO2VVW9R5UFP0NDVdspE
 NQqyt2Lzabq8klvvnl3kjAGTGTu7iRiCSlsaw38qSP2otd3pMHVTDjjEgAGWkYJlIFXth/95Bi
 SWr1G9OH7YN7OLaeb+UCb99u9cQkpb/Hn+FNg7/0jS1UpGgVoe0TB+9eQrE4nbU92JedHUyN+3
 erG3F6RBVPSx8a5e24el827htXm+EkLr66BUQkt9WTM+Nd92acZnZDabVlCnjuP0vvRCSeVsAz
 U1JvJMwEOJBPCuUFrJfgw1EWPXzGlxgA9AQAA
X-Change-ID: 20261114-v861-01f7c38f9d0e
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Inochi Amaoto <inochiama@outlook.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Han Gao <gaohan@iscas.ac.cn>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Maxime Ripard <mripard@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659831; l=4776;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=hmnoz6YmS1cA3WK3J1IyPqWSJxVyG9nsewc6nvxpFUY=;
 b=TtGVX8MFBEGqdS8nutlu3niUhlC309otlaJX36TNhs59xTqNdBgy4Hh5b7AS5w0B2DY1qsFm7
 J/Zw/si6EzCBy2tQtiU+7UA2d0V7Uy/z3JB1OinjRXOaYpoixfmnn0Y
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Reply-To: gaohan@iscas.ac.cn
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, Palmer Dabbelt <palmer@sifive.com>, linux-kernel@vger.kernel.org, Conor Dooley <conor@kernel.org>, linux-sunxi@lists.linux.dev, Conor Dooley <conor.dooley@microchip.com>, linux-csky@vger.kernel.org, Paul Walmsley <paul.walmsley@sifive.com>, linux-riscv@lists.infradead.org, Han Gao <rabenda.cn@gmail.com>, linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Allwinner V861 is a camera SoC with two XuanTie C907 harts. This
series adds the clock controllers, the RTC clocks and the device trees
needed to boot the YuzukiHD Avaota F2 board to a serial console. The
pin controller patches are applied to the pinctrl tree.

The vendor BSP code used as reference:
https://github.com/RevySR/linux/commit/bb06380bc2e5a02049cd01e0b10cb3c3c694b750

Tested on the Avaota F2.

---
Changes in v2:
- Make the ARCH_SUNXI help text generic (Guo Ren, Conor)
- Name the new PLIC compatible and the fallback that OpenSBI uses in the
  commit message (Guo Ren)
- Describe the CLINT as ACLINT MSWI, MTIMER and SSWI devices, as on the
  SG2044. Linux then uses the SSWI for IPIs. This replaces the CLINT
  binding patch
- Drop the tags of the CLINT binding patch and the Reviewed-by of the SoC
  dtsi
- CCU binding: put compatible and reg first, describe the shared clocks
  at the top level (Conor)
- New patch: set the update bit in ccu_mp_set_rate(), which the DRAM
  clock needs (Sashiko)
- Move the pin controller patches to a separate series (Linus Walleij)
- Extend the sunXi MAINTAINERS entry instead of adding a V861 one
  (Icenowy, Jernej, Chen-Yu)
- Link the vendor BSP code (Jernej)
- Add the RVA22 profile extensions Za64rs, Zic64b, Ziccamoa, Ziccif,
  Ziccrse and Svade to the harts
- RTC: drop the patch that removed the 32k fanout clock. Allwinner
  confirmed that the V861 fanout clock is a gate on osc32k
- RTC: describe the 24 MHz to 32k divider from Allwinner's answer
- Link to v1: https://lore.kernel.org/r/20261114-v861-v1-0-eb71ec3ee523@iscas.ac.cn

---
Han Gao (17):
      riscv: sunxi: describe the wider Allwinner SoC family
      dt-bindings: riscv: cpus: add the XuanTie C907
      dt-bindings: interrupt-controller: add the Allwinner V861 PLIC
      dt-bindings: interrupt-controller: add the Allwinner V861 ACLINT MSWI
      dt-bindings: interrupt-controller: add the Allwinner V861 ACLINT SSWI
      dt-bindings: timer: add the Allwinner V861 ACLINT MTIMER
      dt-bindings: clock: sunxi-ng: document the Allwinner V861 CCUs
      clk: sunxi-ng: mp: set the update bit when changing the rate
      clk: sunxi-ng: add support for the Allwinner V861 CCU
      clk: sunxi-ng: add support for the Allwinner V861 PRCM CCU
      dt-bindings: rtc: sun6i: add the Allwinner V861 RTC
      clk: sunxi-ng: sun6i-rtc: allow another 24 MHz to 32k divider ratio
      clk: sunxi-ng: sun6i-rtc: add Allwinner V861 support
      riscv: dts: allwinner: add the Allwinner V861 SoC
      dt-bindings: riscv: sunxi: add the YuzukiHD Avaota F2
      riscv: dts: allwinner: add the YuzukiHD Avaota F2 board
      MAINTAINERS: match all Allwinner family numbers in the sunXi entry

 .../bindings/clock/allwinner,sun252i-v861-ccu.yaml |   87 ++
 .../interrupt-controller/sifive,plic-1.0.0.yaml    |    1 +
 .../thead,c900-aclint-mswi.yaml                    |    1 +
 .../thead,c900-aclint-sswi.yaml                    |    1 +
 Documentation/devicetree/bindings/riscv/cpus.yaml  |    1 +
 Documentation/devicetree/bindings/riscv/sunxi.yaml |    5 +
 .../bindings/rtc/allwinner,sun6i-a31-rtc.yaml      |    1 +
 .../bindings/timer/thead,c900-aclint-mtimer.yaml   |    1 +
 MAINTAINERS                                        |    2 +-
 arch/riscv/Kconfig.socs                            |    5 +-
 arch/riscv/boot/dts/allwinner/Makefile             |    1 +
 .../boot/dts/allwinner/sun252i-v861-avaota-f2.dts  |   43 +
 arch/riscv/boot/dts/allwinner/sun252i-v861.dtsi    |  295 ++++++
 drivers/clk/sunxi-ng/Kconfig                       |   20 +
 drivers/clk/sunxi-ng/Makefile                      |    4 +
 drivers/clk/sunxi-ng/ccu-sun252i-v861-r.c          |  110 ++
 drivers/clk/sunxi-ng/ccu-sun252i-v861.c            | 1117 ++++++++++++++++++++
 drivers/clk/sunxi-ng/ccu-sun6i-rtc.c               |   25 +
 drivers/clk/sunxi-ng/ccu_mp.c                      |    2 +
 include/dt-bindings/clock/sun252i-v861-ccu.h       |  127 +++
 include/dt-bindings/clock/sun252i-v861-r-ccu.h     |   14 +
 include/dt-bindings/reset/sun252i-v861-ccu.h       |   55 +
 include/dt-bindings/reset/sun252i-v861-r-ccu.h     |   12 +
 23 files changed, 1926 insertions(+), 4 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261114-v861-01f7c38f9d0e
prerequisite-message-id: <20261126-v861-pinctrl-v2-0-b1875a6a9bb8@iscas.ac.cn>
prerequisite-patch-id: c2c8cb890b2006c18f4acad0f1c08a595df20a56
prerequisite-patch-id: 36e79d5ceb0d5873a8791238100bb906da32471b
prerequisite-patch-id: 5b9b04806265b5a0f428410b9b70b6c2d6e98ae4
prerequisite-patch-id: b47805c620e4db52bff23cdfff4c7fc6721dbe99

Best regards,
--  
Han Gao <gaohan@iscas.ac.cn>



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
