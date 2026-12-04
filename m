Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A43D4606A32D
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 06:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HpDxuGfO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Tie2z83G;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=wJWb3iNC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:Message-Id:
	MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=m0ZV76lqMm/Gt/jCikX7HCEmDh5tayusFNHVXGVBkJM=; b=HpDxuGfOHmDyHo/3aculZePFPL
	n7RYqaUVQvZK9vLcZRMBSshUUdQ0TTwdI3uGiMCioZIplhioRxRTJaL4MF95TbI+AeM0MbYN61PLS
	OLPTbxdnj8hrMgcPEvmTEXqYJgCrX5HK8m3BgXZIrpR42b9xRe2Www1QMxX0VeO5iiFPQyaUyMki9
	LH++30QEvhM5FmYLCNY4rOWNZGouw0ZK7mielAqrirRtGWnZ6iHZWYSjk/4tYh05jMpRp1S3I99nD
	MF0MXvxtncoU8CmuytSZXkeYiod83na2y2zVvhScQFxVn0Sc5qYkLb5prEGs7v60zdZfEEIylJ9KL
	KvKQK3ZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMNY-0000000Gk4L-05wi;
	Fri, 04 Dec 2026 06:02:44 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMNX-0000000Gk3h-21my
	for linux-riscv@bombadil.infradead.org;
	Fri, 04 Dec 2026 06:02:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=WX/rGPcAgudMwxFn96We2ERFqu6dTG3OI0+0qZDt+Tg=; b=Tie2z83GFowMODz9jlVL95L4Um
	QQQzH5htk8W63E/QKiog3xwMEeIo+8aGaH5wEXYW6WOCC6TZnZXsqiIP5GPq/VtwGrqbXXf+kYRI+
	SuNAHhCQrQR4IIghzW2BQmDk3FYRQq9IBZKBLVzCOITM/glntUJC9AbqQZEbNSPdKR7zcOgQERnRo
	WLkikTY2+cdIughAqSi/Ja0OCL4CWMtaSRZCO18tqXeGTlTEPv1kWsQ2X2CvH2/Yy0M8qufxzlQVT
	tA0aILN9bSeoPgzfEhjWL4g/HI7iI678/cwfWEkiQBMkGh5G3oiiHY8itKrLx4KfBwEiWTS98VmsM
	qaRUNdCA==;
Received: from smtpbgeu2.qq.com ([18.194.254.142])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMNQ-0000000E1df-3p8v
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 06:02:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796364123;
	bh=WX/rGPcAgudMwxFn96We2ERFqu6dTG3OI0+0qZDt+Tg=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=wJWb3iNCViPVI3sHLR/7da1bQ7AaGMZDdxcoIOaK/UYIZjj2US1Z+adh/56jlgmoa
	 6lYXRNtz44uAuhczQISHIXkPUSunS9yVy+Rie33rnfx05Zdd4uK9u0xbIsrMpoJ8tD
	 S+FkhnzROJRXWJxrGliCMlqydNN3WtN3LIJwMxsQ=
X-QQ-mid: esmtpgz13t1796364122t3982262e
X-QQ-Originating-IP: ZdXTIupR8NHKSMIZgnDJz8BsevDgeLeh59MFzZlhkQU=
Received: from = ( [183.48.244.222])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 04 Dec 2026 14:01:59 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 5743493020452660379
EX-QQ-RecipientCnt: 18
From: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Date: Fri, 04 Dec 2026 06:01:35 +0000
Subject: [PATCH v5 5/5] MAINTAINERS: Add entry for SpacemiT timer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-spacemit-soc-timer-v5-5-c863b6ffc645@linux.spacemit.com>
References: <20261204-spacemit-soc-timer-v5-0-c863b6ffc645@linux.spacemit.com>
In-Reply-To: <20261204-spacemit-soc-timer-v5-0-c863b6ffc645@linux.spacemit.com>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=896;
 i=troy.mitchell@linux.spacemit.com; h=from:subject:message-id;
 bh=JFB+ADNoy1EOzitKWB71dWZr9eVlaWb5pgrLhSxP8c0=;
 b=owGbwMvMwCU2g/N9w09jE33G02pJDNlC4bY3y7LCrIWUSx/2SOyt3L6/6MtBcxf3B9N4u93Zc
 m3eMCV2lLIwiHExyIopsnQ/4NlW4BNlWyBQ6Aszh5UJZAgDF6cATEStlpHhXmm6yYVNSp7vVr8u
 32NRnPo7kvPmy73P7Ry3L5lzstf+BiPDjq+GXz91BG1akK1+KDngX8MfB6kZ7gs7IlLyNm2+lsT
 ICgA=
