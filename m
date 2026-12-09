Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCE73606A33A
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 16:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BucAWqMY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XthKuicU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=L9S9mYbXDJ5hN6hl10I+ZQuyx3pfxXI2/mxk0bo3hfM=; b=BucAWqMYR5veQx7IKeavLIqXxH
	Za38Ppst3Pe67wUgPiWkC+mvbdOcYM0BKN9pv763yf2N8uR/dvdu8hjCoL250zMI7//gC/jWjq5SB
	T4iNplHmQPAxzUAA1hDYrofy+4p9MTeO0nW6/dbLZu1DPUpgenwvTCz6wPye22poLg1OBZYL59O7F
	zCFhkJc3VJbNU6r3TXrvqFnZClSJCQchCz8fvPT1QvzzSWRL7K8FNe9HUIksmfpdo+cpn9+9BPeu5
	KVdkzX/PycmUm5TTVZHjCKWaKjCWak/fZv2Md2+CYyIMHfQmui0RxRJXfcTUT8OJDtq1enYrw5NQJ
	ZYfrR0IA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKwE-0000000Cl2i-3618;
	Wed, 09 Dec 2026 16:54:42 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKwD-0000000Cl2W-3Axg
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 16:54:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2BEB940831;
	Wed,  9 Dec 2026 16:54:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A1151F0092B;
	Wed,  9 Dec 2026 16:54:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835281;
	bh=7k9htjMntuPvW4QXzjxKnfTigg63WwDbF7+0DvT6caQ=;
	h=From:To:Cc:Subject:Date;
	b=XthKuicUHZL7TTyXVBHRZqo+vt3DGsJF+lCXveZ7gxNT97qr02/2vf/ybr6twceKz
	 vr/bf8aMnyCYH1PFcnBlr7OrwHYCtSWt+nRbmsi8FvFEiTd7drVd0lcrl17HJ/TV+i
	 anRylgemH6GPaUEvtuSMXzIvGOdaMNloSE/ch5IMnQ/tBCNZVtWOsodAeku4d+Va6t
	 8eYgvNoaTFyjGMoET+bsKt6oBw7hSnIDKGTc2UOwg0kPV1lK2AHgsvZJr+HCH1YA/4
	 1YTnv6VIBP8ntNTdzrUtNE2ZVtP2LAevStzuGojhWU6gdnYRtMQIBiCQw1oS6W/iJ6
	 HfWymNgliBVlg==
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
Subject: [PATCH v1 0/3] more mpfs-mssio pinctrl fixes
Date: Wed,  9 Dec 2026 16:53:56 +0000
Message-ID: <20261209165355.3775544-6-conor@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1020; i=conor.dooley@microchip.com; h=from:subject; bh=g9M7vD2RXsMr3sJY8c+i93avtDdqOxZ4W4MyKXvrgYM=; b=owGbwMvMwCVWscWwfUFT0iXG02pJDNmS7Ysrls7pKTvM7LMipJJ96trrE85oGGTe2Xh/X7J/q PJJ5X3sHaUsDGJcDLJiiiyJt/tapNb/cdnh3PMWZg4rE8gQBi5OAZjIr/+MDA+ViyZ1/LcISI6w OHsl8V+sjxG3PU+V/bdb1zxmOaxMXcXwz0bOi913utrJMr1fp4NtOsKOzvD4K+y/cMLUAz/aTIz DGAE=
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Conor Dooley <conor.dooley@microchip.com>

Hey Linus,

Some more things that were spotted while reviewing the u-boot port of
the driver. Only one of them I think has any potential for impact on
any actual user (the array size, although it'd require a non-compliant
dt), but I don't think any of these have a significant priority.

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

Conor Dooley (3):
  pinctrl: mpfs-mssio: fix bank voltage array size
  pinctrl: mpfs-mssio: fix fabric test function "spelling"
  pinctrl: mpfs-mssio: check bank lockdown before trying to modify pin
    configurations

 .../pinctrl/microchip/pinctrl-mpfs-mssio.c    | 29 +++++++++++++++++--
 1 file changed, 26 insertions(+), 3 deletions(-)

-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
