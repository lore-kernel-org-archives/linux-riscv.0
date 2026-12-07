Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 509E6606A31D
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 05:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HWtaa0AX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZdO2MSFX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YAB7o5OimJ688WE+DtEeVRUHfa2UfMLKT9Cnly+zI1Q=; b=HWtaa0AX8b5UcAbhiU8C3I9jeT
	b64QoCLt1gXOYem1UUfyFZy3O28bxkUNaWUwvwEuqyw/E6kqYMfaqygLLhn4yt4jhPFu1IlZiFhn4
	01bafVKuakaaaNub3Uag8tVygFzOJFy+Y5pN0DFiwsZyMjoqjN1zJy0YkzzBHBUz6DbNuREW2qsNm
	eQt3Y96XUjOCnIREVf3bw5mq0GsU6FqH98f6ibFGq9SdQDTJEP4Vf1UEg/b4GKTKhd6EuTR9pj6li
	UvgqPPkHgm38ntM/kIkCx2ZaMOCHeSCkwzCSzNquhzEXM4V0kmom61w8tP6uizqVuaFRBCAekikPw
	F3E5vUnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaRig-00000004g1v-3XMq;
	Mon, 07 Dec 2026 05:57:02 +0000
Received: from mail-dy2-x01.google.com ([2607:f8b0:4864:36::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaRie-00000004g15-2fOz
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 05:57:02 +0000
Received: by mail-dy2-x01.google.com with SMTP id 5a478bee46e88-38753d0732aso1183434eec.1
        for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 21:57:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796623019; x=1797227819; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r3Om99WPnv+WnuIXGrvksJo+mGG8iTt9jnOc5hiXqg0=;
        b=ZdO2MSFX+AiGLZfwIBpKMfuMgrQHmyDHI5ZOZEfx4nAUaPjxtwAZWW1GAP9c7kg2Hl
         zeWhke3N3VNK2nz6gztsVsLbE3j2oepTnlXJxpc7kCoikJbIk33L95w2Ua203EmXDJgA
         1XkFNirpmkarjRrdpn+SUONhenPMm6pBGMiRGgvJ4I+NkZQGT2QdCkaLz01IIS7VbO4D
         5n0ZZBXC/z0lPJH+1KmiseOUq6TnRgNd+6CtGoDVvi/t4wDG8k1T5NPZxTXK+fxY6oat
         zqF3QG4uZe4jD26AgX/bl3TDx5c+6JLypM88PrROorSGN4up/7fOSAlLywWrU7rsKLAR
         lwsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796623019; x=1797227819;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r3Om99WPnv+WnuIXGrvksJo+mGG8iTt9jnOc5hiXqg0=;
        b=CCyniLc12k0ltz2hesXEm6RguuleOc4pDAE5q4pH5J0okxeTgfQYeYxKZIPbLHQmv0
         mmGUaNb7yuzu0FY+Cyz5rknxMa+1YcMrdCO5kXLpq/oSoj2ue6stWMCjNFyzA+jeescH
         4RFTipDhNP60Qli/ldA3kg8aav3/C+wN8IYOO7UK98jY+dMZmIqTacGdCiGgbmtGSHYe
         dr3GgvTpO6DJsZdKAoRGjWrA/L5gW4A5D4k8vU2AIdbGU2+hrIPgWJCiG7W9k6XJRYpP
         57eYj1zA76KZIo31OePi81M11JgVj852QTXsbE8/FW7UY1GN1LuE7fCfNyC7owGZ4LKP
         ANUw==
X-Forwarded-Encrypted: i=1; AL+hErGJJfGXsCbOtDlx7bkcPl70j/L+dHC74R5wU+tQtTzog+6aW417MYsQ7wx+MskSe3vNwx6cYk9HyC2/Gg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEeFEQI7GjeQ3TY/H5dGviveU9pN4+JLbHL3tPDMhTKg6gkKNji
	0D9SCtWD0WyjTJygaVAIC4cec9fMDtfs4HrnL46ar3P6/FJllxPde4BpF6GVD6CtUBbFqg==
X-Gm-Gg: AZFdTZedQ7t6sOa43q7165NtwzbslCWYTjivu5CbGCaWK3T/8DtOVrGC3RrPYcvoKJz
	667XwbVmviJ78W09oiv7NgnDvx9i+RkMvJ/Z85d0q1Wv1dbchkHD3qiyK6ZAc7BMxKsBvFcQQWr
	khBehWVdJGjHAMoTpubigcONdA2P1PNpkvoWrzHOPIRV2ObMVjaO7YaPO93jql/UkwjScWnN4hz
	GpPuEIGc8dogY6Hs7uuClNUIsSp+fUf/fkKTODoF4QXtNMCSHBXU/izi3L0h6f2U5aBkxgbSztO
	NrLbmeVJVOn7zD/WSai8XE11vAuVvA43n3jtEVOyko1EC1rU5XFODRxd83LZaqw0tH4h6Me6YXj
	3sw75BSza5pZYtsgYuNgDV9t03tMcI20HUfcpM4q1XQY8bIBPUV2stg3nytvTb4chINabNp0ATT
	YkEejLMrSJg1ZCey/YB0IVg6o5RWN77TKHzUgIwrcCU2Ytd+vNce7tJbe/Zu7fL7eHyqa8SB5o7
	ZemXUYyf2JuMdSHMuOv0TLhyjC36/lXethoXnb/wgb8/ruEOEK2FNbXChAjFAod7VAnYAJRNMNN
	NBPDYrRyNaodRFe0OKJl/2oEMoezQmUFkj5ir/bM+yb8Gm311H+n4ERWAFwg6PsAI4XEcIwjWjK
	JEm1vNfc=
X-Received: by 2002:a05:7300:fb8a:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-387521455e9mr13495754eec.22.1796623019232;
        Sun, 06 Dec 2026 21:56:59 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm41814488eec.25.2026.12.06.21.56.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:56:58 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>,
	=?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] riscv: misaligned: Do not decode cm.push as c.fsdsp without Zcd
Date: Mon,  7 Dec 2026 05:56:52 +0000
Message-ID: <20261207055655.3554582-1-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_215700_680656_89024C7D 
X-CRM114-Status: GOOD (  13.47  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIG1pc2FsaWduZWQgc3RvcmUgZW11bGF0aW9uIGRlY29kZXMgdGhlIGMuZnNkc3AgZW5jb2Rp
bmcgd2l0aG91dApjaGVja2luZyBmb3IgWmNkLiBaY21wIHJldXNlcyB0aGF0IGVuY29kaW5nLCBz
byBvbiBhIGhhcnQgd2l0aCBaY21wIGEKY20ucHVzaCB3aXRoIGEgbWlzYWxpZ25lZCBzcCBpcyBl
bXVsYXRlZCBhcyBjLmZzZHNwOiBlaWdodCBieXRlcyBvZiBmMTYKYXJlIHN0b3JlZCBpbnN0ZWFk
IG9mIHRoZSByZWdpc3RlciBsaXN0LCBzcCBpcyBub3QgYWRqdXN0ZWQsIGFuZCB0aGUKdGFzayBj
b250aW51ZXMgd2l0aG91dCBhIHNpZ25hbC4gUGF0Y2ggMSBhY2NlcHRzIHRoZSBlbmNvZGluZyBh
cyBjLmZzZHNwCm9ubHkgd2hlbiBaY2QgaXMgcHJlc2VudC4gUGF0Y2ggMiBhZGRzIHRoZSByZXBy
b2R1Y2VyIGFzIGEgc2VsZnRlc3QuCgpDaGFuZ2VzIGluIHYyOgotIEFkZCB0aGUgc2VsZnRlc3Qg
KENsw6ltZW50KQotIFJlYmFzZSBvbiB2Ny40LXJjNiwgcGF0Y2ggMSBpcyB1bmNoYW5nZWQKLSBE
cm9wIHRoZSBBc3Npc3RlZC1ieSBsaW5lLCBzZWUgdGhlIG5vdGUgYXQgdGhlIGVuZAoKdjE6IGh0
dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC8yMDI2MTIwMzA1MzMxNy4yNDkyNy0xLXlvdXppaDI3
QGdtYWlsLmNvbS8KClRlc3Rpbmcgd2FzIGRvbmUgb24gU3Bpa2UgKHJ2NjRpbWFmZF96aWNzcl96
aWZlbmNlaV96aWNudHJfemlocG1femNhX3pjbXAsCm5vIEMgb3IgWmNkKSB3aXRoIE9wZW5TQkkg
bWFzdGVyLCBhbmQgdjcuNC1yYzYgYnVpbHQgd2l0aApSSVNDVl9JU0FfQz1uIGFuZCBSSVNDVl9T
QklfRldGVF9ERUxFR0FURV9NSVNBTElHTkVEPXksIHNvIHRoYXQgdGhlCmtlcm5lbCBlbXVsYXRl
cyBtaXNhbGlnbmVkIHN0b3Jlcy4gQSBsaWJjIGJ1aWx0IHdpdGggQyBkb2VzIG5vdCBydW4gb24K
dGhpcyBoYXJ0LCBzbyB0aGUgc2VsZnRlc3Qgd2FzIGJ1aWx0IHdpdGggbm9saWJjIGFuZCAtbWFy
Y2g9cnY2NGltYWZkOgoKICB2Ny40LXJjNjogICAgICAgICAgICBub3Qgb2sgMSBtaXNhbGlnbmVk
IGNtLnB1c2ggKHNwIHVuY2hhbmdlZCwgcmEgbm90IHN0b3JlZCkKICB2Ny40LXJjNiArIHBhdGNo
IDE6ICBvayAxIG1pc2FsaWduZWQgY20ucHVzaDogU0lHQlVTCgpXaXRoIFppY2Nsc20sIHdoZXJl
IHRoZSBoYXJ0IGhhbmRsZXMgdGhlIG1pc2FsaWduZWQgc3RvcmUgaXRzZWxmLCB0aGUKdGVzdCBw
YXNzZXMgd2l0aCAicmEgcHVzaGVkIi4gSXQgaXMgc2tpcHBlZCBvbiBhIGhhcnQgd2l0aCBDICha
Y2QpIGFuZApvbiBhIGhhcnQgd2l0aG91dCBaY21wLiBOb3QgdGVzdGVkIG9uIGhhcmR3YXJlLgoK
VGhlIHBhdGNoZXMgYW5kIHRoZSB0ZXN0aW5nIGFib3ZlIHdlcmUgZG9uZSB3aXRoIHRoZSBoZWxw
IG9mIGFuIEFJCmNvZGluZyBhc3Npc3RhbnQgKENsYXVkZSwgY2xhdWRlLW9wdXMtNS01KS4KClpp
aHVpIEd1byAoMik6CiAgcmlzY3Y6IG1pc2FsaWduZWQ6IERvIG5vdCBkZWNvZGUgY20ucHVzaCBh
cyBjLmZzZHNwIHdpdGhvdXQgWmNkCiAgc2VsZnRlc3RzOiByaXNjdjogQWRkIGEgdGVzdCBmb3Ig
bWlzYWxpZ25lZCBjbS5wdXNoCgogYXJjaC9yaXNjdi9rZXJuZWwvdHJhcHNfbWlzYWxpZ25lZC5j
ICAgICAgICAgIHwgICA0ICstCiB0b29scy90ZXN0aW5nL3NlbGZ0ZXN0cy9yaXNjdi9NYWtlZmls
ZSAgICAgICAgfCAgIDIgKy0KIC4uLi9zZWxmdGVzdHMvcmlzY3YvbWlzYWxpZ25lZC8uZ2l0aWdu
b3JlICAgICB8ICAgMSArCiAuLi4vc2VsZnRlc3RzL3Jpc2N2L21pc2FsaWduZWQvTWFrZWZpbGUg
ICAgICAgfCAgMTAgKysKIC4uLi9zZWxmdGVzdHMvcmlzY3YvbWlzYWxpZ25lZC9jbV9wdXNoLmMg
ICAgICB8IDEwNyArKysrKysrKysrKysrKysrKysKIDUgZmlsZXMgY2hhbmdlZCwgMTIyIGluc2Vy
dGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCiBjcmVhdGUgbW9kZSAxMDA2NDQgdG9vbHMvdGVzdGlu
Zy9zZWxmdGVzdHMvcmlzY3YvbWlzYWxpZ25lZC8uZ2l0aWdub3JlCiBjcmVhdGUgbW9kZSAxMDA2
NDQgdG9vbHMvdGVzdGluZy9zZWxmdGVzdHMvcmlzY3YvbWlzYWxpZ25lZC9NYWtlZmlsZQogY3Jl
YXRlIG1vZGUgMTAwNjQ0IHRvb2xzL3Rlc3Rpbmcvc2VsZnRlc3RzL3Jpc2N2L21pc2FsaWduZWQv
Y21fcHVzaC5jCgoKYmFzZS1jb21taXQ6IDI5MmFjOWI2OTNmYTBjY2I1NDFhYmI1NGM2MGE4NTA3
NTA3Y2UzNjQKLS0gCjIuNDMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5p
bmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8v
bGludXgtcmlzY3YK
