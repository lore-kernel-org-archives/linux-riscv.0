Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBD5606A334
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 04:25:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gsBIw/1X;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=il2v845L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:References:Mime-Version:Subject:From:
	In-Reply-To:Message-Id:Cc:To:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZkFv2Zlm4pR6Nx/ZhgoIUgES95IFqM3aypz7KxzImn8=; b=gsBIw/1Xelj8fDBT/WCRKg9ASL
	I1/tZnvZ7NC+nKCPrBYmPPErorqnmv6UqLLPkZkEkk/G/IiQMMXtBUup10wW0ThgC+HqQC9X3qsTM
	2Sor1JPxVlCgsLihiKUyRIh3W82MdZVgTpXcXUqhf4iHNnHJWwhlAanPIW8a77yxrxPYpDhq9dBJ3
	nw78oc9L7ZOgcfsrEDO1mp0Wqg5rfiLoxGbYaKbaPBDksG8lM2n93fL8QRKDDAIReDQMEV4bQtwV6
	UJWsUfZhWG0MXbEVXYx3/YvFbjGn0dPUhuiS0Fktwx1auv3zz6sfuBrNnq7enWPr3LyyC3Pf0jUQi
	D7hxrYbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZKqn-0000000Gcdx-1sA8;
	Fri, 04 Dec 2026 04:24:49 +0000
Received: from lf-1-18.ptr.blmpb.com ([103.149.242.18])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZKqf-0000000Gcbv-0ZJI
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 04:24:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=deepcomputing-io.20200927.dkim.feishu.cn; t=1796358209;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=w8crNqIRKtvoENmIsPMHyz3Ar6l9h6sDiBjjG5W6cqQ=;
 b=il2v845LpjUcDHkrJ0fRuXf+IPiNNSjT617KHxl9xcDp1OMU7K81Uy3UhtxA6FeOuCNQBo
 mxTav+ljfEA6VH+iiPYOG2d3ROS3FUVVLCmrJ2ReqvcDtGDuRqXdWCZkPThERgzKtQXgiq
 fSO4HX6Qu5YvUGRHpU5MC+lqObKnDJpCfKIxLeaslo/Xo0NiMkpT7RjO3lUpm55XfDhKvc
 EDsvxFmT6onEBBfnF0+ZKlO+L6rEgCey++/282enUiR1jPUbw7ba+wS8vSbxD2YCK93uhq
 dp0PbwGSwZFCR2DcHfq44/HTZV++ROA+1i4dC6h/KvW1hKRMzwCAS6ALdEo1YQ==
Date: Fri,  4 Dec 2026 12:23:18 +0800
X-Lms-Return-Path: <lba+26b12403f+25bd3f+lists.infradead.org+yang.wang@deepcomputing.io>
Received: from ubuntu.. ([218.17.141.187]) by smtp.feishu.cn with ESMTPS; Fri, 04 Dec 2026 12:23:26 +0800
X-Mailer: git-send-email 2.43.0
To: "Troy Mitchell" <troy.mitchell@linux.spacemit.com>
Cc: "Yixun Lan" <dlan@kernel.org>, "Benson Leung" <bleung@chromium.org>, 
	"Tzung-Bi Shih" <tzungbi@kernel.org>, 
	"Guenter Roeck" <groeck@chromium.org>, "Rob Herring" <robh@kernel.org>, 
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>, 
	"Conor Dooley" <conor+dt@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, 
	"Palmer Dabbelt" <palmer@dabbelt.com>, 
	"Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, 
	"Sandie Cao" <sandie.cao@deepcomputing.io>, <devicetree@vger.kernel.org>, 
	<chrome-platform@lists.linux.dev>, <linux-riscv@lists.infradead.org>, 
	<spacemit@lists.linux.dev>, <linux-kernel@vger.kernel.org>
Message-Id: <20261204042318.2985551-1-yang.wang@deepcomputing.io>
In-Reply-To: <DN8EMGRBM0PU.1S1QH1UEKO0O7@linux.spacemit.com>
From: "Wang Yang" <yang.wang@deepcomputing.io>
Subject: Re: [PATCH 2/9] dt-bindings: embedded-controller: Add SpacemiT K3 EC window
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261118085742.1817536-1-yang.wang@deepcomputing.io>
  <20261118085742.1817536-3-yang.wang@deepcomputing.io>
  <DN8EMGRBM0PU.1S1QH1UEKO0O7@linux.spacemit.com>
X-Original-From: Wang Yang <yang.wang@deepcomputing.io>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_202443_114433_7217E17E 
X-CRM114-Status: UNSURE (   3.49  )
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

Hi Troy,



Thank you for catching the binding order and for asking about

savedefconfig. In v2, patch 5 adds the EC binding before patch 6

references it from the controller binding. I also used savedefconfig to

order the five entries in patch 13 and checked that the resulting

.config was byte-identical.



I have posted v2 and would appreciate your review.



https://lore.kernel.org/all/20261204042112.2985112-1-yang.wang@deepcomputing.=

io/



Best regards,

Wang Yang

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
