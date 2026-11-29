Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFCED606A325
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 12:33:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QIi6sRlx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ga6QIZUF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SN7Nxh5C01A+kvAAYKt3nZxYb8HcdvWmEfF0rTbZEIc=; b=QIi6sRlxppZbqNtbSV+72+dnt8
	9m/k9gUeWds/+Gg4ZPJ9HQYAf8beVqPAL8HIVnogubNwnoUW0h4Bo0auKE60pnM5Z+vutmSxwufD2
	QsMp3SqbRCycxZbCJsc5UOWuO3inmnOS9wfNguDVRsFo/2xxhTioU1efz55OxT1zFccYWwMMUCp4B
	fF51qsxjJpUE6/NCyRW+zy4ylz+MPvh2tyupr+laQBzRJenaAnKUikxQS1Lnzhq4fxsX7ZDYU5DaU
	jnKGwpCCUnd+o9UIP0sQbykanql12WUx3wgwa+AGNrxh5f/gm1jrO9yINeqkYoal/olgJ1gew4iFi
	5QKV/dyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXe64-00000001yOX-32Qj;
	Sun, 29 Nov 2026 12:33:36 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXe5T-00000001xgl-2cKW;
	Sun, 29 Nov 2026 12:32:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5ED61443C5;
	Sun, 29 Nov 2026 12:32:59 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795955579;
	b=Ej1wKvKPmq1e7lgQu194EtCny+y5H2cO4d70EOBOcU8DFB4Vw/orIXPnd4Env1TjFfC6
	 U4EOEqIUTDNSH+3xsLpeXpVQ3luEAntNaj0qhHeFuPj+g/xkBz/LiEPVzzlkGm19ibtcW
	 aLvsYc5GAAOHRKzoTvnceXTvyq6w8PFhretMTwBARrnboReWZHO/4zZbhNkFU8acPnRCT
	 uAGHzMf67t/2XYvsAbxo+VVye/UNd+cBQ111fm+SJhwB38W7PenSeH8m+2m9WxNRcy/Ao
	 czkZtJ3T1Rd5p8C5yDKQAV+HQo/Xq8t4jMqAceJ/aiItYBq0fTcTuLvH64pg/CTZfKA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795955579;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=DnCiD7XxvSZ73lFeeF55jJTAiG+pFoAeP8wKTw24q7A=;
	b=pAdm5bxoApEKjIiLPCQXry66HxHdTsY6XVZpP1hcJ1eOEwR7LztmbomDrjxJB5RkAU00
	 dOmM4x/JC8KOTgxEXP1j1GTZgCl7L9EBrgP95UpjW+DEhVnuBMTbsgK+0UNEoILqFMfqP
	 8eyN21V42lJyzF51gB/wYZRWSazByu5hCHta25/Xknc+ZGYOxrKTadJLCScPkOIyj2VK/
	 15dajIN+OVfhUtTkBwWQ0q5X1l9Gp8hhFTsu+fhS7l1uAYVUQKGBdXIJZ/SFAOmSM0Wb1
	 lb4UKUtRCqnsQkOlazVG2xvasT3u7xCUqVbSR/vsEYA8ef7W8YD8KH9BVzBQLZgDmeA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 784E81F02812;
	Sun, 29 Nov 2026 12:32:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795955579;
	bh=DnCiD7XxvSZ73lFeeF55jJTAiG+pFoAeP8wKTw24q7A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ga6QIZUF3KDStYjx07uUkXevhb3UCvps/AOXRUb+GdZYl0FA6WPieBbAoSsNSGgSz
	 9G3Gqqasfx8uWG6KyyA3hNG83qtf+3TJPcBGhvUmnhdR1+lCFYaeqriinXyrCw16A0
	 dAPotoo+bJ4Mko0HWZ4zSie1fCx3rDedSnCF9QdFuHFBkb04byD3ZV+sxBGwmagUiE
	 C0/AbE2ePa0WE6oQ1L+WpjBG35q0kLmW3q76Ar34oE0Z6vqzEU1ogIHVyegJSZZqUQ
	 zrtpmcHMpT0VG0RofQo41PpUqXOssn31L16OdI1r+0vs3oqkQCXlS4BWfIvzkvAawy
	 I5tntQUFiR9ug==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7E8644E4BD;
	Sun, 29 Nov 2026 12:32:31 +0000 (UTC)
