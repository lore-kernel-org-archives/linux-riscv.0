Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 218A3606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 23:13:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=07XT1I3a;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFQDjrKM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JMpRoJ6Dyq8iw8dKNzUlpWtF4SEx6Q1G1Z4I70lj4qw=; b=07XT1I3aAtFmtMLmTXNPy2QQNr
	AvTo94lO6+RN3XefoFNogYEDleEwT8sKQocQwjnM9Tsh0m7gblhrZojceFnMzMyseCbHsHbwj2hbu
	GWv4EsCA+UFk7ZZF+nnqv/0chkkEe+3hIu1sOTP8cOJvaWxH6qS4eUPsWZX8jGYEFbGJuFQkwTTVL
	3/4Ggc9zD8uimnVQkrb2aiHFpndF6UrGTW7dDzs0QebSCHYicIwsmo7ITAUk805CqfncFDfTTqwrb
	7J61Z+e3oFuIqrOP5qmlmiDj7HdGTVH6DjizKomHe/aDZHUEH+mIgI/2QgI8pnRS0LFW2hz3SdA10
	9kQc0cxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYX2X-00000009csQ-3r0N;
	Tue, 01 Dec 2026 23:13:37 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYX2X-00000009crt-0M6U
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 23:13:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 40D8361F15;
	Tue,  1 Dec 2026 23:13:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFD101F00893;
	Tue,  1 Dec 2026 23:13:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796166816;
	bh=Jyk+NNx43NGTaAjIQofXoAlqCixqtuzUEp0pNu1JB3Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OFQDjrKM6X7aumwGnX3Sk6H7DOwJRcOxmU9p05TrqLyMdY5f520e7OExcwe7OzklD
	 lJO+5fU/5WapR6eQZMdIJfTbmGv9VXh9hM2NoGgg5A9kLYKiOYgMvRdJvt/5a/z/i+
	 X0QBsjeAvvCTO98hU0qSVLo6ycFIwIe+FW1+cdhZ9mPG5g6BrM8URQut5zoJ0RFvXL
	 VbYsEEAWqimBajliugsTa7tQmegZ8tq8nXFk6gcrOy0TsTo/Rt1tqGgSPBxJyFmt+E
	 be37GnCXzR8+7YU6NHiKfPllfjw9wzNJYCVS4aByeUXXN0jXDS/4uQwizr12lqO9Cd
	 tK2I7A4uMZHlg==
Date: Tue, 1 Dec 2026 17:13:33 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Han Gao <gaohan@iscas.ac.cn>
Subject: Re: [PATCH v4 02/13] dt-bindings: mailbox: add Zhihe A210 AP to E902
 mailbox
Message-ID: <179616681320.518235.8303667816665137565.robh@kernel.org>
References: <20261121-a210-scmi-v4-0-4a795a0a9fc9@iscas.ac.cn>
 <20261121-a210-scmi-v4-2-4a795a0a9fc9@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261121-a210-scmi-v4-2-4a795a0a9fc9@iscas.ac.cn>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: Drew Fustini <fustini@kernel.org>, Radu Rendec <radu@rendec.net>, Yao Zi <me@ziyao.cc>, Daniel Lezcano <daniel.lezcano@kernel.org>, Jiaxun Yang <jiaxun.yang@flygoat.com>, Vivian Wang <wangruikang@iscas.ac.cn>, linux-riscv@lists.infradead.org, Jiri Slaby <jirislaby@kernel.org>, Inochi Amaoto <inochiama@gmail.com>, Alexandre Ghiti <alex@ghiti.fr>, Anup Patel <anup@brainfault.org>, Jassi Brar <jassisinghbrar@gmail.com>, Zhiguo Zhu <zhiguo.zhu@linux.alibaba.com>, linux-serial@vger.kernel.org, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, Albert Ou <aou@eecs.berkeley.edu>, Paul Walmsley <paul.walmsley@sifive.com>, Michal Simek <michal.simek@amd.com>, Paul Walmsley <pjw@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-kernel@vger.kernel.org, Samuel Holland <samuel.holland@sifive.com>, Palmer Dabbelt <palmer@dabbelt.com>, Thomas Gleixner <tglx@kernel.org>, Han Gao <rabenda.cn@gmail.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 21 Nov 2026 03:15:48 +0800, Han Gao wrote:
> The Zhihe A210 has an E902 management core next to its application
> processors. Each side owns a mailbox block and rings the other side by
> writing to its slice of the other side's mailbox.
> 
> The application processors ring E902 through their slice of the E902
> mailbox. E902 rings back through the application processor mailbox and
> writes INFO0 or INFO1 there to say which of its two doorbells it rang.
> The doorbells carry no data, and clients such as SCMI keep their
> messages in shared memory.
> 
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> ---
>  .../bindings/mailbox/zhihe,a210-ap-mailbox.yaml    | 67 ++++++++++++++++++++++
>  1 file changed, 67 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
