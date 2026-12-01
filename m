Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14883606A320
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 18:11:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tOV2tlJM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=pt0gDB5Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5BG9ut+tiGvGNh5YM+so9OBJg6nLK6h7XQhArXxNHAw=; b=tOV2tlJMSYE9TZ05livI7JvdeN
	l97gAmqUYgYb+AmaHT/QGKx1scZxAxZEZe6kT6ri/T8oT4jX9zjsiPNm6taLJou/AbjtU3iHx3+/4
	OEBbe08kH4Mxm+3pD+pkASJC+lNmGrIXK4XLRAAdXo90GKGggrGnaDZNZOuZjM6GOIyn3GC7rOnsQ
	sIqNUsDjsjWwUI9sf2xUu+DofE5iBw8bnykl561cEa4tHf9rqoHq2kTFRKxf57QK+9MlbwDeHK8fE
	gpzPotqPf2KWrO/ntWV6wpE2v4vG8eNOT2nVJVAK4XejP/J9uyDOfg6DN+N5OtFWADhfrpCW3j8bZ
	+Yxb6/Sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSK8-000000092Ip-0gUt;
	Tue, 01 Dec 2026 18:11:28 +0000
Received: from retz.cirad.fr ([194.199.235.221])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSK5-000000092HC-2McD
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 18:11:26 +0000
Received: from retz.cirad.fr (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTPS id F14F020D1759;
	Tue,  1 Dec 2026 19:11:23 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTP id D2F0F20D1749;
	Tue,  1 Dec 2026 19:11:23 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.10.3 retz.cirad.fr D2F0F20D1749
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirad.fr;
	s=573E3878-7916-11F1-BF4B-F68474317960; t=1796148683;
	bh=VOgBdeYGvFd2x02PXAylmydMXQ78dguMxEwbCxyVEOE=;
	h=From:To:Date:Message-ID:MIME-Version;
	b=pt0gDB5YGvLM35Y4jiuosr3CGZ3Mv20RcjBuzwXINQb/7DLSmtz804Wr2Btw9jvQ7
	 RNOOSSHrO101U4gLFN7Hornh+v/XbaZBICykfKLfkyZEsJhXcQPYFWSBTd6zs4OoVq
	 kfDZauR14gUqcJCUV0EuLJHDv98yJYPa3Vi+DQOP1WmEs4K7JGRYEChtoO6AsaOUcv
	 Ix/MmyN8vTKKZuiqCMczEPPP+EF4PIwu7g/zPyxc5CGMnon6o+0gTBH1BOLE6ciMex
	 ccl44xJEpUNxXBDP2Rjh6nms8BH/yAR/sHtoGit5ZdgjXNnJ3+P5zsDP9ek42rPuZ8
	 TFpKnTQwgZ3+g==
X-Virus-Scanned: amavis at retz.cirad.fr
Received: from retz.cirad.fr ([127.0.0.1])
 by localhost (retz.cirad.fr [127.0.0.1]) (amavis, port 10026) with ESMTP
 id tiW2L91zdQnh; Tue,  1 Dec 2026 19:11:23 +0100 (CET)
Received: from localhost.localdomain (78-196-243-100.subs.proxad.net [78.196.243.100])
	by retz.cirad.fr (Postfix) with ESMTPSA id 13CEF20D17E0;
	Tue,  1 Dec 2026 19:11:23 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>
To: Yixun Lan <dlan@kernel.org>
Subject: Re: [PATCH RESEND v2 0/8] mmc: spacemit: Improve clock and tuning logic
Date: Tue,  1 Dec 2026 19:10:47 +0100
Message-ID: <20261201181104.1436476-5-frederic.mahe@cirad.fr>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_101125_753531_B74955FB 
X-CRM114-Status: UNSURE (   5.04  )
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
Cc: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>, linux-kernel@vger.kernel.org, linux-mmc@vger.kernel.org, Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>, Long Wan <long.wan@linux.spacemit.com>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, Iker Pedrosa <ikerpedrosam@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgWWl4dW4sCgpUZXN0ZWQgdjIgKG9uIHRvcCBvZiB0aGUgdHggZGVsYXkgdjIgc2VyaWVzKSBv
biBhIEJhbmFuYSBQaSBCUEktRjMsCnY3LjQtcmM1OiBubyByZWdyZXNzaW9uLiBUaGUgZU1NQyBy
dW5zIGluIEhTNDAwIGVuaGFuY2VkIHN0cm9iZSAoMSBHaUIKZGlyZWN0IHJlYWQgYXQgMjAwIE1C
L3MsIDguN2sgSU9QUyA0ayByYW5kb20pLCB0aGUgU0QgY2FyZCBpbiBoaWdoCnNwZWVkIGF0IDE1
LjYgTUIvcywgYW5kIDUgdW5iaW5kL2JpbmQgY3ljbGVzIG9mIHRoZSBTRCBjb250cm9sbGVyIGFy
ZQpjbGVhbi4gVGhlIHR1bmluZyBwYXRocyBhcmUgbm90IGV4ZXJjaXNlZCBvbiB0aGlzIGJvYXJk
IChIUzQwMEVTIG5lZWRzCm5vIHR1bmluZywgYW5kIHRoZSBTRCBjYXJkIHN0YXlzIGF0IDMuMyBW
KS4gVz0xIGJ1aWxkIGlzIGNsZWFuLgpUZXN0aW5nIGRvbmUgd2l0aCB0aGUgaGVscCBvZiBDbGF1
ZGUgKEFJIGFzc2lzdGFudCkuCgpUZXN0ZWQtYnk6IEZyw6lkw6lyaWMgTWFow6kgPGZyZWRlcmlj
Lm1haGVAY2lyYWQuZnI+ICMgQlBJLUYzCgpGcsOpZMOpcmljCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGlu
dXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
