Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7175606A685
	for <linux-riscv@archiver.kernel.org>; Sat, 19 Dec 2026 15:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=je4O4Z/d;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SLQuu461
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5+v4vlYCh6cIhyLQtStbbbUwZhNY+aptibOmffNagpM=; b=je4O4Z/dpyFYN7pIeDkQ8nWFnm
	m1gxTdyXKfqVOR0HVRzjSSd/524WYeabvNQKhkGI7r0IyC3Fw2/C0O3K89t8J7rEg0sy+zYRhah6k
	h05CMkHp1D/VR9u8WYYy9pdX97Av8H7k/19YT8lNPGqeoVPFQrDwNL6KF2ZI8wb3elEpi5CiW4Jbd
	bufz3OYl7ReRQRCAvyTh/JHQRGmZicoQi4CL9OE3SLD3uv6Ef7oNUBIxxO2yh2qTEHDbeIKrOgCY9
	KDjnC6jwCKE1B264onOzAwGxeqi1PC1KoOvKBDTEROgPqcU8WgM1CdxMmmiA0AS29NDOLPoF1TqfG
	pDRC11WQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewnz-0000000556Y-2MWd;
	Sat, 19 Dec 2026 15:57:07 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewnv-0000000554V-1Lsp
	for linux-riscv@lists.infradead.org;
	Sat, 19 Dec 2026 15:57:05 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so20937805e9.3
        for <linux-riscv@lists.infradead.org>; Sat, 19 Dec 2026 07:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695822; x=1798300622; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8jOStva2w8Ce+abRreFqJp89Uqh5tvaAhpkU91aX6kg=;
        b=SLQuu4619VpKHJ3w6uJaXYCOQkb8dh4sSpNzTgl2hpcIYKLIAhvN1JUObMWVoXsAH3
         csWikwE1l9PLWphIgmLfOvjKS9K1+ifbC3YOfDVYC5xVETjp1/UssG3EIPmTfObjKiaw
         hiB/Mv25uQS1QasehoTjwiFUpXal4vrKfwDYfiG0sEd9M1uUn3W0T6O+DesIiAuKcy8/
         z2du9K5Gn00k075FxUhZqcvaUwRQWf6owF3eBohx8G9l89naaXh34OdLOk8Cb4YcuVJN
         7xyGwSL+nI+ffCcX2nvNpA+9ZMP2myBcZau/u91iOLBq2mv/yq48usgCSzTq+IG5TWk7
         cI+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695822; x=1798300622;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8jOStva2w8Ce+abRreFqJp89Uqh5tvaAhpkU91aX6kg=;
        b=ndNU2nQfDg3noBMx59R2QdVHC7tJRvTQdTnEeTiWuWzyEYgnMKqLyEiq+GavUobMf6
         UJQGSGrIPZpT1zl0/C//6H0eO++2MFud/iphQ6fzoI8EqyRguba3NxxdSmYmZciGgyQ5
         BxDEsJNm5CSc1vlpxDNaI2gkGNsRBwddZevBD3Gc2QVp2i3J35DJuymN/EhAiVrj8Yq8
         07yUoWuGWJJwtzvEllbhZM/qYKl0Etsdnumrib5l/qpjRojFwPDOvyaKO1Sue8+RaHb0
         3rUZ00ERAheGJDyYbxfQG+7PC5AtVAzJpu+zMbA/YDkVGndnoMJBBm4Er+pxjX6Rdzwp
         x/4w==
X-Forwarded-Encrypted: i=1; AL+hErGxalwpGpy1ZqYGZQSMb5Fx0pGWTnp/2C3NhqGBSyRIpVv18803B5YizDpjdlBAOQ3YDqQz4QXeCZJgyg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFsI9qi6BDWAZndWFc7/Wxbz4nztDlKHi39BybQwjIJg9xqlqd+
	lZnJN/s03M+MwN66ieAZ6bo6QHsGE0pEYWDrWRTXGurvGkyhgFMWjn4u
