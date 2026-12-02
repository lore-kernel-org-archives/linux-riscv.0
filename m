Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7810B606A329
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 09:00:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iUuAEeIS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=j8fFIYXO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=Gwe/zMy6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GW12GN90KO1ZKd21RbsbnGbrBEDeHMmUp6tRkRjC4xw=; b=iUuAEeISf4Z4yqoshAkRrUhKBr
	LwN92qatOGOpejfykCU0iNQpG2TzdB7mm/Sly7VyqIh50SOa3KUZsZrSARa7kj+3IW/zGvlDaKTdm
	VZnNb4oEnBb13/GRi+LAPXI3/EsdDONc/ajvrdAz2WLh0+7Xfv1uYGQTEWf65kTi1Yx/FXgRGS1LJ
	ilwc/EAbStSg60KqycnF9x8l0jAQPxnHSxTxZn24qNgWbBj5adiNMUon3WR3bGyky/XmN41PvRZo1
	76ROobcIpxnUYFE8A6HWLynSh4tQT1GphxROcWWJiQTX5xych/4e/caX7XVb8GiTF8yAmCjyOaLWp
	I+SC7VfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgCK-0000000AkLg-1xyg;
	Wed, 02 Dec 2026 09:00:20 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgCJ-0000000AkKK-0WRI
	for linux-riscv@bombadil.infradead.org;
	Wed, 02 Dec 2026 09:00:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Cc:To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-Id:Date:Subject:From:Sender:Reply-To:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=I6qDZGp2OToBWTypQ/gCsSH2p3ivgrl6kt8fcz/JwDo=; b=j8fFIYXOFHIebI1cUiT1q/uqIB
	kmMRIc5Jy9E6NqDZiRsrLtno6q07dzSB3Rl6NsV0qmmBWNulybrfeApTQuEOxtPAh2zO3O1Xpb2je
	4tBuNvXFm6LxbNfiQ0ntBZogHS+41ASCRRNwUg1QV2CIlpK8zis6Nc7DmQUlKBDi0XdXtVTQqBqRM
	r3xBWwJfHiv1QqExSshBXQOFVx9axz0Cg2XORsi12sGWvXnh7t4vLZOgYbDgOTofaKy5JHN4Kg1uA
	JJRrn1YEkfjxpOOypHZCidLa4ceHa2ndnKG5XSBRl4TZS7rlDj3S27laIJKf1ZusYZ7uYnmDlsnKH
	yVSvqfXg==;
Received: from smtpbguseast2.qq.com ([54.204.34.130])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgCB-000000049vL-1hfu
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 09:00:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796201920;
	bh=I6qDZGp2OToBWTypQ/gCsSH2p3ivgrl6kt8fcz/JwDo=;
	h=From:Subject:Date:Message-Id:MIME-Version:To;
	b=Gwe/zMy6ltGK1i5sTIUu3N/gqN4r3z2eHIVSHqteowFESubcCmBx/bht6zTyHSyEx
	 tozPDEi0879VVkVOxqwqyfgAp352nmruM/vbHEnz/mgf+Vd9QrXs0+O0028RUm+U0q
	 itioOmps3veG3eeSLM8pioz7y72bfW7bbhwwOqv8=
X-QQ-mid: esmtpgz15t1796201918ta6863074
X-QQ-Originating-IP: BG1eMRCFu6nRpZ2URvGWCymIJf4g+atzbJaw6ohgn7U=
Received: from [127.0.1.1] ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 02 Dec 2026 16:58:36 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 5375941305932136607
EX-QQ-RecipientCnt: 12
From: Peixin Xie <peixin.xie@linux.spacemit.com>
Subject: [PATCH 0/2] riscv: fix virt_addr_valid() linear mapping check
Date: Wed, 02 Dec 2026 16:58:35 +0800
Message-Id: <20261202-riscv-linearmapping-fix-v1-0-630be6b70a46@linux.spacemit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM3QrCMAxGX2Xk2kD3ow5fRXbRdemMaC2JjsHou
 y/qzQfng3M2UBImhUu1gdDCyq9kUB8qCDefZkKejKFxzam2QWENCz44kZenz5nTjJFX9Mdz7F0
 3jb1rwewsZPevfB3+rJ/xTuH9zUEpOzPX2K57AAAA
