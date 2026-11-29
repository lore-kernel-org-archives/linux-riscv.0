Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B7D606A326
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 03:26:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AIoyTiC8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLhyqXFK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mu03q7oRtBTj/zX4SZQNV4x8oCD9eD7Ebi6s9vhq5Tg=; b=AIoyTiC8lDVGGMmsxuVPxn40FT
	WiQaWUUy0wsGTqOhjnFsFIgW0esguFMQcE0nRviR8Kwtr6Yy/oudD5C9Elo40AsUW4mLcoUHHAmDA
	3kAw2FJ5z1yd6HOmF3CVLrLirTudBFG14XftbPmnVva1zGKRTu+Vi7LeUwtQdnOrtM7S2fwG6hCMR
	iBgFqJK2+vw7XxmZn7git6nJWFbYPwZ2mJ8FElzmDWbScQ9MsIQZStfwWNHi8GeGaEL4kUjqP1D/4
	e+ZkyvPwOZc3qXG6pvR4/oz/hYckIQOOmpgVMHWqAT0uETPdc1lgDrg4cJ7oNApRP8l+KcxxryV5g
	dXYacYDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXVYe-00000001WzV-2ZLO;
	Sun, 29 Nov 2026 03:26:32 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXVYd-00000001WzP-2Pnq
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 03:26:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B348E60CBB;
	Sun, 29 Nov 2026 03:26:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9CED1F000C1;
	Sun, 29 Nov 2026 03:26:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795922790;
	bh=HvrOLubIg24+B4U8zjmC3NgmgiJT7Ze0LL2FU5X38Bs=;
	h=From:Subject:Date:To:Cc;
	b=KLhyqXFKrOhwWfxUz1kVn53ZIM/d8yg9c2NKWt0WGhIK9VRrXMob5oWUfF++IGdoS
	 ClZ9p8p6uuZDzse83Zyawjqp2h1anPWEvuiTQKadKS+vLJdLBR0JGsWTafQkfCZUUI
	 9e9de1USDERLOstwdhjhbqppn/FkiSd9CsygGprptwZNCLunLwylMJ02elbsQn+75E
	 UC7KAAmuLHMow/sHLBNXU/P3n8mpA7kPOG8NJcDYAvRC03u3MLD6G3+zDwMLZJKzqV
	 vmQITFJ1CEZJ7Gu+wTgj1kB75JCNORCIujEbop+3hkrVGFUzVhUCec1fFioTlxwq5r
	 ijKLR2O+5uhdw==
From: "GUO Ren (XuanTie)" <guoren@kernel.org>
Subject: [PATCH 0/3] irqchip/aclint-sswi: XuanTie C9XX generic probe and
 csky compatible
Date: Sun, 29 Nov 2026 03:25:19 +0000
Message-Id: <20261129-sswi-v1-0-003d9b8b9588@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAB+bC2sC/y2MQQ7CIBAAv9LsWZKCQMGvmB6AXRSTtgqtmjT9u
 2g9TjIzKxTKiQqcmhUyPVNJ01iBHxoIVzdeiCWsDKIVmnNhWSmvxLQ8RsNRkms5VPWeKab3b3P
 udy6Lv1GYv+3fyPRY6n/eNfCuEAvTMKT51BjsIlljVNAiBuus8lEptOiFlGh1J5xxDgP02/YBI
 AFGmLQAAAA=
X-Change-ID: 20261129-sswi-643f81d4ea01
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Inochi Amaoto <inochiama@outlook.com>, 
 Inochi Amaoto <inochiama@gmail.com>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Chen Wang <chen.wang@linux.dev>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-csky@vger.kernel.org, 
 "GUO Ren (XuanTie)" <guoren@kernel.org>
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series cleans up the XuanTie C9XX support in the aclint-sswi
driver and adds the csky,c900-aclint-sswi compatible.

Patch 1 drops the XuanTie C9XX specific probe: its sxstatus.CLINTEE
check is redundant because the firmware (OpenSBI/zsbl) always sets
CLINTEE before exposing the SSWI device in the device tree, so the
generic probe can be used like the other vendors.

Patches 2 and 3 add the csky,c900-aclint-sswi compatible to the
binding and the driver; thead,c900-aclint-sswi is deprecated.

Signed-off-by: GUO Ren (XuanTie) <guoren@kernel.org>
---
GUO Ren (XuanTie) (3):
      irqchip/aclint-sswi: Use generic probe for the XuanTie C9XX variant
      dt-bindings: interrupt-controller: Add csky,c900-aclint-sswi compatible
      irqchip/aclint-sswi: Add csky,c900-aclint-sswi support

 .../thead,c900-aclint-sswi.yaml                    |  4 ++-
 drivers/irqchip/irq-aclint-sswi.c                  | 32 ++--------------------
 2 files changed, 5 insertions(+), 31 deletions(-)
---
base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
change-id: 20261129-sswi-643f81d4ea01

Best regards,
--  
GUO Ren (XuanTie) <guoren@kernel.org>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
