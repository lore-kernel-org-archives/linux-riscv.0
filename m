Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB7B606A697
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 03:37:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LmMlzeYG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IMjzQHQZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iHwIj6kVtM3/hYeWcJqXBu3I2loNyBbxWxYdMThLwmU=; b=LmMlzeYGZobpx8Z40Jhg143YPP
	StRZDPdxnKRdSSqB/XYfdmxNVXSPMxbFSpsI2PxVXRsCYtVmtAdQy2VxpVDygqvBbV9LcGQv9sg4d
	ypJiomKlSqcfxdPjx5eG5oArRz0JC/9Hyv7GrASCxry2HpiIeMUG71BDbsx3cMsHH7Q4BNwsOmQdI
	gN1scL62c5GHI3xdmM/EeAYc2GgUx81UuHDkJuG6dG/pqOEJxeq5gSWcn89n3xo79253IN3UKca+M
	5PzUdixlNO6sv70MuvXuMcLr9H9mPt4c5iGy2pjmmYfJUrnNFKfACpgaftghB8HVMEtbY2yNifYHf
	2QNpI6MA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxdI-0000000DOj1-1q4e;
	Thu, 03 Dec 2026 03:37:20 +0000
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxdA-0000000DOes-1x2v
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 03:37:14 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8a05b210703so6566405b3a.0
        for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 19:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796269031; x=1796873831; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+SIcSqKr+wvlPB8omZ9E3xiCbKuZhaNV1LzzqcdqZTo=;
        b=IMjzQHQZdN1HDAcQ/ahfMj3uMZAv9ZHrfq+yumxfdQ9qnGaAt5YXmpeFaiO6gPi55l
         godcj36gO4CpjFRlP0U8a8zPc2PJILMcZor35dLN85xuEwckEhCrS8LdO6D+cHaSLPbN
         aUWIlIHmBat/x2qRn9uJ86h2GOvbHPSd+XHLv4NrXmiFbjxf52itJ2MTgLSSTD6xSQVU
         Tx8ar6RwO9HOo+NevSsRJdqm4WUFdW06Vr3O/NLGaYWI8x5Cjg0E0B+Dz2m0KBP2IkKl
         hxcRctWomrXgRyba72Mwp1ploYpHmLx5JNLUotqJdXLKCA9aWzj8OwT6yR2AwB0GeePI
         G2Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269031; x=1796873831;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+SIcSqKr+wvlPB8omZ9E3xiCbKuZhaNV1LzzqcdqZTo=;
        b=wRCFmDKcpqxzxtE1poOdQtU/koN4RokXD5sqkJMrsVkYrcM3S1ssD7uULlhYS42MKp
         45DtqJSQKKAdbdAYh0QjzBBlDiH7GOEsgS2SUKmPoNOGIAfas+9xbAmkiOg4lm4SqfzR
         Tb9FoUnXwyN7izRA58gblXfgqSOr19c5hBbedv0nI89K4SoeDHlcVJgifew8ZQlH/O/i
         qlNRjjkj2+BSC03kDMUdmOVuBqaOpmY0GSSG0jkjXOE5+GR9QWt4p6viGEJFe7aPp3vD
         /lzypuDtaxMglqWlLp1Q5lREP0qhX9Njg+WeHMLPepzOWarCH6piD+y4HZU/jbyZIavm
         3SZQ==
X-Forwarded-Encrypted: i=1; AL+hErEuxMcqpJzMK1oXJwiwOY2noOoenfSAUTZMOa6qZAQIrpPEbJ5k5b+M4Y/M0dmRBW7eV98HilyCGr73dg==@lists.infradead.org
X-Gm-Message-State: APuU4Z/uIMhNcuuTVr0QenRJ6IPJevLEW/o1/okeJwgTHOjk/wLGtNRa
	YJGyUd4f8kGvm8qgtDrmIrNSo8E35+tPK3n9AcY3VZ/hmQW25PkYiphEqPquxz9m
