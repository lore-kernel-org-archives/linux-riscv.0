Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B1DC606A32A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 14:43:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N8wQlln/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Pj95TZf2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZvHz2oa4pa0rTv7CfEx6mHk60Z1+O0sjwpGJirk6ilM=; b=N8wQlln/G3to0Zq2ghhoXpQrOk
	Cura+gpa9/TD0zX8aviPKSJpRaBuvCdosEVDfzKLw3Q5CSRzO3tcS2jDsG3xzHqHh/KPmbr57fLFH
	5as+10nLYA6kB040a6tC/TcSlWXfiPOomp87Ho6kkmpKORQdhI1n12I9cy4cukbDK1c4fg619HKDP
	97JAQZu+5Zx83Chgl/oZb1+sRkoS/nVK4m9y3+5D3PZc18wH/r3Tn0KVJSSEfSU9pPV9AE5raEVtd
	q2jgg5pky0QAvLBdnhgZvP4O2Upe+P+Wf85gv2z/pb2NmvUwmxZEEF8ODcESCrBLgj7P7SS2dSfr2
	asspEYHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYP4J-00000008PQ1-3ijo;
	Tue, 01 Dec 2026 14:42:55 +0000
Received: from mail-vs1-xe33.google.com ([2607:f8b0:4864:20::e33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYP4H-00000008PO8-1gZB
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 14:42:54 +0000
Received: by mail-vs1-xe33.google.com with SMTP id ada2fe7eead31-7d6554d96d3so6572331137.0
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 06:42:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796136172; x=1796740972; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q5Oiy95hyiGhYRBVTHhMqFeOvd8To9SM3yapoNwitsw=;
        b=Pj95TZf2Tkpzmr/7u90hXZ8atiUcVpY6i0MkMh3j5NMMkpCqXCKMeHiX7iOVONtFt7
         315DqjEMvm3o5jFcODI2/13XnBvBEr71fKPKq2FKD6HqSsF2Z8paLp2s+IFMTCESRXW3
         1RWF3O5hiNVw8381s7UgO3Gj44jAkEnL1EvYRCsJDkWBvDlEL7Xfy0LWW3SAmVorw+S7
         MnsI4OIRPan4JBS+A3l6BL4K8P4GoZ6tRJzTM7MXOHfEKyXv/j82IKJeN2ZspWMPqna1
         6zFLQUBqyUMWmEuqvKkT9Sp/0iSdGsOoAigkZmWjTczKrn7kjPs7QML+oQ/ZjQdrRoD/
         P9sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136172; x=1796740972;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q5Oiy95hyiGhYRBVTHhMqFeOvd8To9SM3yapoNwitsw=;
        b=yeECzM52LdQpAaeKKC11lea00huifHm/J4DPtzPYpaA0IldSNptv2wSF9nmtR3QInD
         uCLx1cDmVmiiNvXG8+e8O8BT8W/wF7RCjl5mMRzdFQCCE7t9Tft1e0WSyfpJ/9T23IV0
         aaM179P7PTdjzOJtQ7wG9izZkhNGf4/ltULx0UKOfAG8iozTAZn+pxSqjkTemkh+lInK
         wZ7ToFTggFqEoiSQn652jBWEPeoq/WicyWkmNnW01mG2XF/coaLlnYAB5fx0ci4qxA+9
         FdMMNxoOQy1KMRvi2XmKjfXdvj3z8sKeQ9D7TBMTcClic1yxhCwGNdTbexc9Rh1FPE6z
         6waQ==
X-Forwarded-Encrypted: i=1; AL+hErFcXYgdwEG6nBW9jUiRNzDkGFEl8DIsE/nnnhxdNswJTXJphEKFlMdNw7NwfBmFkKfCkGm443m0beTEPQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z9py7jMjRJkXJLACFwALHO8RtKYW+l/p5AC0OukS6ZWsf5g540I
	CTFtLl9Kc5PdDE7oZAlB96MhiBddZ2Tk5h+U/+8fvx20RG26ciAy0j+3KXP7CqGd6Ew=
X-Gm-Gg: AZFdTZc4gYqPGJA2oLsYRkVU5s0zMgiFWQ0S/0AFQbLzB7EWZhXC0px+1SKrlZgKZj6
	Vt6JkN3mHr1LTTFnfJVYiXsGuicHiEMGlcnYkkHAqaWiyp32b8buot4X8uOzILgXyT2W20PM1Ss
	OU/XziFjQqm8bXvRnWIjTd8BxizSx1s9pswp4fUjAzciVvHaHzxzZxlf7YhHpekcgUKKb/Qj/iX
	g/gNTaCcYoclfMIChX9htn2zX0iDuQeqbIRKIvc5BLkhk87fUSzX8F/TadIWlaEPE0ntti0gw+j
	W2JKUrmq/5jU0SHqK9kSBbEHejlqA4Y/SG7llUZPAGBWxQE6QQPy2uFpKN/5zqj7lxbSj2uQBa4
	o5ZoAFl7czlxD5oEjGeIoS1ovpyFL56d1SnMVa9irvh+ZlDzLf3BtvixFlzRmKJ45vkuszgHObg
	eUi7OODhNKCoZT7A90ofetSae7Z2leaEg5GBtHewTIqZllxnVr6DTHtVHpNG/o4dE9g0uK4p/u2
	bt1wJ8LS58LFFjIhkFNAZ+w14+IoZKoTmAAdbxPd+JcO2p8NfLfLagfFQrEg++w5YoIDBAf39nB
	NK6LhK9+xO/cDAhsWKYr0P9hgacTH6JTiswbdMf0ErXRnfOaaAH2cYY0pcd/a0hOQds5pmfgZdq
	HS4xjmhg9gQ==
X-Received: by 2002:a05:6102:54aa:b0:7d2:8999:7393 with SMTP id ada2fe7eead31-7d72b340e02mr25484974137.2.1796136172084;
        Tue, 01 Dec 2026 06:42:52 -0800 (PST)
Received: from [127.0.1.1] ([2804:14c:4c5:8bf0:2981:b589:f3d:704d])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d8dc6cfc97sm18513522137.5.2026.12.01.06.42.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:42:51 -0800 (PST)
From: Hiago De Franco <hfranco@baylibre.com>
Date: Tue, 01 Dec 2026 11:41:42 -0300
Subject: [PATCH v2 3/3] riscv: dts: sophgo: cv180x: add PWM controller
 nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-milkv-duo-pwm-v2-3-8878b93f0db9@baylibre.com>
References: <20261201-milkv-duo-pwm-v2-0-8878b93f0db9@baylibre.com>
In-Reply-To: <20261201-milkv-duo-pwm-v2-0-8878b93f0db9@baylibre.com>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: Chen Wang <unicorn_wang@outlook.com>, linux-pwm@vger.kernel.org, 
 devicetree@vger.kernel.org, sophgo@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org
X-Mailer: b4 0.14.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_064253_660651_C05E8F83 
X-CRM114-Status: UNSURE (   8.82  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The CV180x/CV181x/SG200x SoCs provide four PWM controller instances at
0x03060000, 0x03061000, 0x03062000 and 0x03063000.

Add the corresponding nodes to the shared cv180x.dtsi, so that they are
available to every SoC including it, and keep them disabled by default
since the boards still need to describe how the outputs are wired.

Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
Reviewed-by: Chen Wang <chen.wang@linux.dev>
---
 arch/riscv/boot/dts/sophgo/cv180x.dtsi | 40 ++++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/arch/riscv/boot/dts/sophgo/cv180x.dtsi b/arch/riscv/boot/dts/sophgo/cv180x.dtsi
index d2ec70fd515e4dde0bead6dea1a2e521613942e8..c478e7eb549f1f204b1fba7a85b80bd99fe55285 100644
--- a/arch/riscv/boot/dts/sophgo/cv180x.dtsi
+++ b/arch/riscv/boot/dts/sophgo/cv180x.dtsi
@@ -160,6 +160,46 @@ portd: gpio-controller@0 {
 			};
 		};
 
+		pwm0: pwm@3060000 {
+			compatible = "sophgo,cv1800b-pwm";
+			reg = <0x3060000 0x1000>;
+			#pwm-cells = <3>;
+			clocks = <&clk CLK_PWM>;
+			clock-names = "apb";
+			resets = <&rst RST_PWM0>;
+			status = "disabled";
+		};
+
+		pwm1: pwm@3061000 {
+			compatible = "sophgo,cv1800b-pwm";
+			reg = <0x3061000 0x1000>;
+			#pwm-cells = <3>;
+			clocks = <&clk CLK_PWM>;
+			clock-names = "apb";
+			resets = <&rst RST_PWM1>;
+			status = "disabled";
+		};
+
+		pwm2: pwm@3062000 {
+			compatible = "sophgo,cv1800b-pwm";
+			reg = <0x3062000 0x1000>;
+			#pwm-cells = <3>;
+			clocks = <&clk CLK_PWM>;
+			clock-names = "apb";
+			resets = <&rst RST_PWM2>;
+			status = "disabled";
+		};
+
+		pwm3: pwm@3063000 {
+			compatible = "sophgo,cv1800b-pwm";
+			reg = <0x3063000 0x1000>;
+			#pwm-cells = <3>;
+			clocks = <&clk CLK_PWM>;
+			clock-names = "apb";
+			resets = <&rst RST_PWM3>;
+			status = "disabled";
+		};
+
 		saradc: adc@30f0000 {
 			compatible = "sophgo,cv1800b-saradc";
 			reg = <0x030f0000 0x1000>;

-- 
2.47.3


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
