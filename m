Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6215D606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 09:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AGOAvxJJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A0YoZLNG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:To:MIME-Version:Message-Id:
	Date:Subject:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=m/uQV+/zIksKwI14CN1F+pwgEukDhlfPLhhnH60JQaM=; b=AGOAvxJJfOiQXwv6fsZXI+NYuO
	ep4dj4W0wpIzNKa/FunVgr4CA4wPLh3Fx4P99z9mAg0I0izmfkoBh9FkqRNdDrq5SaI5KidC5XzVr
	BaODLR//yCIaKIEa2LUW8GFDKxRcsdjMcYFyPH1u2Xb3rGQTh5bQ4Oc4fiq8jQea5gB1GiwFSPxQd
	SJebZG4iw2VrAJZmMbz8g5mkCIFGTqEf8i1wXXj1ZM5WY4dw6zMYBJkWqiEO0Qn0cAguKuSjfEJse
	KVleAxKyYsDEfgENZ4ak/ySqORhEArF7GxJq7R5YtXorGY22lRr+aMTfxqp0OhnSztQM90FC2OdGl
	ng+HZMcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2pp-000000071ya-23yf;
	Mon, 14 Dec 2026 09:59:09 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2pn-000000071y8-41KF
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 09:59:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8263F40934;
	Mon, 14 Dec 2026 09:59:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797242347;
	b=trff0GTs/jOozLdG+dgyZnZFMd0YTZo7GKvmPhl52m2WnFS6koVMoMicHZWWi1lDQWMM
	 K0qiQMtEoIZOxcBnfNdQSu/H6RNglVyc7xJo6oIxYMXNAzXH5ce5kEXWMKyIF5dAqKMoa
	 mKPFmwtmL0js7f9ZPWKsbPZOFVhy1HwSeZkGDuy6YWiwvA6SM5Xs0Vtc/j70mDjFIbzyT
	 +Er+e5pVZDYOciVUXHrSX/RPCFu+wSoPL/i793xG0SHfGo069sVJA7xx2/4cW3RRWxedN
	 G6Db6keR3azJv/EZyA8gK3qffzJHHz5o/UYV3BAbout98fadpXsCNPyHMS/w9Sg8LaQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797242347;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=5aKCK6AYb3kh3YuG+5AKRwkgNjduwmk3oMdnHrKGrXU=;
	b=d0/5aA2LYGlXyYECvlTMLGJZwLWL0N8tmSR5XQkCndmTolnbj+hTK3/6cfmkCYPw9I0o
	 4EeUJL/fvRDFe5qaHXb3zdnZo/pMPL3gfY7neakQ46a1GBF1t1vL8AZ5JgkuqGPhY3oqZ
	 seHVfBZYX8zflrMoY9ue88kJ20EPCmpWdeTbBvsxlTsmFMHYYwocl+3lMpCPHWJnt6xl8
	 0XNc0UFODLs7zStSMYuguCganFbdBdA4uQeN2QOppVfJH7RWB6ZZ8M8RHHclTt4nE+RL2
	 WRLjbyxTcDl+jCCqzJ3OVrZojYJ9gjsmzegfLHH8niy2DVHBhqwu5YVvvOgl+vF/oAQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D1D391F01563;
	Mon, 14 Dec 2026 09:59:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242347;
	bh=5aKCK6AYb3kh3YuG+5AKRwkgNjduwmk3oMdnHrKGrXU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=A0YoZLNGoazpBU26SmpIVKmHCWtd6O7KP2cfABmbUQKFg28g19z0KhTyjF+Tt/wAx
	 d8frvWwnltbMcDNdyMELMU/ALbuL6XmRp2eNERtp91fhgUZyRDMGSI2eL6vjC/LJSS
	 C/kauFMqLHIqzJtxRcKG79WQqrZcJUBTjPceZMWUB24rtXvIpmiJatqn1NGDw6VwqM
	 YdH7DWAgVYZ5YWIhrSN5LTZQhWLOgBthRpqHASidq4Ngs+k2+42F+lwWLUDhAd3XeQ
	 zXaahx/wqX3oBdHYiWC3XTMoYne9GGkc2BOkYMElqwaT1WxjHdmMhpxplCjXT+kkpa
	 CsKq+7QHpv8DA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3216453AD1;
	Mon, 14 Dec 2026 09:59:06 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Subject: [PATCH 0/6] clocksource: Add a T-HEAD C900 ACLINT supervisor timer
 compare driver
