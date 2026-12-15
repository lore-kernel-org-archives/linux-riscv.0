Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F598606A32D
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 16:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zRdvLw5Y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/rF2jdP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7UAAmMfqp4bYa3nrxpPwoZpcfQchfUd02bFzY8VYclI=; b=zRdvLw5Ynt6JYuUMwq8ua5rd6Q
	aKIwR3vJxYD+CxPVmXk5171FL9qXEperMszRlyGYAkspv0lwXvvb9zKIcMjiz0pVEBoctV6cZMVgt
	EFNEyX+RPOXVCWjs7c+OHtaDK/mthBE91tfRja2gHP+YyqBN6yQLUn9nVPmrocTgXLfOKV5x0MxAw
	W+7W+BeWbJPAwkIunlQMr06XLKUgBgRxZfcJsA7l4l+41g6md+B4QTmVaCFguQLe8Mylw0gkIev2S
	4T5eUyPEh+svaYiSic5xcp0DLrV+nrIQWmxzBIWEfBg+BK7eAhhTOPpRznfGXrjCRC5tsyeGv7Frq
	5iGBwq2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVSw-0000000BAyv-3FYr;
	Tue, 15 Dec 2026 16:33:26 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVSv-0000000BAyp-1weJ
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 16:33:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0C567445A7;
	Tue, 15 Dec 2026 16:33:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2643F1F00936;
	Tue, 15 Dec 2026 16:33:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352404;
	bh=M+LNCHbwf1DeVnwlT2RXi4lq7tLmorPgLXsgvpsFEaY=;
	h=From:To:Cc:Subject:Date;
	b=F/rF2jdPTA6I6eUEY+DO37p+QdREXV634HdiwCsVGtDc2OWJvK0Z1BqY14sMNapy3
	 7Dn4ozwCkimWNxLn011pdK5O2Hww4H8jsXtkw2Ryk7l+Temm3edaVjCpqpD1egRdEG
	 Omuo59ZDQEe2355016hsu7Yub3KbIn0nyu+/csaL3ehF0+OR8WkbLJ+Zkc/9olQ+Kf
	 +MXJQwpCkax0cWIwhwkUkVooF8x2+YU3CyuXQPdtErTwObn3VYgDfagH28z9PBwVuJ
	 LxT/WGJWW2BqkS7UmZtXrjtSg6s3pZ6JogDv78b91zFzo83he8Hz0FkMlTCs8IHQnd
	 6PKMaibidzAQw==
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
Subject: [PATCH v2 0/2] pinctrl: mpfs-mssio follow ups
Date: Tue, 15 Dec 2026 16:33:15 +0000
Message-ID: <20261215163318.2861664-4-conor@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=884; i=conor.dooley@microchip.com; h=from:subject; bh=81xRCsBmoQhEjfIMvXu0DaQ98rGLmTBIjvPwFgfaUPE=; b=owGbwMvMwCVWscWwfUFT0iXG02pJDNmK2ecaTf6u+RnF1Vn75WPsm6vsd5VMD6x28Un6LL/5s qZmcuTpjlIWBjEuBlkxRZbE230tUuv/uOxw7nkLM4eVCWQIAxenAEwkp4jhf3iqY/eUTYEcnfOs 79uoLg7W95+95cX8d8eLWR+opTju92b471PgdZNtQ/I9Ra7LQU+07sprRDZFp9noHSg91HtF+cA VNgA=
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

v2:
- Fix the sashiko complaint about not checking for failures when
  applying a config to a group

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

 .../pinctrl/microchip/pinctrl-mpfs-mssio.c    | 22 ++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
