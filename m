Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EDC1606A681
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 11:13:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yK1gtaXe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jONrwEok
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K4Ir2oQan3dtJeEzniCvhO9MEiDJJDn4bx1c3Wlv/YY=; b=yK1gtaXeYRo3jqaFiCEMg34mfV
	lUgpW6z5MWsgprgq6vmS0IrZ/ZF7Zkb3Iva+kPBeJ9pwcif2u6u+fV4rptxkauZsIR0BbD181ePnA
	1YRfLS4Zf7z2FnACVd3SVyYFgBN6lURQzu3vge5UqRjpZmQPFamMMvfkwiJUySBHdPhIjyJl5Bv7I
	5ynJXhSPaYuiyTHGvrm/hJDvETorAhBPlnghKZmxEpQt2nYGwOGg12otOqFy9SK0I5pLQBwRDgCGD
	MVzCK55gfBPuytpY0fBxUBSaVZ/1+/dNGXsVO77ildQWKGfjuOYmjYLcluStgL6KZpu4fleojC8bv
	2yy0y3+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLnp-00000007WeT-01Xm;
	Tue, 01 Dec 2026 11:13:43 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLnl-00000007Wca-3GCa
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 11:13:38 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso1638314f8f.3
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 03:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796123615; x=1796728415; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kBfa8paNeBC24cqCtrlukq7uOrWMPUl0r1k2wqRDM8k=;
        b=jONrwEoklXaOEZSTDVuYkaFBADUHhLK2ATltlOBXdzig8dnZBk+kZ7+Jy2ZJfmZ4qi
         g4A94giI0LTxB+jmmTkq/1YBhcF+CuOdZIw8I04xAA/vcc2WFF+HTCWJZGbrE+OJifHV
         AYFRgirxZDiqlVDmA89NcFmCyJnZGefd1bWOQNtvrVLtwXMzTcJfdZ/Sfyhp/wmb8MgF
         FQ77jocNltYNgKReX0NKKfz3JHPULV7gPRkE/T3nawV4a0n1niRZpuve5epz7K3FIzLd
         bTU28X1shiSCmYUs9EuEcPOIgdYTEDLunQGjMM8ORFJQPAviKwO2iAP7ZIODQVe/fFYP
         AXdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123615; x=1796728415;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kBfa8paNeBC24cqCtrlukq7uOrWMPUl0r1k2wqRDM8k=;
        b=b73sVwlKdyX+POB8Uj7UnHlCU5285DiSj7vSJDIyCmcy3YvyMStWeYcReS1bIcSEnN
         lSFzvQvn3e6plvWBVYwtAlVuNItyRbmvJUCJI5OVDNIWIlNNh0k2zIj++P9U0jfb4YZW
         3s8A+EK8pavIk48Dtp1hmlX5FwKm9SSFB6D2DZXRXsyJ0vGiwxS/7oWLdIb8E19OMqmF
         6J9W/UCPF/woEMdKWqZp6HP2BsBjzWHvnh7WWxIekA/nOXLVu9XlqQ+70OEufsJwNpFk
         YvU6di3I9j/5WCdMxleY/07i9bP5d2te0famZx3IrTkU0SgJ8w6FV8ErKW3Qb3n5NLwz
         4QcA==
X-Forwarded-Encrypted: i=1; AL+hErF3x14NxwxR4rqNcI4scLiTtqEy12PkyDVdARyoEMsmYqB6+TLQIjPyylJ39gcER9eywfhk90b5Vtcjgw==@lists.infradead.org
X-Gm-Message-State: APuU4Z8XkgG2YNTZ5OetdaQ3tb5bMrblLzWkGqK827v1622E2K0Mb4t1
	NxnNNs1FvRf36tTtknS03e/zXlFM1irnlQQ7eWyxlP5ff/KxIXFO9CY3
X-Gm-Gg: AZFdTZcI0MObhkinw17kxk5RtbAbEqiajPQNgY5O6AsuZlvBkSKfVkduW0Rv18fvORn
	Mkx6RB4sG6gWu55WpOYhDibak649NIKWtTbBUQev4yydMdEQBBlfCnJQrqkP3RL4Opgf7YpSldF
	2RO9zVdhytNcH51ji743UuskkDia+bt5IRi787k4uHaLRtXgZ6pNOOMxs4GhW47EQ5vMSUoLfAv
	u9+ER493PnAwHc6zCwZHLYaNWLPBah0TIuAq2jb//9OARdNKwPxv+njRC6CvR2wopfQUtKwyEgZ
	T5idI6dWdOn/u4XhC12nsqJ15tz2LVQ/oZVt2/7fVtOG225qSc9uJ2jtAjURWEiO0NRvzre801B
	RhgsqDx7eXalHgyKYTM0hhDhHtnUSIWCDoUIjyZlZw0AB+8g5n830+01d1ZhQg1bmezoe/MGPDu
	6oT+6YqcsqMeKG8kadQODgm+9HTaWs25PlT1jrLSNvvzhfylYWmGOKpqvqb/XNfx7QOkVB219Wq
	Fn0qpAQ62Hb+iIY4Q/VpSgXddDWy0Ic6DpELnlMkWyuChT/hlt1ceI4Zp1p11RX07UImJIPlkCQ
	s0skyc7GBi0Ay35Iv+ssuPJfHi8Niki95uVXyW0ENQtAGvrk3eSRpLv6j5QvwbdA
X-Received: by 2002:a05:600c:6749:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bb8881c3b3mr666940575e9.11.1796123615226;
        Tue, 01 Dec 2026 03:13:35 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1584104195e9.14.2026.12.01.03.13.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:13:34 -0800 (PST)
Date: Tue, 1 Dec 2026 11:13:33 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 live-patching@vger.kernel.org, linux-arch@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-riscv@lists.infradead.org, bpf@vger.kernel.org, rostedt@goodmis.org,
 mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org,
 tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org,
 catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com,
 mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org,
 palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org,
 kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Message-ID: <20261201111333.2bc36726@pumpkin>
In-Reply-To: <20261201042201.3199928-1-song@kernel.org>
References: <20261201042201.3199928-1-song@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_031337_815469_AB9326B1 
X-CRM114-Status: UNSURE (   8.48  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-2.3 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 20:21:39 -0800
Song Liu <song@kernel.org> wrote:

> Since commit 45959ee7aa64 ("ftrace: Do not function trace inlined
> functions"), every function marked inline is also notrace. When the
> compiler does not inline such a function, the out-of-line copy cannot
> be traced with ftrace, cannot be a BPF fentry/fexit target, and cannot
> be livepatched. 

That seems entirely reasonable to me.
Anything marked inline is really expected to be inlined (even if the
compiler decides otherwise).

David

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
