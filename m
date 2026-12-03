Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09662606A337
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 03:37:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ocBdzDSe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4WXuVdr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UurML1XfEOk3Pzz3NCZgT+NgYcvak0vUgY5K2w4pxpo=; b=ocBdzDSeeHRvfMpab9GUwXX9F1
	oAXgyappBr/XflT1cWMun7rEAW5K8IFVgEN1AHpNj3OE7f+N2HzpERp/eRP/YjLCCQxNpwzMJZKUP
	wmMxPeS9vQ8lhwlAAZ+5ys+eRYTxrSlx2pUkb95o2G0mQj7+tq/9Kz10y0wPwDUrOe+TtViZ4NJhv
	QnUbfvdCeIIKNqc2xISvPibMCyh3hfYcxyrxJxFgx4l18mI0oE0VvpvdbKLln/NxbNgqsUEpBCgHE
	Sdq+dpgsO5dVMhvR3B1MFalMaUF7dMkMi7OMXaFq0vokBycze+7RnfRP5vZqc1kwkkbHnLgkFp40U
	Q6iWwp9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxd8-0000000DOdU-1FsM;
	Thu, 03 Dec 2026 03:37:10 +0000
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxd6-0000000DObq-0OOE
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 03:37:09 +0000
Received: by mail-pf1-x42a.google.com with SMTP id d2e1a72fcca58-8b58d6f67a5so6984944b3a.2
        for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 19:37:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796269027; x=1796873827; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NIQjGhK4k+ec0Rl/4hhZ5d/7BThNbGJp3EZiKEiF4sM=;
        b=K4WXuVdrvu9QCWXqqSgPgCU7Vqtelqw4NgpC6VOML4aaAoMSi1zdgV4zV2eTePIGSK
         JNJhGY5DgZKskgzJg2exQyWKEV+hj65bddjiLsO8z36vDoR1gqJ5X12sxvUxNG2ghaqA
         eHvd8ABY63vJl72G62Z0t+Zdc2RpWMLl8wAj/MCpj+hmWcCGAze7f11rDhdTf4iJPGRn
         VZk2BZ1xBUqbB55di0ib/AmMgWkkfYFeiWnMLnxe3vwPMql2cN/QLiXV7KNmc+a3kIs0
         YXrC2Xd5T93ldeXDCXcBWC2+/moFkMom00fvH74s5bip7XdOtkxleJF8RelVi+qKiREt
         gXoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269027; x=1796873827;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NIQjGhK4k+ec0Rl/4hhZ5d/7BThNbGJp3EZiKEiF4sM=;
        b=E+SlFP7xZh3qAhH1SkXdd3an8kyZbWe2SOnNCLrtyWlvED2CySfPsFrOrb9t+zMOUB
         GJWemlHJeK49zPzhdG5GlFJ4SXfSf6yK2S9OHCtZhdbumq/8oLGYilzVkbTBjnsBtJxU
         HDs4zuL40knls8L0PtVLn2KwQnOlMYdTsZ0mTO29BGw8E7Tr+6Y+elhbAqyuliy9ajoa
         pVf3TB3i4yh+a0c0q1ezpNlXFD2DN2IoHRy2obOn5ssbrqqB0S92oKDrx40eo6O8SPeP
         cMsWkrGmOvwlTqPzs0zf8be6Bek0tHU3+nGDQnTBlTO/OWTAC9Azo44L/HXZsNcwX8ef
         cdhg==
X-Forwarded-Encrypted: i=1; AL+hErEWzo+YWmmC2qP4uVdcgm+57Modzm75WvyAdmM9qXg+OWEwBwFc+PWdEyCJkWBvhvmkkHN1YZFXgLmAfQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/oRdS0o2h752wXyOe5Ib1GABciHUfJhjDytLb6aHRvjFJ84MlJ
	BLFJR4VLMX2txawcgRMzbynTeuvTkIVkoxviCN12wleJOhFV8aKXoVQs