X-Gm-Gg: AZFdTZeYpNTE2ZH3dbxCZC/4o5wIjvHJI65jTkCbS0ifF3tBfpvjV3FRbRu7doQUPtD
	bXGqsDV2RHrMJ+fjzAB4z2iVAIi8jaqiouydJsf1FZ23wmnMnsun/RGpoU44SFWiVs2MXEgKorA
	cVbmlEi/kNrMj8IyD7nOXm+6XiW5O+2VMp9ZBa0ZnZxOifTrkBJFeGMyerX2L6rgOoPMf1kmKkV
	XRCwI99Cw8h1hD/mnzy24zpGBbmiE0eMbnIEzmEofjn8YbnlEWgvmKJXztBGhJN5MWkVZzYHmL0
	3//Nfli6SlHTFcNOeWkgcehx8tTXHU4XP54VwTQMeJ11Jt9YXRfpxGE1V47csyOHHZ4GfeFUmGc
	TVlncAq8KQK7dzbgt7rGX1beWl3pnhuGhBpB7w0mSDFAqIhaVuWxBt03JIMbzFlKypwPI4hQjcz
	EueJ91+ImBUGoLTDanovB35mWHDl7S5C4WAKba26I07vK6Y4zFcWILIsDQvWAQ8MsZiin+8bnDk
	loedbrTGmhTCCXTMjcjMHSd5b5aRi+YsIiitcWrRtFZVis8ruDCTmUTxihCgLU48xfLqdSucDuL
	PSbAgx6FB8KazPE2aCdvAAujsbBQAT21fYY+rFgwzO/HhFQd2thajx44bUVcV72EPSb+TYtJUs1
	+nVDAr6o/hNGr
X-Received: by 2002:a05:600c:a016:b0:4bc:32b9:c413 with SMTP id 5b1f17b1804b1-4bdb2734050mr33182215e9.1.1797695821485;
        Sat, 19 Dec 2026 07:57:01 -0800 (PST)
Received: from hp-z640.tail1303c4.ts.net ([109.77.137.170])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056841sm51763755e9.13.2026.12.19.07.57.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:57:00 -0800 (PST)
From: Owen O'Hehir <oo.hehir@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-rtc@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Emil Renner Berthing <kernel@esmil.dk>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Hal Feng <hal.feng@starfivetech.com>,
	"ziv.xu" <ziv.xu@starfivetech.com>,
	Conor Dooley <conor@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	E Shattow <e@freeshell.de>,
	Kevin Hilman <khilman@baylibre.com>
Subject: [PATCH v4 3/4] MAINTAINERS: Add entry for the StarFive JH7110 RTC driver
Date: Sat, 19 Dec 2026 15:56:53 +0000
Message-ID: <20261219155654.97927-4-oo.hehir@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219155654.97927-1-oo.hehir@gmail.com>
References: <20261219155654.97927-1-oo.hehir@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_075703_622066_6AD3FBCF 
X-CRM114-Status: UNSURE (   8.51  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add Hal Feng and myself as maintainers of the StarFive JH7110 RTC driver
and its binding.

Signed-off-by: Owen O'Hehir <oo.hehir@gmail.com>
---
 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 006c0f8075..ade1361b48 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -27359,6 +27359,14 @@ S:	Supported
 F:	Documentation/devicetree/bindings/sound/starfive,jh7110-pwmdac.yaml
 F:	sound/soc/starfive/jh7110_pwmdac.c
 
+STARFIVE JH7110 RTC DRIVER
+M:	Hal Feng <hal.feng@starfivetech.com>
+M:	Owen O'Hehir <oo.hehir@gmail.com>
+L:	linux-rtc@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml
+F:	drivers/rtc/rtc-jh7110.c
+
 STARFIVE JH7110 SYSCON
 M:	William Qiu <william.qiu@starfivetech.com>
 M:	Xingyu Wu <xingyu.wu@starfivetech.com>
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