X-Change-ID: 20261202-riscv-linearmapping-fix-a57f804db803
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, 
 spacemit@lists.linux.dev, Palmer Dabbelt <palmerdabbelt@google.com>, 
 Peixin Xie <peixin.xie@linux.spacemit.com>, Troy Mitchell <troy@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796201917; l=784;
 i=peixin.xie@linux.spacemit.com; s=20260727; h=from:subject:message-id;
 bh=ZiNkopFtMCagf2UWVhwl6dpEs2vX8bs+iiOUa588d5Y=;
 b=Bv6VQuk85JuKZCH4d+RdajphQ1mYj0hr62F0nNtpxtzSsJJqTHLNGBTj7fbtXJYXh6CCSfJvw
 i4ZgcAPWo2LCkXZ1EY1YK0U9gwo1i2u/oTDIMIXCGdRXAiIqCBKW9Ag
X-Developer-Key: i=peixin.xie@linux.spacemit.com; a=ed25519;
 pk=jczO0FmEQZBoClfXslkwCsHKDmSRchQ1hQr8W7yiiXg=
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:linux.spacemit.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: MBLiphYx+6S9yHRyTuSZ8njgXPIyHSvigfDrMr5TZuFRIeunk4DfN3Zn
	eLiBxgmR04pEQUVTz/ZlwBokdYcyEAlTIgFdjcWYO0nHVWpaS1hKfBkFUzQzBd/db2MiVuD
	lnGrBb7tSK4RKToUwNgoldsCgFVDuzsSNvwLSP5+XfrF0b9g87hfbqUxbw6TgSC8BjW8w9S
	2yIV1fdQL6bnkFAOsgSlRdJp9adwy9e6rY6vRR1HB7So35f15bMmZErm1KP4BuLjHrLzBOe
	ozkfqns6vyzabiRNZy3epkWYKeb9SY64q1DglpDOW/YvM0RfbH0BosvxmdrUtIHOwsHmewN
	wbe2hOJr8xe4WeHMYPfTeXuK8NI3Z0o3i70b6TPiFDdh+0u6xQMsg1EqcscTd60RZJsLjin
	TYjjo/am4C6Pi5aD6dun54SEdxsSdXOl2qwUGT1zOK8Xg6sOvxtPSO0nTtc9tTB90L9V/C5
	yhKKcXX2c2oxVM1sKuQN0GpzsO4XKRrRnlkDgGG0dKghNpXaWPfte9j5oNOXGQT03VFacWD
	4rKJlCwN41meIS18jy+fsSnn3bB26eBpbi85qLS7glWpWUtr2/B8lCiNswfV9rIrs2f4kgb
	DUSKNixw2YuL9mfdsoN/WTCrcfQ58oEu0P+QTzITEFG71NFfPEG+8q7X5BSKyJ1yy3d+eqn
	O7c+FicBjtjDCk9FMzYKxa78CfzGUgmhd2Cm1Nakgpmiw18oSP/8dMs5/nhaMUEihCAm5aM
	HWF8X7Swl6yb9BsHhp5ZOZcrAG/kreiZaZwcsTzTrmxvF7jgf1Dg7arN3Vja4lKFnuBaSWF
	JEx2+toCT55UwE8zjfPNnbX4eEfFKA4h5a48mwxqP+wYzf3FrD2uetL+y6x0y3Wzi918FTO
	EgctF9I94HMW4IgdHskoDn0OA7SPB7mpiHA2bV96hKJLqqjh2/WR4tfucM1mmWa3d1LJ5fF
	/4f72FnHUCmY73DeKYtPBJa1BWoU352fzdDGUgWEUOeL3jAzt3Uvfr3ivjw4ey/W1/uJF2Q
	czgpw+vixG08OITo5OoJS6e0A5qKqum2ghwLkarKnykMGNc/3F6us/S2SUijtkjzlwEvR08
	u+D02ReEohzIykjxrxzEa+QjARiIf6wbqcKeBqap33mkCbiTtFOuanLm1DxJ5kiBFytmOKu
	fDCjnxkQKpdMaOw=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_090013_482588_178DA815 
X-CRM114-Status: UNSURE (   4.11  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

virt_addr_valid() on RISC-V currently only checks `_addr >= PAGE_OFFSET`,
missing the upper bound of the linear mapping on 64-bit kernels.

Switch virt_addr_valid() to use is_linear_mapping(), and first fix an
overflow in is_linear_mapping() when CONFIG_MMU is disabled.

Signed-off-by: Peixin Xie <peixin.xie@linux.spacemit.com>
---
Peixin Xie (2):
      riscv: prevent overflow in is_linear_mapping when CONFIG_MMU is not enabled
      riscv: fix virt_addr_valid's linear mapping check

 arch/riscv/include/asm/page.h | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)
---
base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
change-id: 20261202-riscv-linearmapping-fix-a57f804db803

Best regards,
--  
Peixin Xie <peixin.xie@linux.spacemit.com>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
