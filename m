Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0D6D606A33A
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 18:22:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DO1dhgH9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fTjKwh98
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:References:In-Reply-To:
	MIME-Version:Message-Id:Date:Subject:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wys1JRRbz9r3rwNVvAoHiJL1MIpUDbb+/oV+tRGUxUM=; b=DO1dhgH9YISQ7Vr7SgnyX2SNSB
	MAdMT+tgGF1tHpmpEZ1MSapFu6nC7EngVkXMN8wTL6bLGYo6QcX+C2JUzP7jcUvSGYYbLCz5uugWD
	Uh3GHlfzESoXQktPYNKkqW1xGhtpy2WC8bxh5zPVlRh3HEuRu+UWTVTAom0rS1dgsTj4F2XP5I+8o
	APdPg4bWJxxJvyFe8gVlUfZG7fR9EBT/05D59uc2RmrTch+JhMGkE+5QLSReu+ynpncL0Zpga3a8H
	m6lye+FXDK8vAsoLOosb72wCUGm2E1sluOHA3JAOCII6gZ6J7DkmU4nJbzOuUErgBLmSp5dFigTCR
	+Mt5ruaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAgs-00000008V2W-3nPg;
	Mon, 14 Dec 2026 18:22:26 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAgs-00000008V2B-01TZ
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 18:22:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2F62662380;
	Mon, 14 Dec 2026 18:22:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797272545;
	b=rl1n0NCOTDFgjUMExUkuPkDv5Phmx2zamdi3/OjhPNb05sUmCOGj/zBu3iKQfAGqhWin
	 LzZYWzudkgagJkLp5loeDVzV281JZB63uhl2Ef2An7NWhkJ/zgmuiJFplrrDTiXHmdiDs
	 JV8+zA6X0xlcH1fnBUP1NrBl8i+WnHG/MFF2f7snK12L39tbumyrH3PYbR36f1IQrERhE
	 frqKsDob2ZmUry+etJVM5K8Sg7iaKn94LGLi15x569jYfVWq+XOhtMPlqNz12SNf3so7d
	 uqEhZRBum8F6u4dokISWfenFgU0ldZelOBwpPHcTto3NO/LMWodPw8t8/uAMAW48Ecg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797272545;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:
	 In-Reply-To:References:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To;
	bh=KkWkmWZ051oBXkybMEfAvNkoK1JTl003WxTg7hyXqlA=;
	b=CDhJxVBSf5+q+BwrxgSDuROWWstWFGbcGvSbQeXADh55U6971WL4wr3KatBQdlz+IBOO
	 mmb14VDxgLCNxX+xv9zGkugGttCIl3Bgy7RqQR+f9NkieDLqFUQXkc6nXlBAYnwIdXoHM
	 d85p3Vr1wbt54IhMXoaV6i1P9E+ClFW0w/BcBbixE4geDDgqUL3xbJGN2vUsXBDut+m7w
	 ZSoHdsZCeEKFOZf0yYVy8E/Kaubrp0kslnlyB5oIZdfleAR39jHEZPKFho+jbPsYCIYqm
	 GIR4LYk3YjwEg95rHlXmCBYQqZAJ+TmLNDbqlS9BOc//mLy1KZukKs2TdkFWwXpaw3Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 52ACE1F01566;
	Mon, 14 Dec 2026 18:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797272544;
	bh=KkWkmWZ051oBXkybMEfAvNkoK1JTl003WxTg7hyXqlA=;
	h=From:Subject:Date:In-Reply-To:References:To:Cc:Reply-To;
	b=fTjKwh98kpw25cV2gDGLX8QWUsidl9BBT1gkA63L+ZlY4bLesM/vcMz6t9PbGY7JE
	 6goyfHzw7Xozn9rPYfD+6ldZ4/nNhNUhMbIh5vPbreMMwp/iktPLgm82qcUpHRFip6
	 2BD02/wrSSKH6bkRcLdn1qOFAHCMeYtrxTXqu9gkdjGQXnWWatXouPH/IHfIB5PUbF
	 DeaQ9YtFhx5RRJbktke5X/HOYrJgZK2cmSsLSX/Ql7dj4GfzKywwA1q9b4oM9L751W
	 RMuWhUqQ2sEiH9Ml0ewAvuqgXKQtjghRda0MldZjPvD/uw+tZT3poIMuWiiD+RzB2+
	 8S3JWo+cvBPdw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9D38A53CBF;
	Mon, 14 Dec 2026 18:22:23 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] riscv: Fix xtheadvector status handling on trap
 entry