Date: Mon, 14 Dec 2026 17:58:57 +0800
Message-Id: <20261214-b4-sg2042-stimer-v1-0-1b6fd4be939c@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAOG9H2sC/x3MPQqAMAxA4atIZgNtWkS8ijj4k2oGqzQigvTuF
 sdveO8F5SSs0FUvJL5F5YgFtq5g3sa4MspSDGSosWQ9Th51JeMJ9ZKdExIHP7nWGWcNlOxMHOT
 5l/2Q8wdaYFlfYgAAAA==
X-Change-ID: 20261214-b4-sg2042-stimer-2ef4b3830310
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Arnd Bergmann <arnd@arndb.de>, 
 Guo Ren <guoren@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Han Gao <gaohan@iscas.ac.cn>, 
 Peter Zijlstra <peterz@infradead.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797242344; l=1582;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=WC+Dwx4GCZLQS1riuprVwVnHe4VVWo38i6+5bsaM0Kk=;
 b=F9MSubeIEwViZMzPo0aQZhIJgmsz3Sbs8Mt7TWQip7Lc6lEcI0Q9q/V6Anj5upukb6SvboJFv
 AlsIlPgbVzYAugxLSgnvxskEPr57J+Udcmo74SQjlc4HLmH1ecD97kO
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
Cc: devicetree@vger.kernel.org, Yao Zi <me@ziyao.cc>, Chen Wang <unicorn_wang@outlook.com>, linux-kernel@vger.kernel.org, Inochi Amaoto <inochiama@outlook.com>, sophgo@lists.linux.dev, Han Gao <rabenda.cn@gmail.com>, linux-riscv@lists.infradead.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The T-HEAD C900 CLINT has a memory-mapped supervisor timer compare
register for each hart. Add a clock event driver for it, so that SG2042,
which has no Sstc, can program timer events without an SBI call.
Firmware must set CLINTEE and allow supervisor access to the registers.

Tested on Milk-V Pioneer v1.3.

---
Han Gao (6):
      riscv: dts: sophgo: sg2042: Fix the size of the ACLINT MTIMER registers
      dt-bindings: timer: Add T-HEAD C900 ACLINT supervisor timer compare registers
      clocksource/drivers/timer-riscv: Mark the clock event device as per-CPU
      clocksource/drivers/timer-riscv: Let another driver handle the timer interrupt
      clocksource/drivers/thead-c900-stimer: Add the supervisor timer compare driver
      riscv: dts: sophgo: sg2042: Add ACLINT supervisor timer compare registers

 .../bindings/timer/thead,c900-aclint-stimer.yaml   |  58 ++++++
 arch/riscv/boot/dts/sophgo/sg2042-cpus.dtsi        | 176 ++++++++++++++--
 drivers/clocksource/Kconfig                        |  10 +
 drivers/clocksource/Makefile                       |   1 +
 drivers/clocksource/timer-riscv.c                  |  35 +++-
 drivers/clocksource/timer-thead-c900-stimer.c      | 221 +++++++++++++++++++++
 include/clocksource/timer-riscv.h                  |   1 +
 include/linux/cpuhotplug.h                         |   1 +
 8 files changed, 485 insertions(+), 18 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261214-b4-sg2042-stimer-2ef4b3830310

Best regards,
-- 
Han Gao <gaohan@iscas.ac.cn>



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
