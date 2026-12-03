Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A5F606A32C
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 03:37:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k6II2EnY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GPdJFWi4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=07i3wQBKJFprgawnsbQI/JJEq4lfAqHlu5cqSYkQYM0=; b=k6II2EnYcEkVHeLeQN8/Lmgmjn
	43KD8zMMsTE5MwwB3WYHLRv6tLYH/lBqOHDmL1JVEN2Bc6wy8MQCmGOH3dXnM/7YBcHC59adU4rAs
	8OnMdqr7wBCMzj2HESidCiBbqCD2oKhSl/hPlgTveMATETR5+po1Ab7fAGG/Oi3e6eGVmybW1tPB6
	KcZvjU3uSr4WxRZD7v9AdnGNksPnTkbltHX8RiOqeSiI2uLFeVRFUaPsmr42iqMP49bMEa/GSm1x0
	FAKwiPkfTyxyG0awQsbwK6ZYokM11BzeaDjqpUyzXx67fwYmGN1HfS68t56F8IDbQRYYKQsrtch+V
	1A2yv4Vg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxd1-0000000DOZi-07bZ;
	Thu, 03 Dec 2026 03:37:03 +0000
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxcv-0000000DOYe-1yd4
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 03:36:58 +0000
Received: by mail-pg1-x535.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso8267396a12.0
        for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 19:36:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796269016; x=1796873816; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kNOFwolOxzfiZgvZdUJ4tJcdtuOuyBC2s9wrZ3z5eTM=;
        b=GPdJFWi4dhaS7B7dw/mtykpIiYovVe8I+IVkyjo/UJM8vzkmQ0807euJTIhpIgLgN2
         0RmPqqo5SpAK+xX3CnFU0ZuBUBHCOwbEGJd3AdEqYF5UJBCtvDMpJSal+b+DQpkEizLu
         hCiJjpIcdJYU6ln6rQbQEwWhrtehtu51YVcdISmZ2Z50mx46WLWMk3z5o/+nfo5/IOJU
         0M4QZuD2WK77kF7j88JLje76FoQn9YBVep6NusYOYneKI8yoaawRdnIv4Zltqc36VjQJ
         /u6fW0U8VyfVx5nOmVK0iyTsFaKjrLO/2RWOzjwMn4GDN5P+G/UeDdiAH1GYZuinSL2/
         rRRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269016; x=1796873816;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kNOFwolOxzfiZgvZdUJ4tJcdtuOuyBC2s9wrZ3z5eTM=;
        b=E+RQVHK3NO4J3CpV3tHiGJ7kaOz8ndMhqwk8lozFpuACGHyyhKXNo48rAH5iTxb8tA
         efnRwqO+npKwyRzJQsL4CaoWHkyee/hokvG1GFP+ydnPEMoRnMpv9SYaaI+tXQ5Eh5W3
         kAyeQUZ0HA0JJGi+UbnSLeqaZ4xqHjK/JK0Z3gRsIK7Ul3GfBB/ginW3MLOBVgHtbF4j
         089thynkP0sXepSHpGSbuQ+bUW0eW1mleNR/E0R/ee/vCoMFzmmDD4GGWV+XW1a75Ylm
         Nwwvny2ZyL+xK5XOEpGFPaCCh/3rVpTbxZCwO84TGglCoHZsk4g1zxR27c4e/Gi+Pkzs
         +toA==
X-Forwarded-Encrypted: i=1; AL+hErEH4eRqArAio6SN6m6jntvG7d8xRxr5I8iwTC4WpWmMckd+1fcPudsrVJL+pSPU5YWEj4lGeS1zxPrM1Q==@lists.infradead.org
X-Gm-Message-State: APuU4Z+H/b5FqRwIf9lPBOI1UIpfjNIwhaFFlpfr+Z1o+l6IhWjkAmsS
	cjM7wiSzdRTDCI8Cj0At6qgg/oiNJAQcWfyUXZssmPmeQPMwFQMaycfD
