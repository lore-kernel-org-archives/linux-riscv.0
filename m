Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D065606A31A
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 19:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QJYKPU18;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KiN6mAPM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GSWcV1lk9DpYOkqwjqQQR6oLV7ULI07vF97j1h5+lGo=; b=QJYKPU18g7/VbFGV52el/kulvH
	XZhXLm5xTFRHAkLMCOdt4cNP+mtV7krUV8tTo5uINLISg89ITFAhCqbbBiVpxvZH2jfFjFgmsYQ2l
	vRVZf0s9e2E4U/x85SL97xXNDgMJpCwiLHbLt9lGdtVluq7LUykzH8t0OJE5wcsvvOCZwfWmRfRMp
	xRjFAjZ4dpWHp+NBYzwZVqtNIZQuALd7YmVGvVqHYQguXGko2P1PhPD4WTTMc3EcgEBRA8rP/laqa
	vGdZYwup2t3OlxbJtcdxjiIp/tt/6987paBmuuwxRl5+pVShBwhf5Z0pAuwvFgZWJkAGAO5PrxOvI
	3mYdEs2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNIt-0000000D67R-2Tqh;
	Wed, 09 Dec 2026 19:26:15 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNIp-0000000D62a-3Tnx
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 19:26:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796844371;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rwgHxNs2yP60G0EKECWYS1069SpfPPOwXB9PytKF3Cs=;
	b=KiN6mAPMZTleeriT6CnncH/IfP3h3U1+rFuKOrWyEviZ6ycl87VHXjUK3OkThNWUCqRpsg
	L/cbi0z8Nx3qcOj6oeqnlYhTWgVys3rIB/2ZziU48n+xvOZd3ql0thDXXTROXz8xpLwAb/
	fAprSVMJNiySnSqKh9TArFjl6DRAQM0=
X-MC-Rep: binary re single
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-582-cZ9gyW8rMWCr4eUUhz5ASg-1; Wed, 9 Dec 2026 19:26:07 +0000
X-MC-Unique: cZ9gyW8rMWCr4eUUhz5ASg-1
X-Mimecast-MFC-AGG-ID: cZ9gyW8rMWCr4eUUhz5ASg_1796844367
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495a1f5e47so241926985a.1
        for <linux-riscv@lists.infradead.org>; Wed, 09 Dec 2026 11:26:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844367; x=1797449167;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rwgHxNs2yP60G0EKECWYS1069SpfPPOwXB9PytKF3Cs=;
        b=sze9Zqj3rFej70A85bwDqBhNTlIV8PpNAiZmfuPpidb0Cg5wa9rGiTAWgAGsizAvTu
         QANIdK6NUw2AbFKtFPMjRPI/eUgt/1M1YoY5qB2HLJeSVY8EoMpYWDFyjwHWw1FgCL6N
         3k6KsCqN/MGwhlvg1pjzf4muB1TOLUU4WAS+Jeihov3FN+dpZB00FumymRl9bMTat0lg
         fviAg/JTijkDZTxj88fhCqQ0XE3Zr2gXOP460xb3k5w+ZMil5UBD4sHRvKoe8XtKk+o6
         T9XkSwIQWsglZP8dvbf0BYOl4gAT968H+zefhQRTNjXNXsAKORe4zP9JhKNN3lKHpQGQ
         IzPg==
X-Forwarded-Encrypted: i=1; AL+hErEAeosh7zI2Gi7Osx+mqfJo6x34j9wp4sBZmo3YMPV9TUIbISpy3vaV0ZZo+u7GaNOWg4/Ae4Yowvu+8A==@lists.infradead.org
X-Gm-Message-State: APuU4Z/1QrPs5DulH4jnmAvv2PSwe0W17q/S/G3ZdSuWDRjCLGFc1sl7
	oJ/LjxAof7LvSG43P5DMbd79Ep0gajUAi7r3tK2blDqb2/dJfuovYhhJ1fZN90+o1X94ieAv+3O
	/MTad2ofnb9noSBo0kFkjg3NQXk1WH0IJvJd/tRWGH7aCqxWS0pPuEVRcwHPiyF83QxTFtw==
X-Gm-Gg: AZFdTZfCT6KUHrAEpn7jMg0Si3FJFwd/d+8iU+KmywFchJk5QKr2W/QAlFqWOOvnNjs
	5m1Gd6cezy0SAJlHCyPAu2VHx+a8QgkUG2Fcn7XpD78Y1ejAgG4x9CeGcSjhjLA4CndwQm4UjHD
	j9/d3QMqWfHy3R3rIwLw7XvuemkvjUGSWZ1rKubE29eyoihE9ga5t33W5u/9BCSUbCT3ZOr7ZIj
	m66vA8Un2FUUaVDYXIiEfbqy+RzFr1CMy81UBg5fhsZmQNTHfbU5aNviX8TUBfLrR++DoQF8bIy
	TKYFvC6BJU3pzYp88O3T4FrYfDLNIddloWt5U3y8ymEFjysQPKW/pyBZkM+Ibk06P7qFtp3StQo
	q2txJZg0aCKujYGcjl8gpeHzhXWUdpabnH9sEq/yr41dhMRCOKVQzJUUPO+qjWq7qvBK9SPswiL
	SY156jR0iSifJ6WajDkQ==
X-Received: by 2002:a05:620a:29d4:b0:949:6fd4:354f with SMTP id af79cd13be357-94ac2f2fd88mr709481985a.18.1796844366578;
        Wed, 09 Dec 2026 11:26:06 -0800 (PST)
