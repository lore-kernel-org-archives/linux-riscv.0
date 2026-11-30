Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C956560A2602
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 15:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Yil2CGGX;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=muenchen-mail.de header.i=@muenchen-mail.de header.a=rsa-sha256 header.s=r1 header.b=EI1wyske
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fmDHmxKKTRDJJnd/t8AzoFrGttGbaYPs5zEjUOlLA2I=; b=Yil2CGGX65j6YytwkX1L5U6IOb
	cbHk6EVZO8/eDQLsGD5/6WuAk8KxvvhF8CFPYUEvQ0rVHyvhgLTfG4wnr6CLJoDXLhRirQLi7f8nF
	cdLtp25JGteMruKENRbo1ynnD5MBDMpALQdMnw2CIWZvBsXSo4+Wvt8y50AD0jPzCHf0HGLqlVFbX
	HPjj6gmuoomU1VRcv4VVFGejfV4EJqGDHRpoEPG70cYAYq0gPBy6znWS4f87a/ryhZU8AN2t9x/M6
	eZhth54dpzX154LHRVAOFqNenIK7EflFWg7TqPRxIzuJM3H5QUztgd+zum0bJPeknq35TwFQgd1vY
	y/lfrdfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3CV-0000000512M-3daF;
	Mon, 30 Nov 2026 15:21:55 +0000
Received: from mail-out.m-online.net ([212.18.0.9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3CQ-0000000510s-2CEn
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 15:21:54 +0000
Received: from mail-out.m-online.net (mail-out.m-online.net [212.18.0.9])
	by mail-out.m-online.net (Postfix) with ESMTP id 4jdSRX1khRz1r86q;
	Mon, 30 Nov 2026 16:21:44 +0100 (CET)
DKIM-Signature: a=rsa-sha256; bh=+3DRDc2AKtFJyx7N+xysrbmyQzvYxuAbTJiSJ/n3qOY=;
        c=relaxed/relaxed; d=muenchen-mail.de;
        h=Date:From:To:Message-ID:Subject;
        s=r1; t=1796052104; v=1;
        b=EI1wyske88LuroKLPl2aSPmkM0VQqpPYEwOHGFvQbja5qN5hrt7Hr4FAbFbXR/Ie
         lXWyC9AIr8zpHcKd6K08XdnXkxesLew2PZcoVaA6zoYAg0JvexicbyflB4Ll4zZS
         Ida8X/2BrVJFhiEdFiUum8tPF5Q9OltnSiFKVwBeKI9W+RSeVlOhr8Z1zsCU8xD+
         bHM8ygf4kF6F3GGn+vpuKwnOXkSUkqTLnsW1xMUP10LjY1BTms69Yy14Et310Ofr
         c9eUTZ0U1n6XLi1nwv2AuwAFlUoy6AgPRm4xpmp2WRF3veEQAcse7eH91xtHF0iU
         CsqvIXYOzc1Vypps+c0Bxw==
Received: from frontend03.mail.m-online.net (unknown [192.168.6.182])
	by mail-out.m-online.net (Postfix) with ESMTP id 4jdSRW73hFz1r86j;
	Mon, 30 Nov 2026 16:21:43 +0100 (CET)
X-Auth-Info: DNZX0QPSwXBjw/H2ey05XTLs6OpEseMFy23O24ihkRiOR+wX+91by3wLj5TPDRJ8
Received: from wiesel.intern (ppp-212-114-182-19.dynamic.mnet-online.de [212.114.182.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits))
	(No client certificate requested)
	by mail.mnet-online.de (Postfix) with ESMTPSA id 4jdSRT31Xgz1qqlW;
	Mon, 30 Nov 2026 16:21:41 +0100 (CET)
Received: from murmel.intern (unknown [IPv6:fdea:9b79:8984:1:bc7f:36b8:d897:ad34])
	by wiesel.intern (Postfix) with ESMTP id 19F8479A0456;
	Mon, 30 Nov 2026 16:21:40 +0100 (CET)
From: Thomas Gerner <thomas.gerner@muenchen-mail.de>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Drew Fustini <fustini@kernel.org>,
	Guo Ren <guoren@kernel.org>,
	Fu Wei <wefu@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Thomas Gerner <thomas.gerner@muenchen-mail.de>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: [PATCH v3 0/2] Enable bluetooth on BeagleV-Ahead
Date: Mon, 30 Nov 2026 16:20:49 +0100
Message-ID: <20261130152100.164892-1-thomas.gerner@muenchen-mail.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_072151_571497_7E72877A 
X-CRM114-Status: GOOD (  10.66  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The single board system BeagleV-Ahead uses a Ampak AP6203BM chip for wifi
and bluetooth. Wifi is already enabled for this board. The bluetooth
module of the chip connects by UART and PCM to the TH1520 SOC. The PCM
interface is currently not used because of missing I2S drivers for the
SOC and may be added with a later patch.

This patch set enables bluetooth.

The patch to the bluetooth driver btbcm.c prevents the error message

Bluetooth: hci0: unexpected cc 0x204b length: 1 < 3
Bluetooth: hci0: Opcode 0x204b failed: -38

printed by the hci driver which prevents bluetooth from successful
initializing.

The patch to th1520-beaglev-ahead.dts adds the bluetooth module to the
BeagleV-Ahead device tree.

Thomas Gerner (2):
  Bluetooth: btbcm: disable read tx power for BeagleV-Ahead
  riscv: dts: thead: Bluetooth: Enable bt on BeagleV-Ahead

 .../boot/dts/thead/th1520-beaglev-ahead.dts   | 84 +++++++++++++++++++
 drivers/bluetooth/btbcm.c                     |  9 ++
 2 files changed, 93 insertions(+)

-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
