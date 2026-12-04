Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA97606A32D
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 04:25:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nNtGplfb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=kj6wHnL2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:Mime-Version:Message-Id:
	References:Subject:Date:From:Cc:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3PmyAeIwTokHycJYHmXe2hY2MzuOBBsj+W2t0GIKygo=; b=nNtGplfbQk1BQCPm8hthnlVP9E
	SOyLjbkmIanXfEroRLX/Y82szKfwhqIPsLjUhEAEj07NpqrKsyXatZeugF1BZlUAuJPkGEDtNBX63
	SFWpW+TcvJPoQVN0UHDbVbYse7k9qg4U7Ubmgn/IalBWsttye8ShM1yhsoPENxj9/WerH3RVieJG4
	bwYESVNeRBKp+dskvTXlUg3Z1hWtQ/AynqFoBnhYn0U6lL0x8phKE1GnH8VmSUcmDVHnFvOXwTm1k
	fbRqIex6fg5S5gadeCOLUzZwmPgp+KWvpVSdirLVJdVvpSdgOrRmiApyBNZRegmiojL7fgdXiVDY3
	I1CWajCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZKr0-0000000GchB-2H6l;
	Fri, 04 Dec 2026 04:25:02 +0000
Received: from lf-2-35.ptr.blmpb.com ([101.36.218.35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZKqr-0000000GceK-3EkQ
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 04:25:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=deepcomputing-io.20200927.dkim.feishu.cn; t=1796358218;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=IcBG7sVgix9Aew2bFhL+3y/psEMeasUxyjyNUDAijck=;
 b=kj6wHnL2IpUxzYfryly+audnnbl0KujIvChyFC7LkL21ycUHrxVauQMMTDELu6i7E78p5J
 fMmrGiNFPxXrlCio557uPfx43Ey9eyuosa1V3SfLE78aUQpl/sT2z2rGWK0nUZ6DtwfAvy
 W3eagwgCLBAVe6Q5R4lQtBMib2eRcBHrGTz0RUr9MebGdMGi9KpGCxswuScIw6kEMQaCTi
 TACDrNxMla4OOwjSWIuWUwGR98IhaWBqZueMvvN3au7qtFVDJjADi3GMZtOn/lx0Ugi9ff
 ew/Ryln0zmoizVc7xjnikrgb9w/dx4/M4LEUCe6hjmrXKioHi9sivPOpiziH9g==
Cc: "Aurelien Jarno" <aurelien@aurel32.net>, "Yixun Lan" <dlan@kernel.org>, 
	"Benson Leung" <bleung@chromium.org>, 
	"Troy Mitchell" <troy.mitchell@linux.spacemit.com>, 
	"Tzung-Bi Shih" <tzungbi@kernel.org>, 
	"Guenter Roeck" <groeck@chromium.org>, "Rob Herring" <robh@kernel.org>, 
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>, 
	"Conor Dooley" <conor+dt@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, 
	"Palmer Dabbelt" <palmer@dabbelt.com>, 
	"Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, 
	"Sandie Cao" <sandie.cao@deepcomputing.io>, <devicetree@vger.kernel.org>, 
	<chrome-platform@lists.linux.dev>, <linux-riscv@lists.infradead.org>, 
	<spacemit@lists.linux.dev>, <linux-kernel@vger.kernel.org>, 
	<linux-spi@vger.kernel.org>, <broonie@kernel.org>, 
	<yh_chung@aspeedtech.co>
From: "Wang Yang" <yang.wang@deepcomputing.io>
Date: Fri,  4 Dec 2026 12:23:28 +0800
X-Mailer: git-send-email 2.43.0
X-Lms-Return-Path: <lba+26b124048+b0a9a0+lists.infradead.org+yang.wang@deepcomputing.io>
Received: from ubuntu.. ([218.17.141.187]) by smtp.feishu.cn with ESMTPS; Fri, 04 Dec 2026 12:23:35 +0800
Subject: Re: [PATCH 1/9] dt-bindings: bus: Add SpacemiT K3 eSPI controller
References: <20261118085742.1817536-1-yang.wang@deepcomputing.io>
  <20261118085742.1817536-2-yang.wang@deepcomputing.io>
  <20261118-backdrop-scrap-1bee34e06336@spud> <av4iWQb33bya48G1@aurel32.net>
  <20261119090553.1886090-1-yang.wang@deepcomputing.io>
  <20261119-defy-stumbling-72b230220a49@spud>
  <20261119-celibacy-parole-87117f5578a9@spud>
Message-Id: <20261204042328.2985592-1-yang.wang@deepcomputing.io>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Original-From: Wang Yang <yang.wang@deepcomputing.io>
In-Reply-To: <20261119-celibacy-parole-87117f5578a9@spud>
To: "Conor Dooley" <conor@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_202458_848615_95844F13 
X-CRM114-Status: UNSURE (   3.21  )
X-CRM114-Notice: Please train this message.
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Conor and Aur=C3=A9lien,



Thank you for clarifying the terminology and for pointing me to the

Aspeed series. I reviewed it alongside the AMD host RFC. The Aspeed

work covers the BMC side. On K3 the host needs a CPU-mapped Peripheral

Channel window for EC commands and a way to recover the link. The v2

binding names the Intel eSPI protocol explicitly. I'd welcome your

thoughts on which host-side pieces could be shared.



I have posted v2 and would appreciate your review.



https://lore.kernel.org/all/20261204042112.2985112-1-yang.wang@deepcomputing.=

io/



Best regards,

Wang Yang

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
