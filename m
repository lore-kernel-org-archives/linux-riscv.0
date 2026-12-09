Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBE52606A31A
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 19:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c2S7ZSAH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UnBIjeBm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4rK72AOgBXjA2CU0Ft43fEQ5BQR62t0y9IDd6dDe8G4=; b=c2S7ZSAHoYQ+5lMmcIFLpAnuNM
	Ky0h9dKmtxVcbosrsBR+Wus2sR6CyNbqyiDe4Lj/2DDHBKNEuw/aLfdVwg2TApVXqh0wgoBSdrTR/
	StST9A4SxbHlZDusFS/6xZ4c1LXPNzq+vLcMKnO0ZJnvcrdeFhKJosiS5GFkpj/9dHOBcHNsarKZ+
	ohyucbFFnXrJ5apfdtJWNjQSfwzkiONOcnk5DDElKh56Pr7oTFz2sTA+yOiZsGLvlCoLE8caHsvCJ
	Qxh+qefyZ1oYY1IMCd8HJ8CMrSFK0YNEQ5fM7gCQNBZXqlS3xbJ2M+CscarXhmNNYWWqmZrsPCpd5
	wrmYN4oA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNet-0000000DBaW-12cE;
	Wed, 09 Dec 2026 19:48:59 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNer-0000000DBaE-19L7
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 19:48:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9C4076142F;
	Wed,  9 Dec 2026 19:48:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D7B61F0092B;
	Wed,  9 Dec 2026 19:48:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796845736;
	bh=kRHBpridDqvsGXAO92xMmDaSkWVNMFdMPmVYpurV0ps=;
	h=Date:From:To:Cc:Subject;
	b=UnBIjeBmrZ2aI1DJ4zySk22dKvDEjd87JG5MQG+6eA0QzC3sckShv+EMK/4nunpBs
	 KG7wO/8SKZWll7xduwVQouPdxrCa3gm9jZHuK/NcIN2puiAZWsdkO8OnGpB/oloPAy
	 XCknu5rxorWeQHXEGohRsbDg2DN0LFcb5pnlT0+ZmxwKkgoQgEQpTxkmQUWJycVhA9
	 PZ4x7fT/8z3vWP+UdmEPuTfETkfES6VRIV0fA/qydzzdpTb2I0baoi6BlpwIrAwQIm
	 c25hk8Bd1Mrcm1Wzjs9RiSVnykvugfqyz5YZexCmt/jiPClkyKMbeIik0pXRB0uKKI
	 9Rg5Oslceluvw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id B2434780043;
	Wed,  9 Dec 2026 14:48:54 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Wed, 09 Dec 2026 14:48:54 -0500
X-ME-Sender: <xms:prAZayVjsQ806KVolyPNE8drZaeRLUCCK2Bm4uch7-kSgEqXanV55g>
    <xme:prAZa5ZIRWWx5l5_FCy4-IBq4Y1ShLgLTMQECOloJ7_X_TwfetiDhLAxUdO15cb72
    f76KoDobTlC6Udurvdsn3YewK9F2jA5BI2yba32fU-oNppdYsnCJsg->
X-ME-Proxy-Cause: dmFkZTGs8avcy8FFjVI0dhehxzqd6u+kQlWXlWJ8NoF+2hvW23fSHgmCF72RWI0ZoJaFkD
    IK041/5sMNoSidHkaAc8KBuq4nUHmD4SnaCRwsA24UGNALdKtYLTpZOJ7NMf1g4Eqe1W5f
    xsY9OWGZtFEj+tAo0gNib6FbXvDTbice5SSeBQ+6IvP5iKIvKi3eCo2MlT4d8l5s1RKlWy
    GW9NsA26Y9l+23Hytuw+dGkGIQ5d2bxCsqqylmkHNCNbp392JoV0S/S5OCYTa1MkuV7Vsb
    IDue3LQ2zEuIIFuuzQONqIa4Dvi8LkkE3kAg6IWW23QbBAXbusX1CK9kRLGwJ2fdbOP/Wt
    qNZNaFx8aeVm78ejDWno50EO5fahyHcTVUYNPPc6KeUoeWnmggreoG9G9WOIz/DHM7Ovfc
    exiGXxkMQQ7nZ7ozuX9SkQXhyknraihSb4L9YGWchUgNB6J5VYQJwsYn/UVhkGKRPbvTvp
    753F9jmwLMr36EZPsr2SI/v8R/ydxjWQO9KTi27HJp/JdVyhwEqncPO/vmBoPHo33KaSqA
    dX6EVxH3RaVNwKIiUCJCBHZYZSws6G3+elkmrg/WlVZdrtBg2a9GHvuicFmAu15UPHaKOd
    P1aHJAeMHlHWFqxyt8n9Gh/5qJDCFrtn6gxHOkHBPp16Mr6KW9tsLQbRUyZg
