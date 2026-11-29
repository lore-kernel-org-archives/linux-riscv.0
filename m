Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5CF8606A329
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 14:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NUEsGmMu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=MWMqvEZM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:Subject:Date:From:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=n+q5H5lj6Sr0EkstDaTQ4GMd2BQgNshloXqH4vZ8Atc=; b=NUEsGmMuPMJBLd4ueDGeXzUXrz
	5Y3PlPFG/R+bf0skmbivakuoRZuv1h6M2GbUenU0dfG0UpdBYeLWZbFB4ZEDNMSyEcON4yY6tfsGn
	pmGWiH10o2I0LYgmFaBC5OH5WeCXcAx+qWVly+2mFeDixxfmiGlzxw8r38J7KIrvv0J6nB76xqQPo
	dPpsbyzgBaBQRNiW1t+pysrKS9VVg+5QOSgPIGzSiOZ2vGeofNubiDhFtIzm1rVFacegrUQPgRAsG
	sTfmPoi2uUMnOvM+2+8/BG9CICNbIm8xLL8QQ2I9w/o9eqpEpVTK6VNqxfpq1rYXiuGFVX+5GvAUF
	cW3CBmnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXfmx-000000026q2-0Pw3;
	Sun, 29 Nov 2026 14:21:59 +0000
Received: from out162-62-57-87.mail.qq.com ([162.62.57.87])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXfmt-000000026pX-2t7L
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 14:21:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795962111; bh=6I82Ah9mK5PR+dKWI5ovpRsrJW5+Hu803iVOeCTFscI=;
	h=From:Date:Subject:To:Cc;
	b=MWMqvEZMa8qS5/cIPilXW++TmviCdgyrp9hRBj+LGUKV+gy/YJd1R//mkuUMa9Hmf
	 hKk1k7YzSFQOOa04ybLcX71GpLMadlmxFNBgnkpd8f2rGBVhbiWrP6Npo2M39DQdSS
	 9Ab6XrSTk83GlDrlbRYWP1Ehl/tC0tA4YKgIwWjM=
Received: from [127.0.1.1] ([5.195.0.150])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 25D96625; Sun, 29 Nov 2026 22:09:29 +0800
X-QQ-mid: xmsmtpt1795962048to5xf579o
Message-ID: <tencent_202F54A564BD43D13D24892EA0133020D806@qq.com>
X-QQ-XMAILINFO: MqG4KXyEKpQyEFOhqMQwYHKOvMHMCQi4LgLwq1nB6XGFxn9B0QkrogNUSVAtyH
	 gG84bHpV0bUdKkO+b1J2zk+ATMf9S+bc2e1dXua8Z0MyCiB55WnBl3cUbpfMMMzKpj0g61yqkklB
	 hDhultIcjt2Id4LVoPXmgk07n04hiIv4w3WKzAmqzAdbJdNR4M6goOIsQO4NPsIeg/PKR0Y6Xejp
	 S0jt8nGN917/G58sI58bMsdNuJfKnRN0PH2fF0ShZ9sPIc+OFqWua9+DusVzRYyBigm0rTtmla5F
	 6yfTNRg88MPidHNJ48THugxTJJAG1sWn7F4U11bia4GuKlCSrspcQ5f6yHy6BB+YOVULjRDDIXdK
	 5rZbYi9bj4nUQ2Bb/Vuf1iqiVIDseSeu7Kld/7mDpxdtL1U9Hw77riX8p2J6UAyJI6x1N9+1diKu
	 B+hu3eqi2W/lQa6VABs+5AbY4y0GRaNH/zYvWdbhOlycaZgPkHuUOZTCNHK1lIE8wEzliQhRz5gD
	 7SGpfZ9PT99/qfKTr8s8bhlD+75y0fkE3KW5bE8fvrR0PSY2Xqn8ijcky8BvQWpM2zsjscYpvCMv
	 CJTBUjK/Q8eUMQO2KkaBoBk9PIsEdgIVrNzkjmdNQeMAcQg9yxZdfEV+Z8s4bAKxX3R8AHJUaHyR
	 YjHOyCvH/AngGJu0tKcOg5w+nr9oI4X8ahTcHm6+WH3/3xgdj13v9pfWHvQw6wpe53f9sAWTMwdo
	 Gf8kG6qxHkClkBxqy1r3J7gtTH8c9MCUseYfHaNQfpentRp05l0wO/EzC0Gyyzvrs4CC1uCK+WKx
	 n91mVZPH3Wc1wrx1ErwDN9uWJ5WrjcBg9vpm3crTS27GeoZ6PURPO7sDEMPDb2+uKSvuOiAcVTJZ
	 49GI5llhSdbdI1mo7tOfL4QyF9nUcYf03W3BhWDfgs5uvxHj2nf6EtDVEmKzQmqY2o5YQUtCaChq
	 vQaHbbs4gehwYlVwukpXe5Edmj/bjlDnG5c1+oDjM+PJCDP6wmzxm6FzeIn2V/mwSNREFu62yr+v
	 tSOcCuYYgRtQRs8S2BbBzEqVhdjz5lQXNaiN+pTNM54a4yHWKlq0k+zHD+R0lfkKM74sng3922w0
	 JZtpA2
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Jiawen Liu <1298662399@qq.com>
Date: Sun, 29 Nov 2026 16:49:59 +0400
Subject: [PATCH] i2c: microchip-corei2c: remove clients before disabling clock
To: Conor Dooley <conor.dooley@microchip.com>,
 Daire McNamara <daire.mcnamara@microchip.com>,
 Andi Shyti <andi.shyti@kernel.org>
Cc: linux-riscv@lists.infradead.org, linux-i2c@vger.kernel.org,
 linux-kernel@vger.kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OQ-MSGID: <5920de06b81a7d3a05dc.1.20261129142048335570@1298662399.qq.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_062156_271166_260DFF5A 
X-CRM114-Status: UNSURE (   9.05  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mchp_corei2c_remove() disables the controller clock before removing the
adapter. Adapter deletion synchronously invokes bound client remove
callbacks, and those callbacks can issue transfers through their existing
client handle.

Keep the controller clock enabled while clients are removed, and disable
it after client teardown has completed.

Fixes: 64a6f1c4987e ("i2c: add support for microchip fpga i2c controllers")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/i2c/busses/i2c-microchip-corei2c.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-microchip-corei2c.c b/drivers/i2c/busses/i2c-microchip-corei2c.c
index e5fa28f20228c..7e772893f4a4b 100644
--- a/drivers/i2c/busses/i2c-microchip-corei2c.c
+++ b/drivers/i2c/busses/i2c-microchip-corei2c.c
@@ -620,8 +620,8 @@ static void mchp_corei2c_remove(struct platform_device *pdev)
 {
 	struct mchp_corei2c_dev *idev = platform_get_drvdata(pdev);
 
-	clk_disable_unprepare(idev->i2c_clk);
 	i2c_del_adapter(&idev->adapter);
+	clk_disable_unprepare(idev->i2c_clk);
 }
 
 static const struct of_device_id mchp_corei2c_of_match[] = {
-- 
2.34.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