X-Gm-Gg: AZFdTZdOFLBbsnYBr2QGDovw9dnXiSXGgZakKk+Yfj58IsY/DR8mEDScrtavsUWOSHm
	QnqcHAsBogTCxHYZRlMy6lh2AGasPIa1liYsmsGwwnXoB2nnmOtmy1xTmzQHjovNWGJJG/fn/vC
	aHn71bjZaMKBkardhNVsF2RJW8JtqFgJtrB3NgKOpiLuRTIcGM+5ajmOmimC8/DSz+RzHr2WHUM
	FqEnJr6c/cT97Su45aHlx/fquhrQU7oW6NyAzRNBCQCHW+ocowgN7yf3ivr2nnhjv3tgu21gM9N
	x0B7N/Pa+YrQNABEzuy9A7jWSJu1tm7HGCIDS54KdqgnvcO6D7dHUX+SFRdRPvc17RNs3J5hSPl
	TwX4yAyGkbVYvA++qpVWSBPvLN1JoP+QBkn8gJqMkcQn+HV5tOy8CVOQeo0EEeNcWHj7VyKzQZJ
	2frjJzLtGBJMV2+s++L8tX5ZQ+XzqI48OZeiu3PnNrN3UO5uk/BvT/pjXIGJSoNsQVch/cDuVmt
	dUEyqelavXygSpQc66dGbw8YQWlQwXEEbkPJuGLVwonB2atrKBfPJTVCQXC2adYgNvt/QbvokPp
	VKg2Ap/vaMMJ9vcpHEcXGYy4+QkMShDJ2g3eHJMWgTgR
X-Received: by 2002:a05:6a21:8197:b0:402:9f7a:141 with SMTP id adf61e73a8af0-4029f7a01cfmr32546816637.11.1796269027068;
        Wed, 02 Dec 2026 19:37:07 -0800 (PST)
Received: from morise.tail.syca.top ([20.89.104.82])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc8829sm23229832a12.8.2026.12.02.19.37.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:37:06 -0800 (PST)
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
Subject: [PATCH v2 3/4] riscv: dts: spacemit: k1-orangepi-r2s: fix EEPROM page size
Date: Thu,  3 Dec 2026 11:36:21 +0800
Message-ID: <20261203-fix-bpf3-eeprom-v2-3-4e62be7bf32a@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203-fix-bpf3-eeprom-v2-0-4e62be7bf32a@gmail.com>
References: <20261203-fix-bpf3-eeprom-v2-0-4e62be7bf32a@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796268889; l=893; i=sycamoremoon376@gmail.com; s=20260926; h=from:subject:message-id; bh=rqIFrMNf363DAZF2Ki1ZrUw5spZPnoUzD4XafrsjTfc=; b=ywaR5V2qykd6vozPz4CPo8pnapcQapou3zpt430pn+19CSNBamfIYojRUzEqp7pSblBjEcPr5 lMTShO0VGM/Dyy4Bpmvaisih+TAnl487JEVHze8qlegXmd9suU5TEri
X-Developer-Key: i=sycamoremoon376@gmail.com; a=ed25519; pk=xO+BwE3DuX3uCUVEo06fonjJtjMp0vUdCPuPP450qO4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_193708_145184_04EF7067 
X-CRM114-Status: GOOD (  10.62  )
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

The OrangePi R2S carries a Giantec GT24C02B EEPROM with an 8-byte
write page. The device tree declares pagesize = <16>, which does not
match the datasheet.

Fixes: ac436e6879f5 ("riscv: dts: spacemit: enable onboard eeprom for OrangePi")
Signed-off-by: Zixian Zeng <sycamoremoon376@gmail.com>
---
 arch/riscv/boot/dts/spacemit/k1-orangepi-r2s.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/boot/dts/spacemit/k1-orangepi-r2s.dts b/arch/riscv/boot/dts/spacemit/k1-orangepi-r2s.dts
index eb77aae9d600..a89970b363ce 100644
--- a/arch/riscv/boot/dts/spacemit/k1-orangepi-r2s.dts
+++ b/arch/riscv/boot/dts/spacemit/k1-orangepi-r2s.dts
@@ -158,7 +158,7 @@ &i2c2 {
 	eeprom@50 {
 		compatible = "atmel,24c02";
 		reg = <0x50>;
-		pagesize = <16>;
+		pagesize = <8>;
 		size = <256>;
 		read-only;
 		vcc-supply = <&buck3_1v8>;

-- 
2.56.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
