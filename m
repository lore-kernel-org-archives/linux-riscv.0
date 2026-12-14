Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE4D6606A32C
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 18:25:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oL3P1L/B;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KlUFqZy7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:Cc:To:Message-Id
	:Date:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bNzueh+M79xfkLN2jiknQ9PqKpukYvQ8XWJ93zd3jqo=; b=oL3P1L/B9TTIBi6Qxb0ncMa/Xd
	mcIqNXXCdx7a6NLUl3oS1iOQbwSER8ttGv4kEnbDby/wacUyJkwda51f+AkwyIs/I5tOSQp39221w
	GmrY419cL7U0WRBxmAmZWmqXkIBGEtd/ORbyRhgH6OZAjpLmQKc9rTX8leat4GNQzHzOLBghDcGMZ
	6Pv3Crs4BNKgsZFJoRnO7JpTnxp2S1qgZmhIdjBbsXpLSc7sUGDHa89z2ITWGJ1JqkggP0fR+d05Y
	GD0rDZ7jc/eJHpA26P10cs+j2MgKzMCYLgNjM6GzaWvIN2MvOW9Z1yqJRkMVUvvWoVzoZaYVU/Mlp
	RM6OrX3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAjp-00000008W43-3njB;
	Mon, 14 Dec 2026 18:25:29 +0000
