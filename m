Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE49A606A31D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 06:14:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FRcwZM70;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=JnyDWgNh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:Message-Id:
	MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9K8KuZqL2GNcOEaI9HVjhno0AXpR83451RMu5f443Ok=; b=FRcwZM70Aqahmlgg+gUEqGqyI6
	4u65UdLQaZYBFvI7KEsS9s1WvCPTWmaRagnUCZs5r81LGnwV6iRnpQXfunoc30QkW6ThaLcNP6rzx
	lUSloEiLjvHTlKHd66JVfbXB6ITGwrEsoJwry66bHykluf/bz+5CstWKcwLie9Fhmyy3rGH0gc8KL
	FZnKosdJQGmI4LctEulZJ7BSnah3PVtIWeXsRfK+RvlCekQR5Eqt60koEvWK3P0vTdIsdal59/lHK
	/Yh++eV3MjQuSYHnAlhx4xh4pS05h3J3JZP6wo0UbzkZVmnpzn2UesXT8/PHGknlBEKFq+S948Lum
	74sPmzkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbAwA-0000000AwLC-3nys;
	Wed, 09 Dec 2026 06:13:58 +0000
Received: from smtpbgeu2.qq.com ([18.194.254.142])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbAvj-0000000AwEl-2uKN
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 06:13:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796796790;
	bh=O19BGbyVwnB3L9MUh0z33pksNDe7PoH55xIFD/TAlMQ=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=JnyDWgNh2z+aWHuGeCKw2zeLM69tCBSMucKDHfoauSL8hkhfkQQzRZNtX39/wsf6p
	 d8Rv1JfNTKEZvbw0hyHhS7jbU3NV10lIGELELaEigafe2aZpciqQN7Cu9sK7FpXRF6
	 2tH+OdIcRZwTySPaX/ewyqHs7E3x6sIykMtoPZpw=
X-QQ-mid: zesmtpgz1t1796796788t889463c7
X-QQ-Originating-IP: j2jaXvIP+00hzmR1e7o7QO4B3xhP0xDp+vY9nhba1D0=
Received: from = ( [183.48.245.196])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 09 Dec 2026 14:13:05 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 4178874071767953873
EX-QQ-RecipientCnt: 18
From: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Date: Wed, 09 Dec 2026 06:12:48 +0000
Subject: [PATCH v6 4/5] riscv: dts: spacemit: Add the K3 APB timer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-spacemit-soc-timer-v6-4-88c540359468@linux.spacemit.com>
References: <20261209-spacemit-soc-timer-v6-0-88c540359468@linux.spacemit.com>
In-Reply-To: <20261209-spacemit-soc-timer-v6-0-88c540359468@linux.spacemit.com>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1546;
 i=troy.mitchell@linux.spacemit.com; h=from:subject:message-id;
 bh=eQMxzwcGT63jJp9/lADCdUWTiw98Ed6NzEV5vLrvKZw=;
 b=owGbwMvMwCU2g/N9w09jE33G02pJDNkSH+MCAlY8d3+ouNJpiVr8w0TBmPB76xSeX+jxWHteT
 mfel9CVHaUsDGJcDLJiiizdD3i2FfhE2RYIFPrCzGFlAhnCwMUpABNpz2Zk2PebyS6YZd13l/4b
 0Q7sJqvmJk5Jq1ASy+s9kLbU8P6KYEaGk408y19ee9T1X/OP0dwnMa9y70Vtuf9oR0RWh9P7Jl0
 zJgA=