Date: Mon, 14 Dec 2026 20:22:21 +0200
Message-Id: <20261214-riscv-xtheadvector-vs-v2-0-c40e59b94766@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WOQQ6CMBBFr2K6ttpWAXHlPQyLaRnoGKGmxQZDu
 LstHsDl+/Pn5S8soCcM7LpbmMdIgdyYQO13zFgYe+TUJmZKqFIKUXJPwUQ+TxahjWgm53kM/AI
 nqeQZqgJrln5fHjuaN++9+XF460fqZ1luaAjItYfR2BwZ1+J8zGE+WgpJ/NlWRZkl/wZEyQXXQ
 mAB2tRdBbd+AHoejBtYs67rF3I+rUzpAAAA
X-Change-ID: 20261006-riscv-xtheadvector-vs-8a31214a75e9
In-Reply-To: <20261006-riscv-xtheadvector-vs-v1-0-b00e5abc9f7a@gmail.com>
References: <20261006-riscv-xtheadvector-vs-v1-0-b00e5abc9f7a@gmail.com>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Andy Chiu <tchiu@tenstorrent.com>, 
 Charlie Jenkins <thecharlesjenkins@gmail.com>, stable@vger.kernel.org, 
 Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797272542; l=1898;
 i=dormancygrace@gmail.com; s=20261006; h=from:subject:message-id;
 bh=tBY7eKsuaNnQJ/rc331hkniI4T0IJ5ZKPtjdbaNJ2hU=;
 b=D2bQY0GS6w16lbZQIISmrLYmXOQ1SF0M9nddxfFwmRgZKnBE42zbPtoh+DVlhrJ75x+Md0A9r
 4LjnTB76SiNDiumn+RVRKZaWFZkNSPkBnSOAtXQPlyM44+ONA9PAbXW
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=Ha8pk6XE0bhPh/mNtu1MKWgYqiX+CxZdhLyDR1rgD/M=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/20261006 with
 auth_id=1121
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Reply-To: dormancygrace@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On T-Head C906, a trap from userspace can leave the vector unit
enabled in the kernel. The entry code clears the standard VS field,
but xtheadvector uses sstatus bits 24:23. On RV64 the entry mask
clears bit 23 through SR_SPELP, leaving bit 24 set for both Clean
and Dirty contexts.

Expose the vendor extension constants to assembly and use an
alternative in handle_exception to clear both bits on xtheadvector
systems. The interrupted status saved in pt_regs is unchanged.

The v1 measurements used a Sipeed NanoKVM (SG2002, C906, VLEN 128)
running downstream Linux 7.2.9. With a userspace vector workload,
the vector unit was still enabled in 12,420 of 12,433 timer
interrupts before the series and in 0 of 12,370 afterwards. These
are the original measurements. For v2, I checked that entry.S
assembles on v7.4-rc7 with and without CONFIG_RISCV_ISA_XTHEADVECTOR.

Changes in v2:
- Drop the riscv_v_is_on() fix. Commit abf33d62127f ("riscv: do not
  read csr in vector context switch") removed its only caller.
- Rebase the two remaining patches on v7.4-rc7. Their diffs are
  unchanged apart from context.
- Link to v1: https://lore.kernel.org/r/20261006-riscv-xtheadvector-vs-v1-0-b00e5abc9f7a@gmail.com

OpenAI Codex helped prepare this revision and check the assembly.

---
Gleb Pesin (2):
      riscv: Make the vendor extension headers usable from assembly
      riscv: Disable the xtheadvector unit on kernel entry

 arch/riscv/include/asm/vendor_extensions.h       | 28 ++++++++++++++----------
 arch/riscv/include/asm/vendor_extensions/thead.h |  8 +++++--
 arch/riscv/kernel/entry.S                        | 11 ++++++++--
 3 files changed, 31 insertions(+), 16 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261006-riscv-xtheadvector-vs-8a31214a75e9

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
