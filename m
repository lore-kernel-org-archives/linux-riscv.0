Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA767606A683
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 12:49:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4ebP32lD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c0n1KsGX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:To:MIME-Version:Message-Id:
	Date:Subject:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=TCvATjJ886fYn0r6+rjXs3lEwGl5Uk9yFr1tgjz65R0=; b=4ebP32lDyG6FcMhPHY5LfXzces
	QOwAKZ8tDx2PcRGpTw8c8HiTO9aK5m/pRWBXX5/RLr7TsPW/mlFmafpvVj1zf1wmPKwvqYm1d3RFc
	41zhOPzRBKgeubuysVJpC62mQ/wFu4mIX+yqhbtJfHGBIlxtwUs3DWdp4FOoO7PZ/8I0v7F7Flrg4
	ZJLpfaqztOLsjpf6t6/wEqHy9xAUJ9XxjyLGozWKJEXDIvN+wwAEPVBQb4BIIx81SZ2rkyz9zR4kZ
	s6fg5yKKWc+kY7p+bg1wsZsznJkhQNJUy02MNrbeWySmoK0gKjpPMPAhuFaGd7TgpQajgDfv19klB
	GQaCLSYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoRc-0000000Dl8J-13PL;
	Wed, 16 Dec 2026 12:49:20 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoRX-0000000Dl62-1RdN
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 12:49:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3C9DB60108;
	Wed, 16 Dec 2026 12:49:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797425353;
	b=3GdYdjaCyd3ZT5wY0NdYooJavUcg/2j/ksT7/GCc26aOGuHpKLpQ/jP7Q5K4YYAj1gjZ
	 8Ra8ZLSHMO8swsxxiAchapQlF9dCh09p0yFLOdTCXYRD3kBjyKSSfr+h0/UxwnIGWHZn+
	 +X/MdxVuZABOeMqEbCm6eSRPTlHns+ZAPRqt3fxIzFCSaGRlRgS+Q6IONUWWOttuMEmAp
	 rohxyoCchKrW/OYrMXet3ox3oQ5b/MzKBjByKe+/sG9u5A+EqlFuHDejxBp6fm2eDJrYp
	 SI2oIz2q/XjXzsJcJj/HPt8lyQL+nDusVX5P9hG04KtUW0sBeMdxbtXINV9RurU6L9g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797425353;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=dnNkQVTsn61yIddg2c4O4wY8CmyiK7rQrMTm0wYrKik=;
	b=YyS/ULqboxLles4jl0MYZ8W803eZ7HQVMSNNhafC/P1UJLI62Zh4Rr/Czf2HvC5/kldn
	 /GbslBdNPt9o/KQmhQOFLhOm0dK4YnrKHQifsv7u6RraMhZMAXpEo+Ug15U8ZvL18p/VW
	 5cxGUFVkoTNALlMd1geM4qYjFtsm/TlR/89Vc8/VkiXoJzqxWpPvHYgJ1itWl8+1O5bLT
	 FVSZsjN3Ps4DpMQ7dz2lOE5Au1pAy7wgY7mqILPRCRtcGRTP8HhdZsTuE+snoCutbm0n7
	 /mr7RRw8EspCLfKY/Z+J79ml1DDBw8hnpd97/XJmzNJN7rbeETXqB5sifNEj/k8wErw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 464721F00936;
	Wed, 16 Dec 2026 12:49:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425353;
	bh=dnNkQVTsn61yIddg2c4O4wY8CmyiK7rQrMTm0wYrKik=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=c0n1KsGXEn86c416ffyOYBucPaiqgCov55tRr+tZFGMvMIKEqx1/iLjAwlQsbasy6
	 lOdLNGRgp8o+HDiRPulKgC8lmD+pEvU+jUDPg6jSse9CIf/PNFUW+F9nKDVALW6U0J
	 wQ39JKj7td8hc/KVHCw02zhIit/9NKicuXZESiFQIgo5aGJq4mH+0My4IgjOONoV+Z
	 zdrcNmrwIhyaZBIPzFCEaP93ImT86g9zIwIs7OqHfYvgJA6HTAC6ZBPNx00yG6zuNl
	 BmPEyLURE9Bdbdp/8jpvsrZ5jMsBI0HqGWAHu5zsblav6ORObZm9wkb73QHUxrYbTu
	 gUsZzuaevH7fA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9617D546A9;
	Wed, 16 Dec 2026 12:49:12 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Subject: [PATCH 00/12] riscv: sophgo: Add the dual-socket SG2042 and the
 Pisces board