X-Gm-Gg: AZFdTZcDjRyzxf58GKAzaYgRyaxYdQEsoNOyP07dtT7EvoneIHAazKq+poj57W28HK8
	1dvPFfPYmWIa9M7up3ZWmHrUUdT11mTFS5QvdJm5GUj6TY/129Dx4GB0sxeLZIxdAiodwvrEE0W
	aN7GaZq3XK7JJ7OHedzJBab7w2zoYpNwZSll4cJ+dGxFCnYJxwbx2tls2ml/Zc0dCCKYyBYgZ60
	0ndlX/vOS3rrWWMjQk92wQMRbWXViN2J2bPbXq8/fdIzEzAZr3aPRNggnZzWkMrXFCSNEF8rRUF
	M5yyYGYQ+Os6Koyb+pjZ5ujEkpokJ0Hsvvn9Ih2tx5Z9sBSU5aar1BLZRfByoYgCKNYV1WHGlsL
	mCEumsVuMGge4vsNXC1jsNdOfsJw2YvtjIHGaZdv2f9f9lJru5PdpjwjLYlkUBXmiCn9UCAyWCy
	ftmM01uQs/8yScJ81dBeLo/ZNsrzvR92a4UQirHifHJSfqAvC9TNEgIlmu2EEcUrg6lkTfaXu0+
	gagnmYR4D2ma/xL5GN/EbdBEToDe2j8YLzkTSCR7BqoqbzVGDGufIZzf8j4SsvObnQdIJYh51+E
	MuqegCyRP78zzpBB2TKeC+lh0CI97rnujk06on03HRSa
X-Received: by 2002:a05:6a21:798c:b0:3eb:4f29:e4b0 with SMTP id adf61e73a8af0-4014c2573demr38704017637.62.1796269031508;
        Wed, 02 Dec 2026 19:37:11 -0800 (PST)
Received: from morise.tail.syca.top ([20.89.104.82])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc8829sm23229832a12.8.2026.12.02.19.37.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:37:11 -0800 (PST)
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
Subject: [PATCH v2 4/4] riscv: dts: spacemit: k1-orangepi-rv2: fix EEPROM page size
Date: Thu,  3 Dec 2026 11:36:22 +0800
Message-ID: <20261203-fix-bpf3-eeprom-v2-4-4e62be7bf32a@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203-fix-bpf3-eeprom-v2-0-4e62be7bf32a@gmail.com>
References: <20261203-fix-bpf3-eeprom-v2-0-4e62be7bf32a@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796268889; l=893; i=sycamoremoon376@gmail.com; s=20260926; h=from:subject:message-id; bh=tjtjsucEF24NF9fTrOvQJwhIQJHoevWawpgrntMd4zU=; b=trqZDCXcWrRiPxWujBK90yLKAAQ6baJ6HAz7FtW1flEuQhe7dyyHRmt8giA+YJ3ZI2X9X94Gr Nj5GiYjnQ5EDuQVqo38LSvF70OSJH/IFgp82QkOA5LZiaBTS/SjB6Ro
X-Developer-Key: i=sycamoremoon376@gmail.com; a=ed25519; pk=xO+BwE3DuX3uCUVEo06fonjJtjMp0vUdCPuPP450qO4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_193712_516971_B88004CA 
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

The OrangePi RV2 carries a Giantec GT24C02B EEPROM with an 8-byte
write page. The device tree declares pagesize = <16>, which does not
match the datasheet.

Fixes: ac436e6879f5 ("riscv: dts: spacemit: enable onboard eeprom for OrangePi")
Signed-off-by: Zixian Zeng <sycamoremoon376@gmail.com>
---
 arch/riscv/boot/dts/spacemit/k1-orangepi-rv2.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/boot/dts/spacemit/k1-orangepi-rv2.dts b/arch/riscv/boot/dts/spacemit/k1-orangepi-rv2.dts
index 790234f3550a..8fd95c8f9db2 100644
--- a/arch/riscv/boot/dts/spacemit/k1-orangepi-rv2.dts
+++ b/arch/riscv/boot/dts/spacemit/k1-orangepi-rv2.dts
@@ -185,7 +185,7 @@ &i2c2 {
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
