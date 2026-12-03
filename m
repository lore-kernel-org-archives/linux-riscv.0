Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F020606A32D
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 03:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AwP30spi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XqpXP2C6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rQ0VRQuBD+83JuddcosyYspOPJVL0Lmp/INcFzi3QUQ=; b=AwP30spi7IfOgK5p0EKxTc7oKW
	2LqIRsGgaUzB2xzcwJprUJSAdVfr6s4Cli/ujaVbwx8I5vnA87AMmTrcPMPs5U2obrac8PWO5V3rg
	EvAfGjWcQTKmF1HPgIUiUkNOgtIl7dZ3SAdBNDCsUei7JCATnPVYWpT3fxyzvAvkHXopHlLCAqmDV
	81Gopqk4qCobMqnEoJWzuwYoP4PpyPMaByIewYurbEQg00c6NwZBLQy4dBz79JiJu5A5lCa9CxU6l
	NIAYuaaQ+n5vVUB0hpFqXZfiHCVI6LMoRLxflvt5xEimlF3WwOwzOlaaJMUIeKClo/8GcjFcn/8CT
	8UcF5nPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxd5-0000000DObZ-0our;
	Thu, 03 Dec 2026 03:37:07 +0000
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxd1-0000000DOZj-2FDl
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 03:37:06 +0000
Received: by mail-pg1-x531.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso9266068a12.2
        for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 19:37:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796269023; x=1796873823; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rJZ9OzDJxgkaATAHfpXlFa5nkeDnNrU3dtkHaHoTvxo=;
        b=XqpXP2C6y0Rh+nhUOKbzX+f4JKrC02hwnLLqWgpZQGT5+b7PmVi6R9VnbVGxJYYXZo
         0cKnGq6rPhCh+hE9QiCgQvRiOu8AtvZeboX+WkZ6fYSQuSIGdBZxOcb1kltbJePA+wQ/
         951jaC5/wA4EXucMhsbs/NyB8tly/fXM9rGcHV2usMPjBvPKEt3wEfwi/HELr8sDhMpM
         gPlslX6vJqjEUF8ycHfvndltY2WMtNfnLyEC3oerpnuEcU8Tx8yZFaE4A0DhR58ekiYA
         pENwQ7Vmni9Ok4RZQNJE4dgiUC4nx8caJ4Mei3/IDv9WEPr0qEFVDcuWwsi/cQyScLQn
         nxLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269023; x=1796873823;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rJZ9OzDJxgkaATAHfpXlFa5nkeDnNrU3dtkHaHoTvxo=;
        b=zCm2Q1akZi9kX6VIFNk6fqBNTVzB2Vdmc2b6qeAHZoRuwG8uHbzxzeTVek479jAkXh
         t13DjkX0lU0I6CfoEf8jATfQTwfbiNj1XEVXUY80QY8i+u0bF2BvlyaFKK4FLji4HYX9
         /M2fB1UttWoTwmn8b7VeUxLTf3fnQsJAy76VXdBMFSXunHimvRDNBRIRSdBntCV2osT1
         jNFlpmAznhIMSi/YqSpUNZOxqWh5NEqftfOe4PbCzcCXvjHrbjwwy5Xe5Nz4r3xSnpMx
         MhiVNJtasbt6Jeh+pVHDe21dqwIRbN4sG01D5PywJG8FkgJ3/Kwl1YgPLcXfvODDsUrO
         X0CQ==
X-Forwarded-Encrypted: i=1; AL+hErFKdNIgbOxfU+pO1Q9vVgYi4fpDRUBKIjFJbuEAawsHC3rEWPt1uNnjVXEoqmV4gOfI+poO1IflxFT5Rg==@lists.infradead.org
X-Gm-Message-State: APuU4Z/TjufVMfszGnIGy26Fk6rR2gZsf8LU4uHR0j+7y4mdDscWiGF9
	TTsmLR2UTitb8BI78W/ZE7RLPGLefYS6l/SULKaIUwj3mP4+Gt6qLiFA