X-Developer-Key: i=troy.mitchell@linux.spacemit.com; a=openpgp;
 fpr=3FE5535CF1B0E658E57DB59BAE1C2FBEA7DB42E1
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: NyTsQ4JOu2J2Ac6lHAqFDOgMxFwf8Kg5bed7F5M7Vq+oBsZHDXZ3pbgw
	41hGEYebPcMcta7ovDItckVEAq23YqUGQP6wczRipdZ530Qni/BiN36zMXororqGLtZakY3
	Tr8fMBpxwJN819df52rsaoI2v92gasjX+oCj8eFT8YX4zsaxtp3REOuweMKJ95zQFV/V1/6
	NOqK2b82wCpmZ/VuM1blZ5XhmcZ2P2/vFjvEd4fnEmksI2ivXWzAKxfwliyhWwQoP6gzEXG
	khGrpTH1kfHJDL9RAgkhzQIPmtA9ZX4CssJf8UGWV9xK2LzPvHR36Dz0SW4rq8W4nNVtK7K
	EheCqBFiWR5jp4/2a0fSsWjFEkZhNW0zuN19ppipbnpOO9SGFOvZKxvswubwBsiWj4JMEy2
	fuQjiWKvZ5HTXoybeTfxbk2MWYRBHeRn6BSSJBePxPWvW6p/rzbR0/cGdXjWjKZUY2Bb4O9
	rz+NAAUEK2UGMrf32+BsPJx3HL6OJv2P2KD+VpK5x6suHgVR4blchY/jP77yQ7Pvk8qfvpF
	3AGMXrddPjdDnMqAlxohAxMkJ1Tfgf0/Bv0GLm7NDJFfhxDYTaMpcJvoqAlHgOPyKzC/0iw
	X/XvluntFL3gl5pfxGANlBIlzw7GmN1YdI+oLumxOFKiCBeIfXb1kx4mr4ehll7AdorbDtL
	rwyUrFXKPIEjuYvXV9C/T10dErN6otRsPMIiJ860K3ZOEqh+jJlPHmlDGplxGdIq+mRCRQ0
	KagR86Xpwkrr+/3h99VWymn8CsQPD3j/4NwD3GEFlmGdSNbSbdmdt4VP8FqAM22kPt3YPip
	vfsYWxRFcRTad6Zv2YRZ/mXJeJmq96isIun7ha7t2x31CMXg2FoCgUJSqbvaGURir2TN/P6
	+1o8C1TMtH6/WZ7Ttkg8djHI9jteZymwjSgortDotjxyt5daZQn4PiTS39iqvHzuKPuH7WZ
	yOsRat9WC9vTQUg2X4Ayjxb7YBPXMVBnbxMua8fpa8wQGf2fKl9mCuhlp2b9uZh8P39XMa+
	kNCWtdJPl1EGDMTZDZge6xwzoZ9IBAhN/n8N1YmvIRUBqFq044B0/kOOQ7VCJahiLStFkKI
	eB6I6+B9xcrUpCNBAd57WYpffUBklx+yOqLBpX72urC2WgXtrB6wdU=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_060237_676078_537FE252 
X-CRM114-Status: UNSURE (   8.72  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a maintainer entry for the SpacemiT K1/K3 timer binding and
clocksource driver.

Reviewed-by: Iker Pedrosa <ikerpedrosam@gmail.com>
Reviewed-by: Anand Moon <linux.amoon@gmail.com>
Signed-off-by: Troy Mitchell <troy.mitchell@linux.spacemit.com>
---
 MAINTAINERS | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065..e607e9cb07a0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26372,6 +26372,12 @@ S:	Maintained
 F:	drivers/reset/spacemit/
 F:	include/dt-bindings/reset/spacemit,k3-resets.h
 
+SPACEMIT TIMER DRIVER
+M:	Troy Mitchell <troy.mitchell@linux.spacemit.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/timer/spacemit,k1-timer.yaml
+F:	drivers/clocksource/timer-spacemit.c
+
 SPANISH DOCUMENTATION
 M:	Carlos Bilbao <carlos.bilbao@kernel.org>
 R:	Avadhut Naik <avadhut.naik@amd.com>

-- 
2.56.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
