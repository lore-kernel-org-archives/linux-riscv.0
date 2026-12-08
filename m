Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EE63606A330
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 19:06:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=foE7KcDX;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Kjd6gb4i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WuvwptwJwHLJ1StX5I16R2R/iXvXpq1aCH/mHgvUrFQ=; b=foE7KcDXdYCVfs0gyo3S/TXIGU
	YdFzCRfFu7Vqr1WCvkgwQjM64jtsWfYhGy3+jt0v+TYsMBPB9QlF4kBUmpVjPlYTz+Gm/hAJcnjTV
	MlWJydFl5VAWSN4bTp8b4Kn4ox3TZLzRksupQbo1LkHKJZ4l29BCHD/0QFCxLc6Ll7a2TWEmP+7PZ
	gMKlqB4DUSbH37XlSa+iqEA87qvsYTEV+SvFxcGNnnyfqmAOpzjYq1CN1PkwvO7o+88T/B9xQCsyr
	S6H+Ejru+lNDXfMiphG4a6mV85M7ZBaxYjgkdNRowsfpGYQFIaMPZ9xcuSJDcwcozwM/oGcrbN21H
	XIiTVN9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0WV-0000000A4cz-36rH;
	Tue, 08 Dec 2026 19:06:47 +0000
Received: from out-220.mta0.migadu.com ([2001:41d0:1004:224b::dc] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0WO-0000000A4YN-2mtQ
	for linux-riscv@lists.infradead.org;
	Tue, 08 Dec 2026 19:06:43 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=YxXneqRiySvsV3nzO4ZeWiNuUNlt5Tvrc/yWU6JMBjc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796756798; v=1; x=1797361598;
 b=Kjd6gb4iLusw59aHGmbN8S20qBkQ3QDZtbAJG/Y0q19+JqLHNHXrZsx35+z0DFa3HSgWy9wH
 JFuz+/I8RXO6No9CZbbJxwUPdpqkLyz2bIvEW934i6KCDgtvFajNMRW4G/5m56DQYHCXIU+uPGB
 NvZF2Fy8WQmG+/7+fx0gjm+I=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id c5b3e2e5d5134946;
	Tue, 08 Dec 2026 19:06:38 +0000
X-Mizu-Trace-ID: c5b3e2e5d5134946
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Date: Wed, 09 Dec 2026 03:05:37 +0800
Subject: [PATCH 3/4] riscv: dts: canaan: Supply the K230 IOMUX APB clock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-3-1412e6c93649@linux.dev>
References: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-0-1412e6c93649@linux.dev>
In-Reply-To: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-0-1412e6c93649@linux.dev>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Ze Huang <18771902331@163.com>, 
 Conor Dooley <conor@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Ze Huang <huang.ze@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796756753; l=749;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=YxXneqRiySvsV3nzO4ZeWiNuUNlt5Tvrc/yWU6JMBjc=;
 b=BT9xVLow4WxUnM6SbJ5Zhxjp8Aj/O6cz8TxQkR9E9WMWR7lTioOruxwSEVf6PCndHBK19uqw7
 FDKT3O1hU3jBM3SCdxhqM84l58JWNSF/c+lE7+/TSVHqpTDUiRU1u0y
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_110640_850431_5603B043 
X-CRM114-Status: UNSURE (   6.12  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Connect the IOMUX to its APB gate so the pinctrl driver can keep
registers accessible after unused-clock cleanup.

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
