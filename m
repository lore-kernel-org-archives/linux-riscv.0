Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 974E8606A32F
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 16:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mkMezKJq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIGIf7vj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=N6riREM/QwqD3JP1wYK9VZE+Sz7idoxO7UATY3FHl+A=; b=mkMezKJq7CP0Zb8vX+pv7a4R3W
	t6e5qmpPbcVvbd8O9KKA8g+eaA9gwFwhHYv47o01R5o5AQ72rkeqTfkl5DtPZM1/e8yYJSxR9vKOk
	BCArwY88qJvMaGLIYjBj9IXfeP43MuS6rTRnHJpxWe5BqJ/hsgi9jdTMlqQjHV6LbNX1P91p462pt
	KWbRInyzYnC4vdhzgcaERVuYUVawXB/JfHyuovvOprzjdv40pb90CnFAGBziYIdF3qouGxBg61lBs
	bXsHyEyl4cWTaTpgqFU8kUMfz3ttC8OqJOVsZrZ3xBgmLS8MgR7kxnRbE2sEN8Yocgv9BB528He8G
	jt019NiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKwJ-0000000Cl4Z-45S0;
	Wed, 09 Dec 2026 16:54:47 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKwI-0000000Cl3H-1ZGl
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 16:54:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A84C0430AA;
	Wed,  9 Dec 2026 16:54:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7D991F00A06;
	Wed,  9 Dec 2026 16:54:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835285;
	bh=C3hzpVCYAaBOWiRzeqO80wnEAiF3HLcp8qWOhsDb1OU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DIGIf7vjeswaAWQk9DMGEldaOO8IIVY7vStExeRSd/TTaHjo/oi+h3deXEeE3LXv1
	 7TjhI//88VVS9GUXsqbKehUz31PqQt4P1YcG1hM6cWLzd9Yr9BwX1SxsYZTB/Il29l
	 PO+8DvlngCzQIONoSkgz+39F1GKdDJtIbcdElArDBYV7SFUzMFDB8DM9cj5t2aFnHW
	 5muuPdl34xb2QiqUKXxnY2N9wPKMPIg0Zntk7K1vAnpvSBYhA+1YXGN3swdjWAO8Mf
	 flIt7KePLgqDYvcZcnHlEMR0TBeZxOHywbbnGflfzbxdgemWOXbtOA/Yshj8jWZon6
	 xuVqmjbVz1AIg==
From: Conor Dooley <conor@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: conor@kernel.org,
	Conor Dooley <conor.dooley@microchip.com>,
	Jamie.Gibbons@microchip.com,
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>,
	Daire McNamara <daire.mcnamara@microchip.com>,
	linux-riscv@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 2/3] pinctrl: mpfs-mssio: fix fabric test function "spelling"
Date: Wed,  9 Dec 2026 16:53:58 +0000
Message-ID: <20261209165355.3775544-8-conor@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209165355.3775544-6-conor@kernel.org>
References: <20261209165355.3775544-6-conor@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1086; i=conor.dooley@microchip.com; h=from:subject; bh=+qeZ7AtJgKwhpToicvH23tSl2g+W3RLmP7VPjnItwNM=; b=owGbwMvMwCVWscWwfUFT0iXG02pJDNmS7Qc5nlavkq54vGeDWeez6rvZbiJNjFeYbXdc+rJro +uiypR1HaUsDGJcDLJiiiyJt/tapNb/cdnh3PMWZg4rE8gQBi5OAZjIET1Ghufh31OOiBm85+ri 2vDng6xESGnjJ4v2Q1MfmPhJxN3VlmNkeKYZ6PHzxMYTszJu/50w54e03IWcdd7OhsJFiT9Sqt7 0MgMA
X-Developer-Key: i=conor.dooley@microchip.com; a=openpgp; fpr=F9ECA03CF54F12CD01F1655722E2C55B37CF380C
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

From: Conor Dooley <conor.dooley@microchip.com>

"fabric test" needs to be "fabric-test" cos that's what the binding says
the function is called. Not noticed, because there's very little actual
use for it outside of the internal validation team. "fabric-test" is
used for the I2C erratum workaround on engeering sample silicon, but the
MSSIO settings are programmed by the bitstream, the one opportunity to
spot it was missed.

Fixes: 488d704ed7b7 ("pinctrl: add polarfire soc mssio pinctrl driver")
Signed-off-by: Conor Dooley <conor.dooley@microchip.com>
---
 drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c b/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
index c6849b5fc621..eefc5755c32d 100644
--- a/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
+++ b/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
@@ -176,7 +176,7 @@ static char *mpfs_pinctrl_function_names[] = {
 	"misc",
 	"reserved",
 	"gpio",
-	"fabric test",
+	"fabric-test",
 	"tied-low",
 	"tied-high",
 	"tristate"
-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
