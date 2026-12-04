Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5088E606A32C
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 04:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l1hkDhEm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=oBSHfCPt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:References:Message-Id:Subject:Date:Cc:
	In-Reply-To:Mime-Version:From:To:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mM1XLQRZQVGGgcywpOwekFgmRCGbrAY/gUM+8wOsCPg=; b=l1hkDhEm9GLYvOlzBdHjo/Jn/0
	KhbCpshR8Fbaa2P04vg3HTUikJD7udN7DLlJOLHTRIlT2SBjnt2b3Vsu/8RGHAab8YegZqpUJdNT0
	+anYKgi9zqr/I+qyU/7FvflqvXMa5puakYW2ajitJM62vDQEAbxMKhEtN0JNUkVqLHUgTgW+YoZjc
	2yXZYWDtrrB4++21j7IuoP7I+lPLCiiz9qYs15dNuu9k7bLh4wzYlASR+QjDoQsx0i4X/KxyzH+u1
	OhLok2ZGXSDuMbogmMaSKJhNChaIuLPu8aYtNKsMS1KV8XjJaud5czvn03CvmuPqq/QsZbNE6Xb4l
	FM2W6swA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZKpc-0000000GcMt-0m5R;
	Fri, 04 Dec 2026 04:23:36 +0000
Received: from va-2-35.ptr.blmpb.com ([209.127.231.35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZKpQ-0000000GcIR-2VZW
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 04:23:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=deepcomputing-io.20200927.dkim.feishu.cn; t=1796358199;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=RdN4gsDPczkyLyEBX4H+t97/jwoWA4reUQ//bxuzQzI=;
 b=oBSHfCPtXoUbNeP75pdPf1sMqnIK9swuE1hCsGb6LWacPqF897pvcwusB269xwwbqdePHF
 CB4IS9PGvsnaXoHVoPmZ+aioiLDufI1dYnm2CeQ2QM7lHYLh8qCEBU8f7O7xAKsX/IWFHW
 owfsPBzHt0S8zJohJZFBOn6a8RD8w1s2CbeUWhRVnOpy7sfI+vZdLHvdWlgVyDN2GY4VVT
 SskSZlfdw3bFTSfD/8fOXknfBt0pJGgSsTbX4hbe5kpPaSO2YubNdSqAE1wtYJdyr8+hAR
 YnB3gh+1O6mk5+tkSAatoGdARKYr4W91Umy4YicX+I1TwTvUBBzz2dV70HnqFA==
To: "Tzung-Bi Shih" <tzungbi@kernel.org>
From: "Wang Yang" <yang.wang@deepcomputing.io>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
In-Reply-To: <awlv4wDjNQ8nXYiH@google.com>
X-Original-From: Wang Yang <yang.wang@deepcomputing.io>
Received: from ubuntu.. ([218.17.141.187]) by smtp.feishu.cn with ESMTPS; Fri, 04 Dec 2026 12:23:17 +0800
X-Lms-Return-Path: <lba+26b124036+a3a141+lists.infradead.org+yang.wang@deepcomputing.io>
Cc: "Yixun Lan" <dlan@kernel.org>, "Benson Leung" <bleung@chromium.org>, 
	"Troy Mitchell" <troy.mitchell@linux.spacemit.com>, 
	"Guenter Roeck" <groeck@chromium.org>, "Rob Herring" <robh@kernel.org>, 
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>, 
	"Conor Dooley" <conor+dt@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, 
	"Palmer Dabbelt" <palmer@dabbelt.com>, 
	"Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, 
	"Sandie Cao" <sandie.cao@deepcomputing.io>, <devicetree@vger.kernel.org>, 
	<chrome-platform@lists.linux.dev>, <linux-riscv@lists.infradead.org>, 
	<spacemit@lists.linux.dev>, <linux-kernel@vger.kernel.org>
Date: Fri,  4 Dec 2026 12:23:10 +0800
X-Mailer: git-send-email 2.43.0
Subject: Re: [PATCH 5/9] platform/chrome: Add SpacemiT K3 eSPI EC transport
Message-Id: <20261204042310.2985518-1-yang.wang@deepcomputing.io>
References: <20261118085742.1817536-1-yang.wang@deepcomputing.io>
  <20261118085742.1817536-6-yang.wang@deepcomputing.io>
  <awlv4wDjNQ8nXYiH@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_202332_337206_F6CF46BE 
X-CRM114-Status: UNSURE (   3.24  )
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

Hi Tzung-Bi,



Thank you for suggesting that LPC and K3 share their protocol helpers.

In v2 they share response polling, protocol v2/v3 transfers and

readmem. The EC core requests the IRQ for both transports. Existing

transports keep their low-level default, and K3 uses the rising edge

from the board DT.



I have posted v2 and would appreciate your review.



https://lore.kernel.org/all/20261204042112.2985112-1-yang.wang@deepcomputing.=

io/



Best regards,

Wang Yang

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
