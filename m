Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B845606A31A
	for <linux-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 10:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rh6UlFZ3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ePYf7de3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=R6Bos+ieRgIhOMZrWbuwL0WsnadtkZsQDtpw4hPEsL0=; b=Rh6UlFZ3Z1VK0GvQ6ROu4RPhJV
	cjCtRkGEFjI7Z7SNJ6+1bZiuE3cbmrEMduJGd/l0ekUMfNRSn0XMqxFUlKODRZ3t33Dxr4REQ4AYB
	SXQoGzQAb6aEwejhzMzhxnUNF5kIs7SXQ1U8MJH5fd3+2Bc2o2KKHU94CRDE84T0ueLvX8PYsvcL/
	VfNHt7k2XloK0M1nQ6uLKRnIONMejc6DH+FGqHezfag9hZ9esB/pMWyB/FKnB8hESorv+LpydB2E/
	EpEQHA1RvAMwbbZ0sFC/2NUPN+/HlkesbNXwe1DD+r0eN+BUO7YFqGYfKx8XZGiCsF5sj6FnYhVxg
	TwDjhd3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwku-0000000ALbv-2G2R;
	Tue, 22 Dec 2026 10:06:04 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwku-0000000ALbp-1FO9
	for linux-riscv@lists.infradead.org;
	Tue, 22 Dec 2026 10:06:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3497061CF9;
	Tue, 22 Dec 2026 10:06:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3ABFD1F000D9;
	Tue, 22 Dec 2026 10:06:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797933962;
	bh=cudDhw5PYL6oTZi3RVe9i6HJ5+/NTlbH5Vnlowjmoew=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ePYf7de3Q7OR37nMKpR+rLRdqR6vRr+9HfQeVFl9vqwYw3W0FlvtwGolFw7S/+0ca
	 wKO/BTXs1zhpCg5hWSvMLYSUtvMQrrEem88McufvOm7t0pLYLx5LwIoaACM+dsqq2c
	 x0tlI+XD2zlabyDkqcmhebskynppSI0TlkKOwthKeA5X6099tLyljUn7wXsd8hyef7
	 +4xM/prEnyt1r13OUTCZde/tTJLyMc1h6M/JrzLDf+L/mXGPSSWaE5vMkHMr5JRe8d
	 IVwXMzu6e9lf60tS5fwBViXzpU84td1mna6VpNZBbtZQyQ5+ycSPf0un2uX3tvpsPp
	 EVXqFb4QBoVoQ==
Date: Tue, 22 Dec 2026 11:05:59 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Subject: Re: [PATCH 03/12] dt-bindings: mailbox: th1520: add definitions for
 channel ACK poll flags
Message-ID: <20261222-sloppy-satisfied-mussel-a17717@quoll>
References: <20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn>
 <20261214-mailbox-th1520-add-a210-v1-3-248d1d2eb083@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261214-mailbox-th1520-add-a210-v1-3-248d1d2eb083@iscas.ac.cn>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: Drew Fustini <fustini@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Rob Herring <robh@kernel.org>, Han Gao <gaohan@iscas.ac.cn>, Jassi Brar <jassisinghbrar@gmail.com>, linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, devicetree@vger.kernel.org, Palmer Dabbelt <palmer@dabbelt.com>, Guo Ren <guoren@kernel.org>, Michal Wilczynski <m.wilczynski@samsung.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, Fu Wei <wefu@redhat.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 02:31:15PM +0800, Icenowy Zheng wrote:
> Add definitions for the channel ACK polling behavior for both sides.
> 
> Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
> ---
>  include/dt-bindings/mailbox/thead,th1520-mbox.h | 17 +++++++++++++++++
>  1 file changed, 17 insertions(+)

That's not a separate patch. Where did you add cells=2? This is the same
change.

Best regards,
Krzysztof


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
