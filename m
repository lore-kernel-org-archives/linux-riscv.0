Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D3E606A31C
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 20:18:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SFhxPORA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UgNeA6mJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MQzYRZORjBKWj3TPFp3ECvEnfoZnj55KeDMEq2g83V4=; b=SFhxPORAFpUVU5dtDsRrJGq63o
	1gJFw+znI5OSSr5brZKUiiU6J/gtn+hkEE0tW3y2QXOxch6kQS6xd+UvpXs5nT/HDrg7dhrz1KfJ6
	92ZmPHftKxiNmW4lj/SSxzb2gMJzTJk6zxqonqtqfAemI07vMXEHCFJoLYoq+iYgZd3rsbHGbQa3x
	sb5oGPTnqk3LKX6mf+5iw6K8EsvyW/crs6G8hVA2cHGTCJQxBblIX43AaPARLCMgTuIDA/NWDam6C
	4jSXkYZKztG5ZK+rHff3GpIDiAYK2yBQ4BAsCP/oKqTkprCPoQ+2FFzogPshnvLQU2C2BEUjGVSho
	+K4R/IFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafAN-00000007ChG-3Uw5;
	Mon, 07 Dec 2026 20:18:31 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafAL-00000007Cgt-3MZx
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 20:18:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 40B0662444;
	Mon,  7 Dec 2026 20:18:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBA881F00936;
	Mon,  7 Dec 2026 20:18:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674709;
	bh=LF78wO7fuuPfe4nA0P1ocOu/NKKf17nInjJb7mzB6aY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UgNeA6mJH6foqyukebAZZI+fv1q+virAeovQeglTr90QaALdBZ1O9Q9l3cNPsXo51
	 b8hefdWlntoqm0YLxfUWnSL3Aq9WyKR5rOz2K+h1FC9ib8bKNDlfDMNl+WB8PEi0uC
	 Hzi83V+7yeYkzVFbCaTq+t1To4961rV12WlH5aJi6YvAya645Saq440Daq0AB0ls2k
	 IV4V6DxW5o2ZGIfidDSm3uPkZMoJAWI/EM3sQwc4yiYtmZxWV07klT20goOiE/JGry
	 XurfoQB4Z350bw26Y7SsyaTAzWrir5aYr5A5B3tEEZlLeb0YmKb6KS2sxYdMjW0NI9
	 mhHyLoNtXgqGA==
Date: Mon, 7 Dec 2026 14:18:27 -0600
From: Rob Herring <robh@kernel.org>
To: Drew Fustini <fustini@kernel.org>
Cc: "GUO Ren (XuanTie)" <guoren@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Inochi Amaoto <inochiama@outlook.com>,
	Inochi Amaoto <inochiama@gmail.com>,
	Samuel Holland <samuel.holland@sifive.com>,
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
	Chen Wang <chen.wang@linux.dev>, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-csky@vger.kernel.org
Subject: Re: [PATCH 2/3] dt-bindings: interrupt-controller: Add
 csky,c900-aclint-sswi compatible
Message-ID: <20261207201827.GA3027345-robh@kernel.org>
References: <20261129-sswi-v1-0-003d9b8b9588@kernel.org>
 <20261129-sswi-v1-2-003d9b8b9588@kernel.org>
 <aw0W2Zi9XcDYZ4MP@thelio>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <aw0W2Zi9XcDYZ4MP@thelio>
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 10:25:29PM -0800, Drew Fustini wrote:
> On Sun, Nov 29, 2026 at 03:25:21AM +0000, GUO Ren (XuanTie) wrote:
> > Add the "csky,c900-aclint-sswi" compatible for the XuanTie C9XX SSWI
> > device. The "thead,c900-aclint-sswi" compatible is deprecated.
> 
> The commit message does not say why the thead compatible is deprecated.
> It seems a bit unusual to change the compatible that upstream dts is
> already using.

I am waiting for that answer. Generally changing compatibles is not 
acceptible.

Rob

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
