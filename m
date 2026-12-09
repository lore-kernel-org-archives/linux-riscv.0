Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17AE0606A327
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 19:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g5C06QLd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eebkOCBT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=anoXHBFfKHJuULgXOBMCe5vSkMjcdH+SV9mFa2FoO0k=; b=g5C06QLdkEJFBWGTHX1jMNcgMi
	msnWw5Z85bjD5P1xFqGNulqNbIkvKbQIIDBSYdqy+cYVwmo4ZsNLn4xpU63rHf0Pj7k34ojJa1rRD
	4RcdG3mGHUtw/BVBtgFReRbyxduHD0fOZ9Tv2GLsVCfhVOrgS4Z4VvSnFv1gjj5W1m0eW9BeQDBqF
	ZxFzd3r5qCwNQwi9rZUVbT4f+i7wKgTPQEdxjpnrXc6ldz5NJrBqYSvRP0TmthISQz7diicG/TLmW
	L/Jj6W73JZSA6lkL5nBsi8Q0SgxzRfh9X7mo+Pf4t9430eSQRAOCofmAOeCffnnkwQanKAe1g4SDE
	h/Zvxlrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNIw-0000000D6AZ-3Adb;
	Wed, 09 Dec 2026 19:26:18 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNIq-0000000D631-15LE
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 19:26:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796844372;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IHpuEYhmnKWZ0ueBm6q9XgRlHxXD3V2U7AviUqK31YE=;
	b=eebkOCBTwa7/N/S/GNenWH+py2pKUSxj+fH1gwO6Rn6ikACLVTP8VAYaKLWbTKKD2gQp/1
	6Ls8lhXFPRNwP5JAFJFQ70JOKjjSqa8dQevcz3BTkNRBYFPdVFdgza1z7Mc6ZEyoDGqihU
	emSDRBEM2QB55u684BcF/UGNY4dcrQU=
X-MC-Rep: binary re single
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-37-w4pzGnvBNY2Co3TW_tJ-qg-1; Wed, 9 Dec 2026 19:26:08 +0000
X-MC-Unique: w4pzGnvBNY2Co3TW_tJ-qg-1
X-Mimecast-MFC-AGG-ID: w4pzGnvBNY2Co3TW_tJ-qg_1796844368
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f2005ce21so265009485a.3
        for <linux-riscv@lists.infradead.org>; Wed, 09 Dec 2026 11:26:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844368; x=1797449168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IHpuEYhmnKWZ0ueBm6q9XgRlHxXD3V2U7AviUqK31YE=;
        b=rXwITaHiw0mBlmUuZvYVCtQcxUH6qT452aLVT0Z+5kzyqmgBbW7xltVkOXbsfVxDjL
         yUkYka7H4Cu2XOpzATac/FN5G/GWLJphtr76mhm7XVpAJuGs0qBryw/EkkKpcq9J+1HV
         3PqJvS05CMjGGysTARspdjbyunZpztsyERnQ2GFF5Yc6T0VQWxgaI3qShRzSvHtYriKJ
         CTuZYcAgnSZw5Esb4FHs05phimgQx/4jjVhhFTxn32/6PLl7oQj35H72rA0AeQsIDuxT
         uDf2jVGFTt8s4YQ13NQgLAlSAQqqz8n/Ia0+UFnbp4avB7B1IYWZFEFJJBzOH5HTT94Y
         rVeQ==
X-Forwarded-Encrypted: i=1; AL+hErF0ZAfyStorBEi1Dny72BQCm9USsB0G0Uz1fZd6OWdue5riewWt8KMdHIa7XPHAR6CFIUHm0I8x1QDqcQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z9UVAwNmId2qRdU3q5OpQ6Yo1xiQDVcS8LI9wv+yaxMMEGsji3+
	PATHwUC15iwFqXYUsLyzn4/lQzzX0EIJC3UT9XoBks7ZXsL0skuIETVRxpghzAvECckHnEQir8p
	ZtZI3RchYaHk3wjtaBHEDpVh6kNo+J7rutHJ81QGqBHwpKomCSs42sSj5rE5CWZo1RUieZw==