From: Cody Kang via B4 Relay <devnull+codykang.hk.gmail.com@kernel.org>
Date: Sun, 29 Nov 2026 20:32:27 +0800
Subject: [PATCH v4 15/16] riscv: dts: spacemit: k3-com260-ifx: enable the
 DisplayPort output
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261129-k3-display-v4-15-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
In-Reply-To: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
To: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Haylen Chu <heylenay@4d2.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Yao Zi <me@ziyao.cc>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 Guodong Xu <docular.xu@gmail.com>, Icenowy Zheng <uwu@icenowy.me>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Sarah Emery <sarah.emery@canonical.com>, 
 Ze Huang <ze.huang@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>
Cc: Cody Kang <codykang@vsit.ai>, James Morris <jmorris@namei.org>, 
 dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org, 
 devicetree@vger.kernel.org, spacemit@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org, 
 linux-clk@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795955545; l=2419;
 i=codykang.hk@gmail.com; s=codykang; h=from:subject:message-id;
 bh=BBkO4TEyuJcfxvWDNIav2SzaY3XHZcz4bl4Hxrkl8qU=;
 b=jUgyCmpd+xiitE8aVJB30JsPPrOcFJFD4JVray8foSBfK9tIZZmIgVIQXuBFl/FbQQoF/kKVI
 4THCRk0xr38CcL3zjrPE1NjDQ3o5V/CzqwMGiC71+azqfrEyLTjFGyY
X-Developer-Key: i=codykang.hk@gmail.com; a=ed25519;
 pk=Osn6/cs9Su/mHHw4P19cmVc3v2FMQfiWahjsN0vEkuk=
X-Endpoint-Received: by B4 Relay for codykang.hk@gmail.com/codykang with
 auth_id=895
X-Original-From: Cody Kang <codykang.hk@gmail.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Reply-To: codykang.hk@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Cody Kang <codykang@vsit.ai>

CoM260-IFX carries a single DisplayPort output. Enable the second DPU
and the DisplayPort controller it feeds.

Signed-off-by: Cody Kang <codykang@vsit.ai>

---
v4:
- sort the DisplayPort overrides into the file; name the pin group
  child after its group
v3:
- describe the HPD pad at the 1.8 V it runs at
- commit message: reworded
v2:
- describe the DP receptacle (dp-connector) and link it to dp1 port@1
  (Rob Herring, on patch 03)
---
 arch/riscv/boot/dts/spacemit/k3-com260-ifx.dts | 27 ++++++++++++++++++++++++++
 arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi   | 11 +++++++++++
 2 files changed, 38 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3-com260-ifx.dts b/arch/riscv/boot/dts/spacemit/k3-com260-ifx.dts
index fadcf28389be9..3ece0d6aa2f34 100644
--- a/arch/riscv/boot/dts/spacemit/k3-com260-ifx.dts
+++ b/arch/riscv/boot/dts/spacemit/k3-com260-ifx.dts
@@ -6,6 +6,7 @@
 #include <dt-bindings/phy/phy.h>
 
 #include "k3-com260.dtsi"
+#include "k3-display.dtsi"
 
 / {
 	model = "SpacemiT K3 CoM260 IFX";
@@ -20,6 +21,18 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
+	connector {
+		compatible = "dp-connector";
+		label = "DP1";
+		type = "full-size";
+
+		port {
+			dp1_connector_in: endpoint {
+				remote-endpoint = <&dp1_out>;
+			};
+		};
+	};
+
 	reg_hub_5v: regulator-usb3-hub-5v {
 		compatible = "regulator-fixed";
 		regulator-name = "USB30_HUB";
@@ -60,6 +73,20 @@ &combophy {
 	status = "okay";
 };
 
+&dp1 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&dp1_3_cfg>;
+	status = "okay";
+};
+
+&dp1_out {
+	remote-endpoint = <&dp1_connector_in>;
+};
+
+&dpu1_crtc0 {
+	status = "okay";
+};
+
 &i2c1 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&i2c1_1_cfg>;
diff --git a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
index 7a3b357dd9537..8b37beb63e4de 100644
--- a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
@@ -22,6 +22,17 @@ dp1-1-pins {
 		};
 	};
 
+	/omit-if-no-ref/
+	dp1_3_cfg: dp1-3-cfg {
+		dp1-3-pins {
+			pinmux = <K3_PADCONF(72, 4)>;	/* dp1 hpd */
+
+			bias-disable;
+			drive-strength = <25>;
+			power-source = <1800>;
+		};
+	};
+
 	gmac0_rgmii_0_cfg: gmac0-rgmii-0-cfg {
 		gmac0-rgmii-0-pins {
 			pinmux = <K3_PADCONF(0, 1)>,	/* gmac0_rxdv */

-- 
2.43.0



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
