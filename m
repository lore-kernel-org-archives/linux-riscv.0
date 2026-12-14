Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EED3E606A329
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 09:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fdxOySVT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0z18AZS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zQ7qK+aBPqtszyHvt9WPgmM3Huvy9pBrTCnQKXSpr4k=; b=fdxOySVTKrzte75+ewIcuhCj5e
	gynFmRO0s1uv2fVhCyF+yz3ti+UyoURU2x7E+y2qsicRBFzWyMT5OiP7L0vvWGDBafSIALxlSgtqo
	NCfn/+V+1aS9vl8OJvHd718Xh9LkxX/wBlabxyXDZTZ8CBOGfnsNkDOTYkyWeexqkUzzZXxF9vQ5r
	TSBS5bPxx7F5BYuexTU3RP4V1NwMwIyYaOG/q6S/ZWJH2Yc3X28VXJlGqaPCK294B52o7eFMZjSKY
	jCz5rnw1UfVOH/aNzS04Nyb2QgFsRb4QYVJcHJ2d4xOFeXtK3QF4yZNmXhjL6WdA/QarmAFGLjEvs
	kSqUImgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2pq-000000071z0-2p7O;
	Mon, 14 Dec 2026 09:59:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2po-000000071yO-4A7W
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 09:59:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BB374452E2;
	Mon, 14 Dec 2026 09:59:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797242348;
	b=K0y6SAvAhQh9pqUYPn13hFaUeNPYUB7SnW6Z0YLTOakbtil+qcOhOHyW33bJokl5oAuG
	 zlxbsMUYE3KqQqMfBL4si958PrG7LxtYZbS+Mrkn538bj9bZXTV0xthRSwrZ08fISyaQO
	 mBrnFfzzE00DFJkk3TDgail3oBwu/HWlqjBqpmOc22GW1tzhSDJOiqTzhj8wXT7LDKjqw
	 OaIbN8ysFoLduIZsUcUlUJ0PNg9iR9GdcY3wLocOqi1+IzEvEE1TRPOoQx1uNlTFzvYhC
	 DjSb6P6s8Hm1hv/a/suoOAUYxpfpCwl7w7D2Dw4rHjdvh1ZujjOosfzTeog3kG9PFNA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797242348;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=y4qh+ZSLBd+zQ1AzXmqIqJJjF9H06ESyK16XKoy4Nt4=;
	b=XOtnWIPmc4X0BjiSYZfyHjayzK0D4U7ZJ0jNAdIdh8N+Mb2yU6C2YErxoF7r4ZwgXe/f
	 Rk43WoRBCqTvJLQ5OXYLCFYCGlX+0VhSdLyWNFdqujFDzlQjfA2dFHGR5mM9ALzAfQQiD
	 SSqfeH/RuOhnKXKLgm8zbnPsz0IOL5DityBALxLFHu23Q5mZRM4s8nOsG9ozrnMb4w8cr
	 7h+l9wqyq8Kxsy6Wt9iYon2IlkkAcGXO2zel2Spua6zWIQHoZkFGDRvcF7IevPt5NBWyT
	 V94iHJsGGevSj5zgDVDCEtU34HtNhbrd1kxGSihF8unleNcaTLjJMGzvfF1K/MR2Xyw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A907C1F01568;
	Mon, 14 Dec 2026 09:59:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242348;
	bh=y4qh+ZSLBd+zQ1AzXmqIqJJjF9H06ESyK16XKoy4Nt4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=I0z18AZST5SiMNOqJrwl96l/Fiuglk/6c2P0XAk1AeXeeOpEJVdcCM9PdqRuLrafa
	 uBcmM5I0Fpd8LQpq/CIItcvXnpyf8ofHBkxWLY81jQvBXN0+e3q21Jbmmtlm/evYpu
	 w56v6yafoXCzrO3t4eKHe99pojNjW5W4ueI+ijK1U7NI1X5+C/su8zXwfNv2/A+EFR
	 g3bHcMVn43nHKIQAOQox8H5Ag2J+Och33SiPx1U3DIod0kPSoNO9b1kh60h/RRSdKu
	 w61xy1A1U0ygPUlORs81pKNqNGSEkjtALjr7PlOsY4rITaenDCRjBqzsnTFaVeqZUP
	 EWHsjiZMtGnsA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3668453ADC;
	Mon, 14 Dec 2026 09:59:07 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Mon, 14 Dec 2026 17:59:01 +0800