X-Gm-Gg: AZFdTZdNtE8jqQUe+r5MYlxJl3EIwtydYuZ0bRinbJFpKWjIjrMV31yDZqC9drOr5lk
	kumdvk9ytiDPe9r8a1DfxEBLDhfDdUr0rjIDdg9/p1euYFQYUT5y8M494d4ZFe6oy8gCl4RLYzy
	IlyH1coMAqATMFE7N38O+97P9M3LBER7wbAdx7QW5CqdxAs/ByFGpAFlM+USiveZvjkvITP60+Z
	R/bdOCRaP7qOgDOLAoV+DjMZdkSyCdTgCvK3AegBtVX0HKzDkMha2C9vCD32zxIjWzy/OrcVSc2
	+5qGyfMRco03rqDw+CPR8uZnZ4JU+mJWz1ZaBDgw6ckNzz9wLhnGJOr03hgGGnC973fXG3l+6uI
	rpcgJQKb73iuG5rBHc2DWDYPlyax687oqS0TZdYpruVnZG5Dy8FJJesLrtzvfBbgigeenxM7+7y
	HWGt2yZ6G1jh98WRQd0LsFTKiQwDPOiRMvpUqN1mqy2IBXF5DF7xe+kxtPwVb20S8PueilvIqtu
	8BcvBraA0gBs8Rt31GCEQ1JpJ668wvIgn744K2f4ZzXxY66uWxzs7oIchcIGsYjcWFPjS47htzj
	CH2jX77TgDgh39JUZhYcHo3c4qSkZsEFGXcmv6GjrN7Ui1DFaH2jI1lid0/IenOQwA==
X-Received: by 2002:a17:90b:2e4b:b0:3b3:886d:621 with SMTP id 98e67ed59e1d1-3b41c9e52bamr42719190a91.34.1796269016536;
        Wed, 02 Dec 2026 19:36:56 -0800 (PST)
Received: from morise.tail.syca.top ([20.89.104.82])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc8829sm23229832a12.8.2026.12.02.19.36.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:36:56 -0800 (PST)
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
Subject: [PATCH v2 1/4] riscv: dts: spacemit: k1-bananapi-f3: fix EEPROM page size
Date: Thu,  3 Dec 2026 11:36:19 +0800
Message-ID: <20261203-fix-bpf3-eeprom-v2-1-4e62be7bf32a@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203-fix-bpf3-eeprom-v2-0-4e62be7bf32a@gmail.com>
References: <20261203-fix-bpf3-eeprom-v2-0-4e62be7bf32a@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796268889; l=954; i=sycamoremoon376@gmail.com; s=20260926; h=from:subject:message-id; bh=G3jnu1kKbMX7PWZfKZrKHcVA2ktYce9jjEmqxKm/8X8=; b=64hd7sH+P+g4FKcaV81HRCwAy6q5bJEP6q/LEO5YlPBTrII5T58QpYAU5ihYvUK+9LzM+m4V1 mY85vIZRtajC/aLwGUI9RP2F83qkogRcia2pMkoX0X3qKOG7S4gECP6
X-Developer-Key: i=sycamoremoon376@gmail.com; a=ed25519; pk=xO+BwE3DuX3uCUVEo06fonjJtjMp0vUdCPuPP450qO4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_193657_516380_E89944E2 
X-CRM114-Status: GOOD (  10.75  )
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

The Banana Pi BPI-F3 carries a Giantec GT24C02B EEPROM: 256 bytes
with an 8-byte write page. The device tree declares pagesize = <16>,
which does not match the datasheet.

Fixes: bfce75e2345f ("riscv: dts: spacemit: add 24c02 eeprom on BPI-F3")
Tested-by: Anand Moon <linux.amoon@gmail.com>
Signed-off-by: Zixian Zeng <sycamoremoon376@gmail.com>
---
 arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts b/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts
index 58035d886bf6..1db896536256 100644
--- a/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts
+++ b/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts
@@ -195,7 +195,7 @@ eeprom@50 {
 		compatible = "atmel,24c02";
 		reg = <0x50>;
 		vcc-supply = <&buck3_1v8>; /* EEPROM_VCC1V8 */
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