X-Gm-Gg: AZFdTZfUoZiTmPUCaWOyNwyZIe3duxFNjToIi21wsfsGoDPlbNRFrNgEVlGb9Qm6ngM
	R5hEETmbHagx0OFuJ7yw8QWrhwH6TTzpSkBZ3ukz94hUZIw9yNqiiK+DS6XmpSMtHphF7TgQFf/
	KKcsbITE9x9U+w8ozFPUo065erdSYnlrwDUdUTJu6Bq+ah5HuPiEM7eBDGJTKU1dy8IvVIp9OQI
	sVIebngckIGOJh56zTzMkJ2L2gLoGTGeI63Nj/yKKqwRZDEhXQIEBmBZbCO8KqGvQdNhyE7lKOo
	w5B5nwDTH7GTj/nYaTkhf/Ps42uO3fAodhiwiXqTnG7smQCOT9DI4uf4oacaD5mlL6axKf0quk3
	cnzYFMgLeO4cZp4S56dGxFl2Ipybzri1skuaePNIZ19aMN4HQAvMhnUH3cn4uDo5FZ2FO4CBVBi
	zZsrnZiQc6If4xbV//QaIslKQEWDT6bD7+QrPIkxdsq000dqG2caS3i6nlOavvUkLuyhr8VnYhW
	ORjDaEUuy2c8XDzQ5bjsqaUcTu6NtKzBq0DDDoSJCSnR2hS83rA4PjKUhYTspkLtENt20EYb6fC
	pMEb1MJjxm8Dn0VgOKdfzcFOIArEAcc7tCukbloiisl8
X-Received: by 2002:a17:90b:4fd1:b0:3b3:fc1f:a5ba with SMTP id 98e67ed59e1d1-3b41cafdc52mr41833269a91.44.1796269022624;
        Wed, 02 Dec 2026 19:37:02 -0800 (PST)
Received: from morise.tail.syca.top ([20.89.104.82])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc8829sm23229832a12.8.2026.12.02.19.36.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:37:02 -0800 (PST)
From: Zixian Zeng <sycamoremoon376@gmail.com>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Aurelien Jarno <aurelien@aurel32.net>,
	Vivian Wang <wangruikang@iscas.ac.cn>,
	Michael Opdenacker <michael.opdenacker@rootcommit.com>,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Chukun Pan <amadeus@jmu.edu.cn>,
	Anand Moon <linux.amoon@gmail.com>,
	Andre Heider <a.heider@gmail.com>,
	Rob Herring <robh@kernel.org>
Cc: Zixian Zeng <sycamoremoon376@gmail.com>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev
Subject: [PATCH v2 2/4] riscv: dts: spacemit: k1-bananapi-cm6: fix core board EEPROM page size
Date: Thu,  3 Dec 2026 11:36:20 +0800
Message-ID: <20261203-fix-bpf3-eeprom-v2-2-4e62be7bf32a@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203-fix-bpf3-eeprom-v2-0-4e62be7bf32a@gmail.com>
References: <20261203-fix-bpf3-eeprom-v2-0-4e62be7bf32a@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796268889; l=1022; i=sycamoremoon376@gmail.com; s=20260926; h=from:subject:message-id; bh=UlYD5LZ4OadP95lRRuCug9/Svrmb4iBPtMWDNlmTlwE=; b=3HyNgCxJ111zngswszOzazOANGFopNsAyGypUD5bqwtnyGX1dpDSNjg/lnYO6upxkUrcZXwBv XBFAL37GY3tDkYiMk5le6I8M0I/FTaQ1TPlfLzfzKdY4EymakUv78TJ
X-Developer-Key: i=sycamoremoon376@gmail.com; a=ed25519; pk=xO+BwE3DuX3uCUVEo06fonjJtjMp0vUdCPuPP450qO4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_193705_132083_AA71E6C8 
X-CRM114-Status: GOOD (  11.19  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The BPI-CM6 module carries a Giantec GT24C02B EEPROM on the core
board (eeprom@50), with an 8-byte write page. The shared dtsi declares
pagesize = <16>, which does not match the datasheet.

The IO carrier board's eeprom@54 is a different part with pagesize = <16>,
it is left unchanged.

Fixes: 46a8c01700ac ("riscv: dts: spacemit: k1: Add Banana Pi BPI-CM6 IO board")
Signed-off-by: Zixian Zeng <sycamoremoon376@gmail.com>
---
 arch/riscv/boot/dts/spacemit/k1-bananapi-cm6.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/boot/dts/spacemit/k1-bananapi-cm6.dtsi b/arch/riscv/boot/dts/spacemit/k1-bananapi-cm6.dtsi
index 81c40df2a366..ee8dd0e6fd5f 100644
--- a/arch/riscv/boot/dts/spacemit/k1-bananapi-cm6.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k1-bananapi-cm6.dtsi
@@ -72,7 +72,7 @@ eeprom@50 {
 		compatible = "atmel,24c02";
 		reg = <0x50>;
 		vcc-supply = <&buck3_1v8>;
-		pagesize = <16>;
+		pagesize = <8>;
 		read-only;
 		size = <256>;
 

-- 
2.56.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