Date: Wed, 16 Dec 2026 20:45:33 +0800
Message-Id: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAO2HImsC/x3MMQqAMAxA0auUzAbaUEW8iji0NdUsKg2IIL27x
 fEN/7+gXIQVJvNC4VtUzqPBdQbSHo6NUdZmIEuDIzegbmQ94SWaWDEmojz2IUby0JqrcJbn/81
 LrR/80ml5XwAAAA==
X-Change-ID: 20261216-sg2042-pisces-bc22f85abb24
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Chao Wei <chao.wei@sophgo.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Richard Cochran <richardcochran@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797425350; l=2579;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=vyfdk7wlN4SsP/vMCqurUzdBr5TaKoVB49kDWb3/FmA=;
 b=jUk1eZAQjX7uN3Xwos17UwzeQ3d5gYQK6alEst//IBKHE/Dnivhd61pH3KTuzA0kV7GgGX0Sq
 zX9V5/eqFKkAizyyQgzfTurIjdHqk4QWxt5qBX57Zax7f99QQ4mIbTn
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
Cc: devicetree@vger.kernel.org, linux-pci@vger.kernel.org, Chen Wang <unicorn_wang@outlook.com>, Han Gao <rabenda.cn@gmail.com>, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, sophgo@lists.linux.dev, Yao Zi <me@ziyao.cc>, Han Gao <gaohan@iscas.ac.cn>, linux-riscv@lists.infradead.org, linux-clk@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sophgo Pisces has two SG2042 sockets. This series adds a description of
the dual-socket SG2042 and of the board.

Each socket has its own clock controllers and its own ACLINT MTIMER.
The clock drivers register the clocks of each controller separately and
prefix the clock names of the second socket. A DesignWare APB timer
that both sockets read at the same address provides the clocksource
and sched_clock.

Patch 4 fixes the mux handling of the existing clock driver and can
be applied on its own.

Tested on Sophgo SG2042 Pisces and Milk-V Pioneer.

---
Han Gao (12):
      dt-bindings: soc: sophgo: Add the dual-socket SG2042 and the Pisces board
      dt-bindings: timer: snps,dw-apb-timer: Add the Sophgo SG2042 timer
      clocksource/drivers/sg2042: Add the SG2042 shared timer driver
      clk: sophgo: sg2042: Watch the input divider for rate changes
      clk: sophgo: sg2042: Keep registered clocks local to each controller
      clk: sophgo: sg2042: Use a register lock for each controller
      clk: sophgo: sg2042: Prefix the clock names of the second socket
      clk: sophgo: sg2042: Keep the APB timer clocks enabled
      dt-bindings: PCI: sophgo,sg2042: Allow numa-node-id
      riscv: dts: sophgo: Add the dual-socket SG2042
      riscv: dts: sophgo: Add the Sophgo SG2042 Pisces board
      MAINTAINERS: Add the SG2042 shared timer to the Sophgo entry

 .../bindings/pci/sophgo,sg2042-pcie-host.yaml      |    4 +
 .../devicetree/bindings/soc/sophgo/sophgo.yaml     |    6 +
 .../bindings/timer/snps,dw-apb-timer.yaml          |   20 +-
 MAINTAINERS                                        |    1 +
 arch/riscv/boot/dts/sophgo/Makefile                |    1 +
 arch/riscv/boot/dts/sophgo/sg2042-dual-cpus.dtsi   | 4836 ++++++++++++++++++++
 arch/riscv/boot/dts/sophgo/sg2042-dual.dtsi        |  871 ++++
 .../riscv/boot/dts/sophgo/sg2042-sophgo-pisces.dts |  263 ++
 drivers/clk/sophgo/clk-sg2042-clkgen.c             |  252 +-
 drivers/clk/sophgo/clk-sg2042-pll.c                |   34 +-
 drivers/clk/sophgo/clk-sg2042-rpgate.c             |   12 +-
 drivers/clk/sophgo/clk-sg2042.h                    |   29 +-
 drivers/clocksource/Kconfig                        |   12 +
 drivers/clocksource/Makefile                       |    1 +
 drivers/clocksource/timer-sg2042.c                 |   93 +
 15 files changed, 6289 insertions(+), 146 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261216-sg2042-pisces-bc22f85abb24

Best regards,
-- 
Han Gao <gaohan@iscas.ac.cn>



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