X-Gm-Gg: AZFdTZc+ojJKl9d4TVzaPVJwP8rVxwfgDDUAqmVvF9vGekjoxu1XOE756hg51Wx72vt
	+Xr9YtH4slyU7co6v3J/B0UNwuJL/YhyLcpRG1SKk39eAgaHcWxGqnX7ucdxJIlv4dgJ0PzM0Ao
	yK7QaENnatdX3rMEiTsiRg0BUQ75pqOVlIr6pSsDTKrQNI3D3PvOuCCVWeXH1N5MnLhdHQ8UYHV
	x5CosEj2t2jzGiGlpPpxnkvtjk24607mgoEAir+qxHI06CC0PtqQMzTeU9Wjc46LVViikWLKSrc
	m/Y1DfA4HJgrhuQZLMys4f0E1VmaXguLF5jRrICL9Q8KvVJaA3NhZxluRagkrKEB9Lh8P9lylbD
	4ZmhKj0SSXW69twaHj+g0Vt+/jjMPaB60GOEwe/kuV7C8fI+ZllHndV3PsbHHUEFLgWVmxBlBVD
	L9N82uBY54v/k8dVuo7Q==
X-Received: by 2002:a05:620a:440c:b0:949:73f3:840 with SMTP id af79cd13be357-94ac2f589fbmr675198285a.27.1796844367889;
        Wed, 09 Dec 2026 11:26:07 -0800 (PST)
X-Received: by 2002:a05:620a:440c:b0:949:73f3:840 with SMTP id af79cd13be357-94ac2f589fbmr675192285a.27.1796844367262;
        Wed, 09 Dec 2026 11:26:07 -0800 (PST)
Received: from jberring-thinkpadx1carbongen13.redhat.corp ([2600:1700:f361:20bf:7f3b:b380:d0a3:dad4])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4331d07sm251683185a.6.2026.12.09.11.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:26:06 -0800 (PST)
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
Subject: [PATCH v2 2/2] riscv: dts: spacemit: k3-com260-tq: Enable PCIe
Date: Wed,  9 Dec 2026 14:24:08 -0500
Message-ID: <20261209192408.2214327-3-jberring@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209192408.2214327-1-jberring@redhat.com>
References: <20261209192408.2214327-1-jberring@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: pHd-yYIVfRKRQURZRXBa3RzmUjgNwmhib_QdmS7aQ-4_1796844368
X-Mimecast-Originator: redhat.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_112612_418488_F2897978 
X-CRM114-Status: UNSURE (   9.26  )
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

Each module of the SpacemiT K3 Shelf cluster server has one M.2 M-Key
slot offering PCIe 3.0 x4. Enable it.

This system does not use the K3 combo phy for USB or any other PCIe
devices.

Signed-off-by: Jennifer Berringer <jberring@redhat.com>
---
 arch/riscv/boot/dts/spacemit/k3-com260-tq.dts | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3-com260-tq.dts b/arch/riscv/boot/dts/spacemit/k3-com260-tq.dts
index 758347f30b3c5..e2c4fedee9b7c 100644
--- a/arch/riscv/boot/dts/spacemit/k3-com260-tq.dts
+++ b/arch/riscv/boot/dts/spacemit/k3-com260-tq.dts
@@ -17,6 +17,33 @@ aliases {
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
+
+	reg_pci_3v3: regulator-pci0-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "PCI_VDD3V3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		gpio = <&gpio K3_GPIO(73) GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+	};
+};
+
+&combophy {
+	spacemit,apmu = <&syscon_apmu 0x10>;
+	status = "okay";
+};
+
+&pcie0_rc {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pcie0_1_cfg>;
+	num-lanes = <4>;
+	status = "okay";
+
+	pcie@0 {
+		vpcie3v3-supply = <&reg_pci_3v3>;
+		phys = <&combophy 0 PHY_TYPE_PCIE>,
+		       <&combophy 1 PHY_TYPE_PCIE>;
+	};
 };
 
 &phy1 {
-- 
2.56.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
