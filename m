Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66339606A320
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 17:01:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2k58xj8g;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TKRb+DbC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UJ8HhDl8cKRHYeaSFv+S0/9P9FdFfJeFfUkpZCRHt7I=; b=2k58xj8gTPxd7ToK30XA/DDTO7
	yuidcJU3d0/MVwXrd3cCGri96F/9+HOoWNSkV1nHRKh+bDUU6D9FgJKSuHUP1aI60RtcmX5bmUw92
	UBrj+UwtefGX+0dZdYrBJBo8MNSZZxo8UjEMlzpQmENDeqoec+3goLj4vkAa7FMRxvUUoSWVamgZP
	/0hQAeq03OtBvAxerWxFdMWYTB/fsLNLWuJepYw7YSfrK8/2uPgfpaG8VcJ8vgc5FYz2ODOebOCEU
	8TTxyOcJ4SP0hMxIFY9bT2+2XjcODPoBZrHTLm/kuULIAAAloJuGU/LS2VDE3qAfpEpjAZxHd6vtk
	2ykov7XA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsNa-0000000EXIN-1zPv;
	Wed, 16 Dec 2026 17:01:26 +0000
Received: from out-57.mta0.migadu.com ([2001:41d0:1004:224b::39] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsNV-0000000EXE6-2l7t
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 17:01:25 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=D9FZIQBhbjrsqaOAGIJt1etj05hw7W0QWZ+3M8iG96g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797440478; v=1; x=1798045278;
 b=TKRb+DbC5KSfTO8/peYCTNvHE5dUkX2hTMFube1A115c/BuIlW+el2idtJHBk5OejHsOW5Xt
 QbR8N7Ue82ZZpfNkzUcF2AOv/xldu78dKqbROtygf5Qx9b0d9W8QmiN9N2sNaQMqCwTI4e/0b8f
 2Q30jx4qEkgbvYKMdozA7Wuc=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 5cc5199f6b050a98;
	Wed, 16 Dec 2026 17:01:18 +0000
X-Mizu-Trace-ID: 5cc5199f6b050a98
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Date: Thu, 17 Dec 2026 00:59:50 +0800
Subject: [PATCH v2 3/4] riscv: dts: canaan: Supply the K230 IOMUX APB clock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-3-c22810a91272@linux.dev>
References: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-0-c22810a91272@linux.dev>
In-Reply-To: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-0-c22810a91272@linux.dev>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Ze Huang <18771902331@163.com>, 
 Conor Dooley <conor@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Xukai Wang <kingxukai@zohomail.com>, 
 Troy Mitchell <TroyMitchell988@gmail.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Ze Huang <huang.ze@linux.dev>, Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797440410; l=909;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=D9FZIQBhbjrsqaOAGIJt1etj05hw7W0QWZ+3M8iG96g=;
 b=05oY3dRL3dedo/qOI7r39ghFc05psDukyC0iT9Y1Q23HFYxpx04rxMlUVJF9htQ3FjSzcPFE+
 Wn81h5tVbkPBB+ShvydvJuuky4MSTiLEIBE+yXnG7m9tICJ0NzGJ7pv
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_090121_886568_F37C12AA 
X-CRM114-Status: UNSURE (   6.92  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The K230 clock provider exposes the IOMUX APB gate, but the pinctrl
node does not reference it. Connect the clock so the pinctrl driver
can keep the registers accessible after unused-clock cleanup.

Fixes: 8f0a393b7d91 ("riscv: dts: canaan: Add clock definition for K230")
Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
 arch/riscv/boot/dts/canaan/k230.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/riscv/boot/dts/canaan/k230.dtsi b/arch/riscv/boot/dts/canaan/k230.dtsi
index 6dcb628a960b..1eb1e3936051 100644
--- a/arch/riscv/boot/dts/canaan/k230.dtsi
+++ b/arch/riscv/boot/dts/canaan/k230.dtsi
@@ -98,6 +98,7 @@ rst: reset-controller@91101000 {
 		pinctrl: pinctrl@91105000 {
 			compatible = "canaan,k230-pinctrl";
 			reg = <0x0 0x91105000 0x0 0x100>;
+			clocks = <&sysclk K230_SYSCTL_IOMUX_APB_GATE>;
 		};
 
 		sysclk: clock-controller@91102000 {

-- 
2.56.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
