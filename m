Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D868B606A33B
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 09:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lcuw+fvR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYGFzzmO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HaEQabYE5b9MJNKOGlNmXz36qMsqZezSZxhAH9s9rww=; b=lcuw+fvR0yOrZn+RPjhDc09/do
	P0585rRxaJUZ7RQT2wtrdF3pvb69DPd5ZuHLiQ/fGD7QEwbpaxBKzBeWUnI36PekoDhp5/K+MJZkA
	iiXnf0idNqQSi8RzePTDsI9RSBQVAfzSSSFRkea3tK2/vGZ8cJuj3iEtjbfbCXcxHZ4GQM82gKnL0
	iDGPYwORNgQ9L0MzfJFAgLFQWxKFRmE8PmcLawOWKflavRmDTRLyEmmr07A1n/0bPLw/dU26t8Eqx
	PAIUj5mUbWhyNZuMFGt8TS1XRU0eol3ANRqE7qOt+8S3c1v1ThULNr18DaPAP2WgddZ2sjmH9zO7o
	dWkMVMoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2pq-000000071yv-2U40;
	Mon, 14 Dec 2026 09:59:10 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2po-000000071yF-2OgY
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 09:59:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4338A45212;
	Mon, 14 Dec 2026 09:59:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797242348;
	b=iG3SlX/c3bOxhXhres9DYm8mCfYi2ob56+6cG6rdgQrcorXday7lh4rZU0zzPvomvzX/
	 yG5CbD/RiqCuun0o/jXTG9T/CmOP1p03pRjmwQhAPupiBPKoWSnM21KhKv/MzKO0209J9
	 rLbG3YM08yPG9/unSpvODlkSeOZ8hXEH7LYOkhhtOEJvASaLuaK4JfL80zQB/+BmZl72N
	 UKojDnk5yxr5qX3qlL09hpMc3XAyATz+ubasLJCBRNuklOnsro50VNkeFCllKdslM8N2R
	 2WFPAQeQ/elESxxkgTGC7G2GoGR0L2IpZeaxeHjJ7noh3zO5wqjuhoyvO9SOY9sAVuQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797242348;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bS5JtELIaCVFVTaEsDNipt85uyd+mtZuMjT8ITUOUfw=;
	b=NiJZvWr1mdDrtWL34rPRe3i5mGiJ2Voq7bSqie2230mLiZmb3WsIVvDEUEXxpGRJ2Ca2
	 BB7Vx4rJarebN+uxjx36YqawS6xJ9py4NrwWv++g3dXIXoIIctcFAuiw+LW8OFNh+tgNz
	 O2NavL9QEXm99/kj/9h/9yDdkbbtBqyJSH3oBvx/TIKTfitiIhdDOkvfTKT1ViDZHWOoj
	 U2DY+2uhjCpbR8Yoqk9iMb8i0Vt8LWUPqGNEkOzxHvBTglJEq9PlIL6JUO0aygjPD0Ytg
	 XR++izwasJhth1hqS9YMHVw55rvDIbV++c0ieojnsBeoAUBPItaXMUxifaepn4oNF9A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7FB6B1F01570;
	Mon, 14 Dec 2026 09:59:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242348;
	bh=bS5JtELIaCVFVTaEsDNipt85uyd+mtZuMjT8ITUOUfw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kYGFzzmOB8UEMgN8MiDx+7VWUAplqmAam4lBwzi8kp4IN0ynnq4hYZaAdATA4OseY
	 dPhDpZqRjDTnLyVFi0ig4fZId25nnGKDLpuitLe1o5Z93QU7K8GhhOfaHfZJQlbc9m
	 1U9D96WmVEZzT/VpnJEljrK3iEmFKAYFMifYOpiPrjqEhBd4Cm4NpjH1DhFRZURwQB
	 7WaB8ptdS+/WpJ9vecwjdSS0XZcIDyM5JEU3pxxPe3lRrKma9i7ihUoqfPj/sknISF
	 JhvJJjHFBqdOUlwE5bFidRG62BJ2kruVwKezNP7hChDQw3B4UbF5Q+O346BmmPBEHT
	 Mwo4DwT6BQpyw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0AAAF53AD9;
	Mon, 14 Dec 2026 09:59:07 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Mon, 14 Dec 2026 17:59:00 +0800
Subject: [PATCH 3/6] clocksource/drivers/timer-riscv: Mark the clock event
 device as per-CPU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-b4-sg2042-stimer-v1-3-1b6fd4be939c@iscas.ac.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797242344; l=1054;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=DRkEc+ZN8zuMQKpphOP4Sx1Km3Qharay1x0eBhLL++s=;
 b=/KWNUd2tCXkOOgNHfZmx68mTJ1OBT5eqYWClflm8BM/+ajq7fDrEk4RbyOEbUpJxm41UPaBfZ
 O+XX2XqOFwxDXgrJeQREiD68dFXawDiCMGYZIiufGZzrb12ScDOiWF5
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

The clock event device only programs the timer of its own CPU. Set
CLOCK_EVT_FEAT_PERCPU so that it does not become the broadcast device
when another device replaces it.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 drivers/clocksource/timer-riscv.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clocksource/timer-riscv.c b/drivers/clocksource/timer-riscv.c
index b310e6721fac774adf45f6e1aee00e490e66fb7a..c1e1b38f67c24f16b731d15b569e4b392e65c9ec 100644
--- a/drivers/clocksource/timer-riscv.c
+++ b/drivers/clocksource/timer-riscv.c
@@ -71,7 +71,7 @@ static int riscv_clock_shutdown(struct clock_event_device *evt)
 static unsigned int riscv_clock_event_irq;
 static DEFINE_PER_CPU(struct clock_event_device, riscv_clock_event) = {
 	.name			= "riscv_timer_clockevent",
-	.features		= CLOCK_EVT_FEAT_ONESHOT,
+	.features		= CLOCK_EVT_FEAT_ONESHOT | CLOCK_EVT_FEAT_PERCPU,
 	.rating			= 100,
 	.set_next_event		= riscv_clock_next_event,
 	.set_state_shutdown	= riscv_clock_shutdown,

-- 
2.47.3



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
