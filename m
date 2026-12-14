Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0431F606A32C
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 11:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AIggMh+2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckS2toQN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gwTzHtfIwxTTFj+JOu56l0ipZyuQHApPFi5tygR/z1w=; b=AIggMh+2uE4+TTP6LBIG+1hb4l
	e3ZwPqpAeOsMn5ATz/KlaCDjSH+6/glRMT1KkSB2yv0/RVjS7std/XketAvv4378xXHIrgQwt7S/y
	nzQiYqrL6TLVDFcy4RyUsDnwZHhx48Vy9cp95C7tFW4StW1Ix3zfiSJcoJpfEWXe3gAdSr4Yi3087
	pgx8sP+jt4+UFk9ADzE9nEs2Z8gmRYoB4er6JUbWzCmAQoJ29gqInsBQncjo3j6iB+/mTihUsXASS
	9cRRQeYzbKLilM/QMs2/P+USdC89MJ3m29Q4NCbFPfgWDKz9/a+DsYI0IyBRZxE9lo7TDa90QuMs6
	TZM+6DCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Sm-00000007ObW-32TQ;
	Mon, 14 Dec 2026 11:43:28 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Sk-00000007OYh-0IKJ
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 11:43:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CA7E541432;
	Mon, 14 Dec 2026 11:43:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797248605;
	b=TZubEk4l3KPh/wnC6xoXAswHLm+oAxTSYmGBP749RIRGI0BySZ7lK+PW899+K4PKl2q7
	 H6Y51IRDxVsguJxEl3zxcPYYF1A4wV7zS1z3pa7rue1TshWaTwuokbdj5LiSWx+8cobby
	 wMiec6deEyV2miWCY4fTYdrFi8Lz6ce+uMxiLIT8FJDFfMlIzglpY6gbzo3uVso68OxrU
	 hiWM8ulLXpfSOXQG04YB1NFTc57kSzCcr8ChkPCB0ZKI2zykIyojj6lSvGKhZCoQ/OcMa
	 kZYtT+sT8Omv4/atfEZqSwdtcddpJYroLHwKq3/e5ZioZ7oqxDB8xqLytFVWDlKjVWg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797248605;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SjW9zxFHwsEWTnQQ0pkbq3rCcROUlf+S3T+t5lxcxC4=;
	b=XwlH5c41g+B+HBmctK56rOD4UyKck5UyLEwIG26gjdXwrxc0XE637D8JAKEiYsQcdI2o
	 3Pvfr/eR0ZJFnHs8Y2zXMtX0n2af0pdYvUMHWWRR8Q9dY1SdgMiPElpK4mfXJhSqBB0XM
	 KJDiDGN9/sqK4CNgT5j8mDSDG68fqNKRQcyQK8ww/RmiEBTammlvBPUu2l2S7P0FIAgkb
	 1v0ejJP2hnEciH52Y7ZnvKuCPIEPUUYVpzoyRxsN1gzR5VjL3NfmpxQg/HwP3scbzT/wE
	 WiIxFwH5smAsaUYzdeawcR7V+5EuKC7SYAZBQe+tBSH2DumW9GGHYo7B9oTQsSUTouQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 16D821F01567;
	Mon, 14 Dec 2026 11:43:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248605;
	bh=SjW9zxFHwsEWTnQQ0pkbq3rCcROUlf+S3T+t5lxcxC4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ckS2toQNTrFlR0HTamhFwA7Ms4ICg45NBQ7OaqRBb/9AVyVstdixgoaAee3n5vQTQ
	 tStGu2VwwbQv2I6TrZyZ53I+hYXXuPgOJwap9C46OmpfnDjrExVg6mehEeYztxYvhU
	 m1Lr1ceY18SZ2ebILI7S6VoBJI3rWThT7kJhuSG3O2LoMWlxtE/gOFtWOHRh/3CbXi
	 oZBI3xuNMjjQZHOWQRZDUHYLZ7Pit9gJ1g+cu8+SKhJWRxw5g6Aeoapib/Wn9RSCHA
	 fUcyXJIYyKBqfs3h/qn5XKgU2sMM092xrgsx3fuRyr6/jlNhb+rH0mJBCL7U0ji4Rw
	 6p6a6oSiVFcHg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 95DC653B68;
	Mon, 14 Dec 2026 11:43:23 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Mon, 14 Dec 2026 19:43:20 +0800
Subject: [PATCH v5 12/12] MAINTAINERS: add Zhihe A210
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-a210-scmi-v5-12-11697f355c38@iscas.ac.cn>
References: <20261214-a210-scmi-v5-0-11697f355c38@iscas.ac.cn>
In-Reply-To: <20261214-a210-scmi-v5-0-11697f355c38@iscas.ac.cn>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Zhiguo Zhu <zhiguo.zhu@linux.alibaba.com>, 
 Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Samuel Holland <samuel.holland@sifive.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Anup Patel <anup@brainfault.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Michal Simek <michal.simek@amd.com>, 
 Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, Michal Wilczynski <m.wilczynski@samsung.com>, 
 Icenowy Zheng <uwu@icenowy.me>, Inochi Amaoto <inochiama@gmail.com>, 
 Yao Zi <me@ziyao.cc>, Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Vivian Wang <dram+linux@dram.page>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Paul Walmsley <paul.walmsley@sifive.com>, 
 linux-serial@vger.kernel.org, Han Gao <rabenda.cn@gmail.com>, 
 Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797248598; l=886;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=m+pWoA44YGXjADSfqBD8rsIh/FHF9lxW1mKFZFony+0=;
 b=UB8XopYMZqK4nX4WlocCntmbeN4Lo8x11i4V5ynlCV11OV8/p8ZIqA2WBmojZAj6HJCyxlhlo
 ngvkOHeN6piDca9d7t8QOqZJONtTuy1ZbIytBjzlm0/yFdFOFkIIJBG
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Han Gao <gaohan@iscas.ac.cn>

Add Zhiguo Zhu and Han Gao as A210 maintainers.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 MAINTAINERS | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 38fdab4554c6..7472f7c9dd27 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -30897,6 +30897,16 @@ L:	linux-kernel@vger.kernel.org
 S:	Maintained
 F:	arch/x86/kernel/cpu/zhaoxin.c
 
+ZHIHE A210 SOC SUPPORT
+M:	Zhiguo Zhu <zhiguo.zhu@linux.alibaba.com>
+M:	Han Gao <gaohan@iscas.ac.cn>
+L:	linux-riscv@lists.infradead.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/pinctrl/zhihe,a210-pinctrl.yaml
+F:	Documentation/devicetree/bindings/riscv/zhihe.yaml
+F:	arch/riscv/boot/dts/zhihe/
+F:	drivers/pinctrl/pinctrl-zhihe-a210.c
+
 ZONED BLOCK DEVICE (BLOCK LAYER)
 M:	Damien Le Moal <dlemoal@kernel.org>
 L:	linux-block@vger.kernel.org

-- 
2.55.0



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