X-Received: by 2002:a05:620a:29d4:b0:949:6fd4:354f with SMTP id af79cd13be357-94ac2f2fd88mr709475785a.18.1796844365949;
        Wed, 09 Dec 2026 11:26:05 -0800 (PST)
Received: from jberring-thinkpadx1carbongen13.redhat.corp ([2600:1700:f361:20bf:7f3b:b380:d0a3:dad4])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4331d07sm251683185a.6.2026.12.09.11.26.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:26:05 -0800 (PST)
From: Jennifer Berringer <jberring@redhat.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jennifer Berringer <jberring@redhat.com>
Subject: [PATCH v2 1/2] riscv: dts: spacemit: k3-com260-ifx: Enable PCIe
Date: Wed,  9 Dec 2026 14:24:07 -0500
Message-ID: <20261209192408.2214327-2-jberring@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209192408.2214327-1-jberring@redhat.com>
References: <20261209192408.2214327-1-jberring@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: OAJ8jjVBjRHz3LwAgGqToXaIbpKughdpGCmq_FHsCaM_1796844367
X-Mimecast-Originator: redhat.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_112611_975572_E848F696 
X-CRM114-Status: UNSURE (   9.69  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

K3 CoM260 Dev Kit uses PCIe for three M.2 slots:

- M.2 M-key 2280: PCIe 3.0 x4 (pcie0_rc)
- M.2 M-key 2230: PCIe 3.0 x1+1 (pcie3_rc)
- M.2 E-key 2230: PCIe 3.0 x1 (pcie4_rc)

The M.2 M-key 2230 slot is connected to two PCIe lanes, with lane 0
on combo phy 4 and lane 1 on combo phy 3. The K3 combo phy cannot be
configured to use these as one PCIe 3.0 x2 device; treat this slot as x1
only instead.

Signed-off-by: Jennifer Berringer <jberring@redhat.com>
---
 .../riscv/boot/dts/spacemit/k3-com260-ifx.dts | 45 +++++++++++++++++++
 arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi  | 33 ++++++++++++++
 2 files changed, 78 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3-com260-ifx.dts b/arch/riscv/boot/dts/spacemit/k3-com260-ifx.dts
index c5c5e6d449186..4cb7dfdcf7acd 100644
--- a/arch/riscv/boot/dts/spacemit/k3-com260-ifx.dts
+++ b/arch/riscv/boot/dts/spacemit/k3-com260-ifx.dts
@@ -21,6 +21,14 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
+	reg_sys_3v3: regulator-sys-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "SYS_VDD3V3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+	};
+
 	reg_hub_5v: regulator-usb3-hub-5v {
 		compatible = "regulator-fixed";
 		regulator-name = "USB30_HUB";
@@ -76,6 +84,43 @@ eeprom@50 {
 	};
 };
 
+&pcie0_rc {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pcie0_1_cfg>;
+	num-lanes = <4>;
+	status = "okay";
+
+	pcie@0 {
+		vpcie3v3-supply = <&reg_sys_3v3>;
+		phys = <&combophy 0 PHY_TYPE_PCIE>,
+		       <&combophy 1 PHY_TYPE_PCIE>;
+	};
+};
+
+&pcie3_rc {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pcie3_0_cfg>;
+	num-lanes = <1>;
+	status = "okay";
+
+	pcie@0 {
+		vpcie3v3-supply = <&reg_sys_3v3>;
+		phys = <&combophy 4 PHY_TYPE_PCIE>;
+	};
+};
+
+&pcie4_rc {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pcie4_1_cfg>;
+	num-lanes = <1>;
+	status = "okay";
+
+	pcie@0 {
+		vpcie3v3-supply = <&reg_sys_3v3>;
+		phys = <&combophy 5 PHY_TYPE_PCIE>;
+	};
+};
+
 &usb2_host {
 	status = "okay";
 };
diff --git a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
index cb4f4f4e33aff..5289b402487a5 100644
--- a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
@@ -788,4 +788,37 @@ mmc1-uhs-clk-pins {
 			power-source = <1800>;
 		};
 	};
+
+	pcie0_1_cfg: pcie0-1-cfg {
+		pcie0-0-pins {
+			pinmux = <K3_PADCONF(79, 5)>,   /* pcie0 perst */
+				 <K3_PADCONF(81, 5)>;	/* pcie0 clkreq */
+
+			bias-pull-up = <1>;
+			drive-strength = <38>;
+			power-source = <3300>;
+		};
+	};
+
+	pcie3_0_cfg: pcie3-0-cfg {
+		pcie3-0-pins {
+			pinmux = <K3_PADCONF(3, 4)>,	/* pcie3 perst */
+				 <K3_PADCONF(5, 4)>;	/* pcie3 clkreq */
+
+			bias-pull-up = <1>;
+			drive-strength = <38>;
+			power-source = <3300>;
+		};
+	};
+
+	pcie4_1_cfg: pcie4-1-cfg {
+		pcie4-0-pins {
+			pinmux = <K3_PADCONF(76, 5)>,	/* pcie4 perst */
+				 <K3_PADCONF(78, 5)>;	/* pcie4 clkreq */
+
+			bias-pull-up = <1>;
+			drive-strength = <38>;
+			power-source = <3300>;
+		};
+	};
 };
-- 
2.56.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
