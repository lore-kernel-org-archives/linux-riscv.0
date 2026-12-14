Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95214606A33B
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 11:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gLq0Z0TR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YpAViowM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3pafdY9xRJ9zta5PxmWHqBWqdJe4oidgP1jboaXj+Fk=; b=gLq0Z0TRgl8UIIQNFYOh025y04
	7yksJM+X31ELO5B2AHMGCLqxOQkYWI/gq85LNToP/7y+JMXLih9KQUqjyn+O3ckuinaB3As7I4DPN
	bX1Ye5abncn2cuDdO0Xxpj2SKzQDD+PUhCnHNm88gr+ArVjZbgkm9ms+Ay6btQe2X/ICMf1IJ8HgB
	G9QEZbL6QKjsOXYtnSiI8jwBy9xy2y3lSFdD5gbLdGh6WPyyfO+qih3Xnl6fPmd6Uq0X5bzUtAmQw
	Rnqef9syS6LtxBc+Pbkdq6sIY42Vxmt/Tal9GKhu4bUQ5JWqQM/d7g/zN49wsKXRovfxQ1452z4w2
	9V7ALCRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Sl-00000007Oa8-3546;
	Mon, 14 Dec 2026 11:43:27 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Si-00000007OYF-494F
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 11:43:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B84BA41257;
	Mon, 14 Dec 2026 11:43:24 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797248604;
	b=y5ZSEMCMPzzbFgo6gJuFYz3Os9Jze3SB67iaT8uIwKdBlSqavJ+sgi4jD8r9bu/3ogRB
	 6EP96Ht+Bo3BsAMBy59/KRhKUK3HNO3atvSKYSXh7UEyQYr8UpN/hiClyP3bCDzZSGf1M
	 y1ZhyJZvOd+pXcAfbA+9u5sEPLvjjK/7Sh4kIppND9HmhLXBvEwaOJrH2rOVKVO/rkewl
	 6xhdR3C7R6/RBAq7H8hFc3PmtRJ2OmmboFfLe97xlXPs0bHgr4UJibepKmVSQ4CjMDWhH
	 OzGesiHmAPJmYTUyMPr5ENX9uJOFqdMQw6a2yPOrpim3K1ecE+YvSRO0Y/rbRxm9ALw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797248604;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=E+Sl1Gk0Izp8iNjXVvH7BXDYK1wVBrrJEHxdo0B8yl4=;
	b=rSOpj6VI+ls5mEc3MbEL1Ci4NObFeZI37IEa57ELAwYIAsO14VqxOaliWAoBSnA6cz06
	 psum18BwQBuy8i+H41SmzjEb5sr6+DVNOXQQZQrxgtWR6ARuPowfe97h9KBuS5WJO3Qn6
	 SYgnZ3gZ7ljSHbnkss/HLjJN4i6cV4Zsq4s0c/90WYQ9u4vmD/RRJmWZn1Gzxf4E0Sm/J
	 JcXYJhsGAQ2LAzE9EgTVlKBz6LZCS5Ds1KgrsVqsA/Q30Fagng5sTYa2ASar1Qio3VBdZ
	 2PHoNFXCiLQ6AHwStl1o9QGXv++tTCyh8BFNEccxpfQQGpL1LdX2qdsHuBVZ6sAV41A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9091A1F01565;
	Mon, 14 Dec 2026 11:43:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248604;
	bh=E+Sl1Gk0Izp8iNjXVvH7BXDYK1wVBrrJEHxdo0B8yl4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YpAViowM5oBCGaZxDnh3UZ/VwqbtUDZNGBHq0QyOES1fuOS8hDTv7hoDSSt7dEvRt
	 12rZwjEEBAd6Wne2nPG06ezY2cliOTEeU7wDgKRB4xXUkS2CjrWhjtCdXVZeAQHHQw
	 GLvsf6ijSycidhpSe80T08ikWsT2fgkvDcOOFLn+PjbPbxpDO8zp6FIfJXKH3yvSLP
	 RYs5VK/EHg2KmPNUmvyRdp4mZVqPj3Jm7LMHKHeOYep/ERwifJ47EqKj9LPmyMZxdS
	 Q+hz9OdhekqZUg8FlC0r0ZYVv35eCGODlRsYFzmB49bBNc/T4zQmRS//5dTkb8omnw
	 0ZJJHUoXqx6eQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EBEE853B5F;
	Mon, 14 Dec 2026 11:43:22 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Mon, 14 Dec 2026 19:43:17 +0800
Subject: [PATCH v5 09/12] riscv: dts: zhihe: add A210 module memory
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-a210-scmi-v5-9-11697f355c38@iscas.ac.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797248598; l=777;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=YcgMhPuDLQowVTt+MvNEeWTBEwtrbKzVnPLSZwTdXCU=;
 b=6ly5vTsTZdQ4EXFhThjS6XstfnsPwn7UAnUXNzYAy/ikEHFBJAvbxGcAPdTH9ETund9Di/yAG
 Jxah5S5mCPfDF54Ggt9mvjIvpwmoLLdxfyJClF4yXPggH4Di+F6CbDl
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

Add the A210 module memory node with a default 4 GiB range for boot
firmware to update with the detected capacity.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 arch/riscv/boot/dts/zhihe/a210-som.dtsi | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/riscv/boot/dts/zhihe/a210-som.dtsi b/arch/riscv/boot/dts/zhihe/a210-som.dtsi
new file mode 100644
index 000000000000..a77447e402d7
--- /dev/null
+++ b/arch/riscv/boot/dts/zhihe/a210-som.dtsi
@@ -0,0 +1,11 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+
+#include "a210.dtsi"
+
+/ {
+	/* The loader replaces this reference capacity after DDR training. */
+	memory@80000000 {
+		device_type = "memory";
+		reg = <0x0 0x80000000 0x1 0x0>;
+	};
+};

-- 
2.55.0



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