X-ME-Proxy: <xmx:prAZax4hEH_48a4PgcrQu4HaZgnFId1YlXm1J36MabvkKo2m3xDH_w>
    <xmx:prAZa0-dAWjosZjUYTvbUvmkDHv0djDdUin0Mr1VO9fiZGIpaEhEfg>
    <xmx:prAZa7tVYsO1LYiJsGDiP1Who3KgFSJRHXcDyJp1rAAx-iEYz0YNRg>
    <xmx:prAZayQa7-tmRPhvvE37XLS0Owh_aC_ZiMzYI7SWYfT9_95zyXC0SA>
    <xmx:prAZaw2P7Lyc73qpKpNgsyuKW01pPX2mG15twkIemKXX4RAdqn0hphsw>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 69BC9F60088; Wed,  9 Dec 2026 14:48:54 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: ARGbHQpDctHN
Date: Wed, 09 Dec 2026 14:48:34 -0500
From: "Chris Mason" <mason@kernel.org>
To: rostedt@goodmis.org, mhiramat@kernel.org,
 linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, jolsa@kernel.org, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org, catalin.marinas@arm.com, will@kernel.org,
 mark.rutland@arm.com, chenhuacai@kernel.org, kernel@xen0n.name,
 maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
 chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com,
 pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
 hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com,
 borntraeger@linux.ibm.com, svens@linux.ibm.com, tglx@kernel.org,
 mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org,
 hpa@zytor.com, arnd@arndb.de, linux-arm-kernel@lists.infradead.org,
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 linux-arch@vger.kernel.org
Message-Id: <20261208213303.15984-1-mason@kernel.org>
Subject: [PATCH v3 0/2] fprobe: Use unique IDs to tell fprobes apart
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi everyone,

This is v3 of the AI generated fix for fprobe_return(), which can call the wrong
fprobe's exit_handler, or a NULL pointer.

- Patch 1: the fix.
- Patch 2: removes asm/fprobe.h, because nothing uses it now.

AI generated tests reproduce the bug, and it's gone with patch 1.

Changes since v2:

- Patch 1: use one 64-bit header on all architectures.  On 32-bit, IDs never
  repeat any more, and no time that another tracer left looks like a header
  (Sashiko).
- Patch 1: leave fprobe_registered() as it is.  In v2, it searched the whole
  fprobe_table (Sashiko).
- Patch 2: new (Sashiko).

Changes since v1:

- Patch 1: give each registration a new ID.

v2: https://lore.kernel.org/all/20261207202447.15984-1-mason@kernel.org/
v1: https://lore.kernel.org/all/20261207012423.15984-1-mason@kernel.org/

This is on top of v7.4-rc6.

Chris Mason (2):
  fprobe: Use unique IDs to tell fprobes apart
  fprobe: Remove asm/fprobe.h

 arch/arm64/include/asm/Kbuild       |   1 -
 arch/loongarch/include/asm/fprobe.h |  12 ---
 arch/powerpc/include/asm/fprobe.h   |  12 ---
 arch/riscv/include/asm/Kbuild       |   1 -
 arch/s390/include/asm/fprobe.h      |  10 ---
 arch/x86/include/asm/Kbuild         |   1 -
 include/asm-generic/fprobe.h        |  46 -----------
 include/linux/fprobe.h              |   4 +
 kernel/trace/fprobe.c               | 116 +++++++++++-----------------
 9 files changed, 51 insertions(+), 152 deletions(-)
 delete mode 100644 arch/loongarch/include/asm/fprobe.h
 delete mode 100644 arch/powerpc/include/asm/fprobe.h
 delete mode 100644 arch/s390/include/asm/fprobe.h
 delete mode 100644 include/asm-generic/fprobe.h


base-commit: 55b53566aca7ffffa2b0447ffc02e6b1dabca634

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
