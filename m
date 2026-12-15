Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E147606A31F
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 16:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nomqbfOf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XorE7qQl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=62zZcAfmLWFTgGBQz1M4Qr3hs2OB9vIbl5BCght+1pA=; b=nomqbfOfiW44CzZu4WlibO6wyK
	fcBqDnbluQY4FQKEIDAaX8/voW7Lcn1O0zgvdwwFAoWEgHgPr9SnpZiggLgX77jxA5hpqYmf7jYDl
	xyyLzRotclXhLS6WGt8MYNpbLKkyUo+rdF0LDGJxqWgOF+nkM6TsIXV/vvC9Z6DP6ePi13V1JNpmA
	EH8KTdkmExbanW40UjgMe17Wv+zkD2zRF0jBQ/GsycHKvXD8Q7XUI8AaqNt9oi5Kb5OjP47ymFQ76
	S/J/N+ExGuREyjYMmBU+0ENpmj4gWz3L94LzVln/5FpVgdHrGP74qs1f+xk9YPd+4YGJBcJxMurEP
	otK+D2Gg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdV2V-0000000B7lh-2kKo;
	Tue, 15 Dec 2026 16:06:07 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdV2U-0000000B7lP-0pQ6
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 16:06:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4B4EB625A1;
	Tue, 15 Dec 2026 16:06:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34B651F01564;
	Tue, 15 Dec 2026 16:06:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797350765;
	bh=5AStmGyDSXCNz6Zwa6NLqYhbnd7MykR/LdLE7UnPfNg=;
	h=From:To:Cc:Subject:Date;
	b=XorE7qQlTv625Tj3efmXl8tvFsWQGVZvio1VZPdq7biNSKlgNq9q9Jw/frMw2XlYL
	 0j1qUK6Biyy+cFc9gIhh7aaN7ZPWHLeBUiRSsrY61utYoKbX1wBoDrUF1yALu5C1M9
	 KcT5rVvmqguhhJ5lq+TzBqLG9kvegZSd8dBJMhe/6FZp94Gum2oWj5VqPkMabIMUYv
	 sG7pFFEEmEEevpPkeEvBdHLHRHjvrvTcxfrDjOKOzXt0FoOgk97ZLfpvInmic0WCkE
	 EZ4OQOQyGHI1YW0dpRnXrt/5k0P0+qxr26lhq8XQ3bMn4L/Pps6g2mTmoffHhluLTp
	 mjUe2+yYSB6bQ==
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
Subject: [PATCH v1 0/2] pinctrl: mpfs-mssio follow ups
Date: Tue, 15 Dec 2026 16:05:03 +0000
Message-ID: <20261215160505.2816313-5-conor@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=775; i=conor.dooley@microchip.com; h=from:subject; bh=eq3s9vDAHJgrugdkpb1k3jBxj2X17Hu0sdI/XDVB/h4=; b=owGbwMvMwCVWscWwfUFT0iXG02pJDNmKqYZHNI+aHvt0Wf3qxzkME+62f5OTyDO63BolwRH4P WHa5oX9HaUsDGJcDLJiiiyJt/tapNb/cdnh3PMWZg4rE8gQBi5OAZhIqyQjw8nKKJMZ3U+jQrMk DovNrny0X24br9avmcanlJcxx0btjmNk2LPOJVpw+79MCcmfp6pftB911b7XdyNi9qGJ1nwxX5+ +4wQA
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
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Conor Dooley <conor.dooley@microchip.com>

Some stuff pointed out by Sashiko on my recent fixes wasn't worth
dealing with (IMO) but these two are.

Cheers,
Conor.

CC: Jamie.Gibbons@microchip.com
CC: Conor Dooley <conor.dooley@microchip.com>
CC: Valentina Fernandez <valentina.fernandezalanis@microchip.com>
CC: Daire McNamara <daire.mcnamara@microchip.com>
CC: Linus Walleij <linusw@kernel.org>
CC: linux-riscv@lists.infradead.org
CC: linux-gpio@vger.kernel.org
CC: linux-kernel@vger.kernel.org

Conor Dooley (2):
  pinctrl: mpfs-mssio: check return from mpfs_pinctrl_set_pin_func()
  pinctrl: mpfs-mssio: move config lockdown check to the correct
    function

 drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