Received: from mail-pi2-x09.google.com ([2607:f8b0:4864:3a::9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAjn-00000008W3F-18bx
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 18:25:29 +0000
Received: by mail-pi2-x09.google.com with SMTP id 41be03b00d2f7-ce1a8a56f40so522869a12.1
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 10:25:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272726; x=1797877526; darn=lists.infradead.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xkK5wMHRUnfFfzC/P6wEl2cRs6QO/K5Y/OZ8Jsxtj4E=;
        b=KlUFqZy7FSYRbo5BwUwfNRuFBF6+FkpfMOHR/ydX3tH6V18zKpF84mhkmwmwylIpWl
         9mFC2KZmxyaV2EjjPaU/bjlGLp0DDlFRcDUfFvXji1vZyPxW5KiatLVknQtdIUQKr6Mk
         xtKurLvPLH+AqpMNO1Rc/zSrWvhQ+Iwa6kK45NiE6WpEEfRXxC+oqBNsnLTBPl1h5jMJ
         kiPm108yiUED1RB0L3RFISqXAi26GP5EATFi5XOC44fNeoL4CE7x6UimgoeSGbVfcfIY
         52XB6xS/f9M9kpNbNhjD4ws+YWEEKR0CguWe/9SHlT76LQmaAGAfxXf9ToPMlWnyoECg
         bM1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272726; x=1797877526;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xkK5wMHRUnfFfzC/P6wEl2cRs6QO/K5Y/OZ8Jsxtj4E=;
        b=eoG7sysUi1t9M7J8VJO9EXTs2fD3BOmVG+PefHH/2/xxxG3KaH3Qhbv8aMeQ+z+u5o
         dhfjS970h4VKPMeiyvJlKIk5/j9woOr4ta5bbgiknBxuOfLCN3DG0dYQejQv9v4W6Ser
         4BwjRFpLCJUULk+o/IjE4YlSC9K8LpMW2j1bePRXJNkRalsKwJLWUuxS2bjNqPNp7DEO
         u9vT5gKTG64rHoZ4yN7/rfCY337onXNsG9WcGCf5pSLG2c5lLoc2d1EJJfhd455UX8oA
         uTfq+yOPjysqGon/qbwRFSCVkTLBtFNd+0u0jcbPuiCnxSLTvZvGwk2LlxQZCJmYfOd2
         Hm2g==
X-Forwarded-Encrypted: i=1; AL+hErFD8qJ+QM7FFQX/H/yluckJaEyJPb1ShwbHlu4OnM08VbSOYnBdN0QAVPlp5J+mAjrdRqiPvCpgbHye+g==@lists.infradead.org
X-Gm-Message-State: APuU4Z8ZCrZpMJ6IB7Eme/gTFura/8ZhS/TCPBLeU2T3iV+Gh+pN4UZ0
	tyJXkuedfsg/u5CZC/tPlg0VLlz3NqNYhdw5r8CQwj3n9sH4DFb14n0a
X-Gm-Gg: AZFdTZcEqElnFKD6lKg+j2PEXKNd2R9hodyoXo2n8Tk6g2ovp1ISHtMbQNJwaIf21cl
	oGSFQccm2R5x7eezQtZvm+5abE/AO/m7kk1KUWe4SRrHFxOECYZGmZxtTDRfUChbB3qOxC03f6A
	VpKStVHJY0UskpUwzlYwU9XwJiOURA2fBFCHF5jag47YPVG/L4dZkWOI7E0Jw9T/bHpotPqUgqp
	HQsLA7kRM3N04dcVIouZ+whAkC5XN2YYv5DWe8LfML+TVoXikV5G54T2ehLYcFY07zALcp3gU5F
	cS1nDZj8zfX+YTj/H9YQIQ+OnKxcB+e4VoDdk61z54DuU6lFfDjnIrn85XKTdVRwJHJUg5Bt9Jj
	/MINSChV76f1CUoIORFSFuoqfgQEuLNjlnGSLZ/rNT5EEKsn3UPQp5HMMW1g0uLfwLX+xstsSu4
	7WGJkoysQxE3cxgkVdYalRKauOYEA95mZnIzHFDlX7IOJPd7NNHyKiRfkqsXlUkVtfExYLUzTF5
	EBHXMAc3S66TlbtaaxEev/PVs6PNXXf9wlBqDqxqLNbQzMyFRZAsG+Qq+PQvRHQMq0UJGWDxTgy
	SXwjjsqcheSizFUf8PJ9agQ537iU8EMlzfErOJrt6h+Zs45o9eMVWBztcLCdygSp4B/LYdh2tWN
	bE173gtNDM/KVg0c+eEaWP3j1FoPAcBZ6cyZhwhTRyXZ21foX1n+TiUW9GDxRAA==
X-Received: by 2002:a05:6a21:2d98:b0:3f9:9114:8048 with SMTP id adf61e73a8af0-42341815de5mr6873212637.43.1797272725864;
        Mon, 14 Dec 2026 10:25:25 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.25.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:25:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [RFC PATCH v2 34/43] mm/damon/lru_sort: Initialise the stub
 access pattern at boot
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:06 +1100
Message-Id: <179727156668.65.8932680672245043091.b4-reply@b4>
To: Eric Curtin <ericcurtin17@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Alexandre Ghiti <alex@ghiti.fr>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Ard Biesheuvel <ardb@kernel.org>, 
 bpf@vger.kernel.org, Catalin Marinas <catalin.marinas@arm.com>, 
 damon@lists.linux.dev, "David Hildenbrand (Arm)" <david@kernel.org>, 
 Eric Curtin <eric.curtin@docker.com>, 
 Greg Marsden <greg.marsden@oracle.com>, Guo Ren <guoren@kernel.org>, 
 Ivan Ivanov <ivan.ivanov@suse.com>, Kalesh Singh <kaleshsingh@google.com>, 
 linux-arm-kernel@lists.infradead.org, linux-csky@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-riscv@lists.infradead.org, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, 
 Miroslav Benes <mbenes@suse.cz>, Matthias Brugger <mbrugger@suse.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
 Ryan Roberts <ryan.roberts@arm.com>, SJ Park <sj@kernel.org>, 
 Vlastimil Babka <vbabka@suse.cz>, Will Deacon <will@kernel.org>
In-Reply-To: <20261201015240.1017259-35-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
 <20261201015240.1017259-35-ericcurtin17@gmail.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_102527_314093_3C910F9B 
X-CRM114-Status: UNSURE (   8.38  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Eric and Ryan,

On Tue, 01 Dec 2026 01:52:06 +0000 Eric Curtin wrote:

> Define the pattern with DEFINE_GLOBAL_PAGE_SIZE_VAR(), which keeps the
> plain initialiser for a fixed page size and otherwise fills it in once
> the page size is known at boot.

The DAMON change looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