Subject: [PATCH 4/6] clocksource/drivers/timer-riscv: Let another driver
 handle the timer interrupt
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-b4-sg2042-stimer-v1-4-1b6fd4be939c@iscas.ac.cn>
References: <20261214-b4-sg2042-stimer-v1-0-1b6fd4be939c@iscas.ac.cn>
In-Reply-To: <20261214-b4-sg2042-stimer-v1-0-1b6fd4be939c@iscas.ac.cn>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Arnd Bergmann <arnd@arndb.de>, 
 Guo Ren <guoren@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Han Gao <gaohan@iscas.ac.cn>, 
 Peter Zijlstra <peterz@infradead.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797242344; l=2900;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=B+1ZVbEAf9MavMIEjHjryWT63v64is3o1Hkij/2NhOY=;
 b=M5CIZ814/p5hYT8BssiBFTMWBxYWyw4TaakpPSqfaoDG7o/Hv5Gaz93rhMQI0KIbhVVmhjOhT
 1RGiCcm18CVDqctCGUL4M+bYP1PUrnwlfs/wPCQDvszy6sK59Qr/i04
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Han Gao <gaohan@iscas.ac.cn>

This driver requests the per-CPU supervisor timer interrupt. Add
riscv_timer_set_interrupt_handler() so that a driver with its own clock
event device can handle that interrupt.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 drivers/clocksource/timer-riscv.c | 33 ++++++++++++++++++++++++++++++++-
 include/clocksource/timer-riscv.h |  1 +
 2 files changed, 33 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/timer-riscv.c b/drivers/clocksource/timer-riscv.c
index c1e1b38f67c24f16b731d15b569e4b392e65c9ec..1867776c2dd335ea40531f5358adae71f9e942be 100644
--- a/drivers/clocksource/timer-riscv.c
+++ b/drivers/clocksource/timer-riscv.c
@@ -32,6 +32,9 @@
 static DEFINE_STATIC_KEY_FALSE(riscv_sstc_available);
 static bool riscv_timer_cannot_wake_cpu;
 
+typedef void (*riscv_timer_handler_t)(void);
+static DEFINE_PER_CPU(riscv_timer_handler_t, riscv_timer_handler);
+
 static void riscv_clock_event_stop(void)
 {
 	if (static_branch_likely(&riscv_sstc_available)) {
@@ -140,11 +143,39 @@ void riscv_cs_get_mult_shift(u32 *mult, u32 *shift)
 }
 EXPORT_SYMBOL_GPL(riscv_cs_get_mult_shift);
 
+/**
+ * riscv_timer_set_interrupt_handler() - Set the supervisor timer interrupt handler
+ * @handler: function that handles the supervisor timer interrupt of this CPU,
+ *	     or NULL to use the clock event device of this driver
+ *
+ * Another driver can provide timer hardware that raises the supervisor timer
+ * interrupt. Call this function on the CPU with interrupts disabled. Set
+ * @handler when the clock event device of the other driver starts to use the
+ * interrupt, and set NULL when that device stops.
+ *
+ * Return: 0 on success, or -ENODEV if this driver has no timer interrupt.
+ */
+int riscv_timer_set_interrupt_handler(void (*handler)(void))
+{
+	if (!riscv_clock_event_irq)
+		return -ENODEV;
+
+	__this_cpu_write(riscv_timer_handler, handler);
+	return 0;
+}
+
 /* called directly from the low-level interrupt handler */
 static irqreturn_t riscv_timer_interrupt(int irq, void *dev_id)
 {
-	struct clock_event_device *evdev = this_cpu_ptr(&riscv_clock_event);
+	riscv_timer_handler_t handler = __this_cpu_read(riscv_timer_handler);
+	struct clock_event_device *evdev;
+
+	if (handler) {
+		handler();
+		return IRQ_HANDLED;
+	}
 
+	evdev = this_cpu_ptr(&riscv_clock_event);
 	riscv_clock_event_stop();
 	evdev->event_handler(evdev);
 
diff --git a/include/clocksource/timer-riscv.h b/include/clocksource/timer-riscv.h
index d7f455754e604f46abf006d40fc352cef952c4c5..c73e9d3e3b2c1903a320d18078c4c5c91e95c52b 100644
--- a/include/clocksource/timer-riscv.h
+++ b/include/clocksource/timer-riscv.h
@@ -12,5 +12,6 @@
 #include <linux/types.h>
 
 extern void riscv_cs_get_mult_shift(u32 *mult, u32 *shift);
+int riscv_timer_set_interrupt_handler(void (*handler)(void));
 
 #endif

-- 
2.47.3



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
