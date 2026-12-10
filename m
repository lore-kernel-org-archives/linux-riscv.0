Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1342D606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 23:02:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ukzbthd3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=no2gM2Rs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K5/Tzq8XHHgfnQyc/LOp5imC46EptjUe3Kwwc2yJzgA=; b=Ukzbthd3JbfIgVjryg/3tPd7ge
	PcqzcKQUQZW6iqq7gBed2VdbMPr12Zkl/uf/mlOIWQTNyWaJa2A5PJRBtMLNXPCSXEwqQ8OH4jwTC
	huADxJBxOfhM8el51IqNMvt1LqqOephsEi6AmcH8lGiWUUuvMt1i5bLKr0Lqi4PXjcR/MnJmeMf0d
	HlJFzbTc4Uq4ec8pvdq76ACAmd0tuwsDTYf1m6g3CxUSmPob1zJOaPdsuMjMrU8YXCrA8K1GQG1Zn
	SxV3Uepwo30THcwLnst3sTfF6IyNMl+TZj3szvq6gt9yOBfiE1pFVxmJrqzvFMZuijW7aHjOsuOdw
	2h5XYJ9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbn9i-0000000Gov2-2TUB;
	Thu, 10 Dec 2026 23:02:30 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbn9h-0000000Gouv-2Apk
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 23:02:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DA2ED60CC9
	for <linux-riscv@lists.infradead.org>; Thu, 10 Dec 2026 23:02:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FE6F1F00A10
	for <linux-riscv@lists.infradead.org>; Thu, 10 Dec 2026 23:02:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943748;
	bh=Q0JxYcis1QdY8xLCFrhYwtAmnq5fcVnQ1yVvfvDeN4A=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=no2gM2RsCniQGDUdSyDk4rBpS9fEn33yTkogWw2vNSc4sDgjEmo3A3C78euyxuTtt
	 gl+0XBwmND2UhXzj0NQMGFPbS1LVwIZdWp3XXv3IdsdnvgOhOl0at0MhQ830sk/jhN
	 4FLVsfVqZcKSXDWZMrMMmLS7YWxXNWwWJOuQtbjLDrxFKD8KKIMM5TXqh/MwAEv1GL
	 Bw+clligLlIEfTubSwG3T8ovNEu67I8rDw6ifZUvsmteOhR+atDkhIl/K+HwF0Evn9
	 qvnOcdo/gEt/lSNEm9jZSy2iJUrFVq5aOd8iM9uFSt4NvZ1BCCnZ97y31JnhcsmcTw
	 QOuaT6TZtBmwQ==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c39c3bb0d3so144136e87.2
        for <linux-riscv@lists.infradead.org>; Thu, 10 Dec 2026 15:02:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFeG9MfDJXiSO1k8dp01hmUIG/jkUOth+ShDiZ6+xZqE5XVMqGlS2TEncnFMt3+o7T/n/3gQGXnLQ5q9w==@lists.infradead.org
X-Gm-Message-State: AB4q+uHBg3TCMxmskuwx/HIyEiY+fLdcgZ0Am9u4h5vQDClpcwMplYpP
	PPhmDR3VUhQQdo67YtvHLdc/IATth0SElauhtwJ8ivKp8fcIb9aW4XOQaznj8wmGY/3lFIgzq9/
	JZrjKH1BlxYyOPbhRziFxl5DKRFg4Xtk=
X-Received: by 2002:a05:6512:32d4:b0:5c3:61c0:8f68 with SMTP id
 2adb3069b0e04-5c50552c983mr160426e87.34.1796943747385; Thu, 10 Dec 2026
 15:02:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209165355.3775544-6-conor@kernel.org>
In-Reply-To: <20261209165355.3775544-6-conor@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 00:02:14 +0100
X-Gmail-Original-Message-ID: <CAD++jLn0p+6w-x3jXxqP0MRYqsBcYRyKr5taywFS2OC1DMhzkg@mail.gmail.com>
X-Gm-Features: Aa3M54pqqnVeL1q76SBryZ_EY9CHu0-EFzJSuEo75hEx6YoJwtYTceAdAfIsHiw
Message-ID: <CAD++jLn0p+6w-x3jXxqP0MRYqsBcYRyKr5taywFS2OC1DMhzkg@mail.gmail.com>
Subject: Re: [PATCH v1 0/3] more mpfs-mssio pinctrl fixes
To: Conor Dooley <conor@kernel.org>
Cc: Conor Dooley <conor.dooley@microchip.com>, Jamie.Gibbons@microchip.com, 
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>, 
	Daire McNamara <daire.mcnamara@microchip.com>, linux-riscv@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQ29ub3IsCgpPbiBXZWQsIERlYyA5LCAyMDI2IGF0IDU6NTTigK9QTSBDb25vciBEb29sZXkg
PGNvbm9yQGtlcm5lbC5vcmc+IHdyb3RlOgoKPiBGcm9tOiBDb25vciBEb29sZXkgPGNvbm9yLmRv
b2xleUBtaWNyb2NoaXAuY29tPgo+Cj4gSGV5IExpbnVzLAo+Cj4gU29tZSBtb3JlIHRoaW5ncyB0
aGF0IHdlcmUgc3BvdHRlZCB3aGlsZSByZXZpZXdpbmcgdGhlIHUtYm9vdCBwb3J0IG9mCj4gdGhl
IGRyaXZlci4gT25seSBvbmUgb2YgdGhlbSBJIHRoaW5rIGhhcyBhbnkgcG90ZW50aWFsIGZvciBp
bXBhY3Qgb24KPiBhbnkgYWN0dWFsIHVzZXIgKHRoZSBhcnJheSBzaXplLCBhbHRob3VnaCBpdCdk
IHJlcXVpcmUgYSBub24tY29tcGxpYW50Cj4gZHQpLCBidXQgSSBkb24ndCB0aGluayBhbnkgb2Yg
dGhlc2UgaGF2ZSBhIHNpZ25pZmljYW50IHByaW9yaXR5LgoKUGF0Y2hlcyBhcHBsaWVkIQoKWW91
cnMsCkxpbnVzIFdhbGxlaWoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZy
YWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGlu
dXgtcmlzY3YK