X-Developer-Key: i=troy.mitchell@linux.spacemit.com; a=openpgp;
 fpr=3FE5535CF1B0E658E57DB59BAE1C2FBEA7DB42E1
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: MA1Hj+LbltxIQjZIhXeywy9FmS+Rx3OYLT9MKXfPd+ELgblzH0Z7deWB
	FPBBs7juvhbyHnHwbBLNV/m0KK0t3lz4kMOjLnPyD+hugl9MdIBDRnTtd7qZKuv9yr/Ey/j
	fn+S5zE7DGr76yMqSnfLyxel3omy/QXA6n8gifzLjyPIXzMLCiGIC9dnWKQvaHsOkBUCaeG
	jjwsVUrHr7zj+TH6SW/ErIM0aeA+8TdQNNBF8lh5a2VEQBr1a/dxyf3FpLkpfJUwfZDpz/5
	BKmIQuxGH8cwA3YE83wSZK8EONVY6LliZfCG0QczxXpX0+ijfefAGBF+cu6tCNTg24w1OHP
	nhUw/0Lut64jbuR7g45sG2SV61J0xwuc323NefGWv/4lRfwhsfQQ93I9JtlkvPe06ZPSgym
	tvco36WRMf+/w0VhltBA0dOAHSEy3PUT0qsx2q08WGTe345DZGxjz0fZbGO+cQ9MXwyDC8e
	bSDTpMLKsqjnXHgS0ARafjMLff1wj2q8yjacoaF4CDTidfK7a35SDeMVWpUXEfe5kukMzTp
	BPg7h0p6fVe1Dx0Ig1hq1KWoq1oyR0781AaJNOyw2wH3iovb/i6VCqpcoU6TljoOpA2XeEE
	YR+TULlGJ2cYAL1r5yBsNQuThCx3r9QsiXSsAkzfZgJ60MozLLc/dZruOR093MRdY9CXMMt
	f+itE/kXId+gVa8zndgQIQnt1YWtnjDyNMvu9DmAP3eIqn+nbxY/S70B6Td9izS76RHrXvC
	8pRMlDwGqXJns1KK+xVlsAEC1+IDj/pebGUH20rFy8/SE/6YEk2GjiZSS8uXB/yr3AkxWEt
	J2vqjMwkXxOOhEewW9FfAlWJEyDPsGUBZuH5LscLWf5GdOo3/ykBjDzQJNTcupNagC5nJbD
	9HJhd6F2dARs39G0eF5nhJcyaXdRk6lHMtwRVIW7XURTAQkve3K7l5ZHzfXnzEmADwUYKEB
	Zisn9CRKS/FHjHKSeDnP6fzuo4tnN/TLc//NiFMQH3NzGx6Khc7XWPrzcUVkm6Z4gFVGUC4
	OCq4+2rTCAdVUYPT4zGHZsuldSTMCabDlEJ7mXrHQay7tbs24lM0sy9ZomC2jaYCijg/NRJ
	INEDNMFbv6KghQrON17F2gbJYQUUPA72rpwKWYtFjSHijDHg53eB36bnKardwvN2Q==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_221334_178019_55F51412 
X-CRM114-Status: UNSURE (   7.45  )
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
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, Iker Pedrosa <ikerpedrosam@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe the APB timer at 0xd4016000, select counter 0 and wire that
counter's interrupt so the block can provide a shared clockevent.
Select the oscillator-derived 1 MHz input and connect the functional
clock, bus clock and reset.

The register interface is compatible with K1, so use the K1 fallback
following the K3 compatible.

Reviewed-by: Iker Pedrosa <ikerpedrosam@gmail.com>
Reviewed-by: Anand Moon <linux.amoon@gmail.com>
Signed-off-by: Troy Mitchell <troy.mitchell@linux.spacemit.com>
---
 arch/riscv/boot/dts/spacemit/k3.dtsi | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
index e89d2cc5ca8c..9584bb93bf33 100644
--- a/arch/riscv/boot/dts/spacemit/k3.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
@@ -777,6 +777,19 @@ syscon_apbc: system-controller@d4015000 {
 			#reset-cells = <1>;
 		};
 
+		timer1: timer@d4016000 {
+			compatible = "spacemit,k3-timer", "spacemit,k1-timer";
+			reg = <0x0 0xd4016000 0x0 0x100>;
+			clocks = <&syscon_apbc CLK_APBC_TIMERS1>,
+				 <&syscon_apbc CLK_APBC_TIMERS1_BUS>;
+			clock-names = "func", "bus";
+			spacemit,counter = <0>;
+			assigned-clocks = <&syscon_apbc CLK_APBC_TIMERS1>;
+			assigned-clock-rates = <1000000>;
+			interrupts = <26 IRQ_TYPE_LEVEL_HIGH>;
+			resets = <&syscon_apbc RESET_APBC_TIMERS1>;
+		};
+
 		uart0: serial@d4017000 {
 			compatible = "spacemit,k3-uart", "intel,xscale-uart";
 			reg = <0x0 0xd4017000 0x0 0x100>;

-- 
2.56.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
