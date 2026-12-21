Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA03D606A681
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 15:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LMsBI8+p;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tkBbW9w/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jUQzy0v0r5Qw3i8fxO8clN8F1rF/X3ArwAjwy1mE4N8=; b=LMsBI8+pwIQobQ/kVhl0HrXw1P
	MAh0YS8FSSJOI4C0hbo67Co8Jlr5tPdU6vpTI4KtxrsXQTmWNHDxW6SD+SEptltQjj+eybMXe40rZ
	k/UKE3v9w2/dGUb99f/hT/gLNGPoK9nchp/8xgYwtEFhjtO93cSmdRjxJaWY246KFexshzrDlMzCm
	iTQ+ASKx/XL2jqgFMqUSmJ3lWd386IiXcERTbL2smeVU4NZGZveA0WOjtfPNNLa0JrbNkVGU/UmUg
	oWqKh/h2DuYbdMwdqUSKtoDirNrt7gQqvofP5n6l0aF4AheGCmRsG2uRMYMG8BteZzNMMs7cn/8FT
	1RFwCmWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfeuw-00000008Ko5-0ikh;
	Mon, 21 Dec 2026 15:03:14 +0000
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfeus-00000008Kng-3m5c
	for linux-riscv@lists.infradead.org;
	Mon, 21 Dec 2026 15:03:12 +0000
Received: by mail-pj1-x1035.google.com with SMTP id 98e67ed59e1d1-3b9c1371301so758753a91.3
        for <linux-riscv@lists.infradead.org>; Mon, 21 Dec 2026 07:03:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797865390; x=1798470190; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u5bQi0LTdDQkLVYijabl1/1SUsJttIhnL8G7qfGDWd0=;
        b=tkBbW9w/qMDPf1at55Y61XM/MPTMVl3bstFT/9C8FHSJSJHzDhnyexoczZYa8JqHd/
         Uc9OeYXuIKeFZlLaFL6VPha1MsOSw9Xh/Jt5rzDhiK6abq7Yo/jPzYUslaQDw1DE9kfb
         adVgL7+a4YrlHIUPglUuPzIOnNP/25iOdjIngyE8kR/yqHLk8hIhQbsQ0H54lOA4Z9rn
         1nbCimjXfcTD/tx5ZwtK7+aTKT3owUjP1rreQY5ECZVOjZEi08QEC248fua/YmahDAC3
         dsXmq05gR6yGDTEavMaWS8dI+pdDVfolZeAqbA2vOV8mpBGZI78AsZHav74v/sALr4BX
         s5Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865390; x=1798470190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u5bQi0LTdDQkLVYijabl1/1SUsJttIhnL8G7qfGDWd0=;
        b=E3g5S+h4pO7QH1SAaXtKXJpv5TaDr1N4ix6f7UfXCUd30KvLMFvhLaGfIZr/t2oI3G
         xlC2AFgxmh+4D7pnHcYd1EvcrR35MAFY3/L7GPoQMoghCrO157zZuAEQF0NUQlVBeylF
         /UHr233E3uW6nNckdWjRstnLFeA8KY7ydXocq3nILQlneyx7PQACzknl3dvtMJ1j6MVG
         WogBFN6+jI4IwUpaYu7WCJJ0fM84sTzxmjGFmFrFZo6t80jGcR3QUUBbgVcfLiQHEIhI
         JdU0FWDfqYjigTgTuQSiZF6Vr+MUhVOJsddRjfrLXjtS/Tlyr0df787j2HRUYCpbT6QS
         e3VA==
X-Forwarded-Encrypted: i=1; AL+hErGfQizb66qyTW9Rn09nF9es2oYPpaHLzoimo9vf6AzQ20HfUb5rib5ND4IE7sx5+85PtUkDlnNiymXDaA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEAx2+ptUMFqBve3BECU3r2EH1YoYdOITEPnhkBF5zQTChVNPi+
	8+91dRuGSMzGauaSaP6ESPeTGW9eOxCWFrj7+g6JeRYmK0n+AHcXk9Fw
X-Gm-Gg: AZFdTZf4BPD0RrKhchgAmsJsqorQCuif2eNDiUBJsZuqQZff89vVmxfthSIJIp/hg0I
	tegm6AaxQ+pTokImlsFG/QwgN0ttxj9cCQiFULBNqJ/QzN3llnkvyaUVtsSEgZy2zXkMqABhkBs
	E//glG+ftAPTXkXGPNLAqg2DZAO8w7ETK17NWKNz0FwWRIc4AIpPpq0HAaPUWygV6eq4foz29C7
	yZvepVmwEWpLjaY6oDeF3u3TBWGZUaSq3KCcrrTKAju26ScUvQrLap9F01Jd+IWOk6kjxMXjaUi
	6A8QAh6eG+j5tl9NGZGdsUh0hDOiIVNsEIfyBGAh4gFRYjGPiWij0bVFMttLpZvQvTnbjMO9fe4
	DyXZ+56PSPOsyOFyRn/Zx1hGUqdGuFME6dynQNqlVa50Wd1CTQnq3zcuCzapEPdGqUpwIQVJH+0
	5j5OPxlpgwkZKuawD/0j6wnpXPxUf9YiXDVruqqJ+oBfvsfhZcEnCil6pTCbkToukaCanqr8rdm
	P+6Nrm/1nUcYHU7CJvoUfB8vHlpPLWjZbse41WXOMT9JSCx4auS6m0X90lrB8yNSZquGJnkPnuJ
	Ph7RUP6SxKr4agJzUvoKeJ8pusU8QBPKyVGqIAZU/qapytIdKcvhoVA8j2bnHHiHQd6MYjo17tB
	VSBA=
X-Received: by 2002:a17:90b:4ac1:b0:3bb:97a6:1574 with SMTP id 98e67ed59e1d1-3bb97a61699mr1661791a91.55.1797865389625;
        Mon, 21 Dec 2026 07:03:09 -0800 (PST)
Received: from localhost ([2.27.148.108])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b22abesm14602554a91.8.2026.12.21.07.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:03:09 -0800 (PST)
From: Han Gao <rabenda.cn@gmail.com>
To: Mateusz <matjss3346@gmail.com>,
	"GUO Ren (XuanTie)" <guoren@kernel.org>
Cc: Han Gao <rabenda.cn@gmail.com>,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	qingfang.deng@linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] riscv: errata: use the T-Head cache operations on the C908
Date: Mon, 21 Dec 2026 23:03:01 +0800
Message-ID: <20261221150303.1428296-1-rabenda.cn@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CAHuHQG3qqjXc5UXfNTsSnQtqYFM+0jFdq52ecdodj8613cXmsg@mail.gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_070310_964843_FDAF3344 
X-CRM114-Status: GOOD (  15.52  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026 15:26:25 +0100 Mateusz <matjss3346@gmail.com> wrote:

> Hi Han,
> 
> Thanks for testing this. How did you test it, and was that with or
> without the patch?
> 
> It is easy to miss here. Only about one of 140,000 packets is bad, and
> nothing reports an error, because the Ethernet checksum is computed over
> the wrong data too. It needs data written by the CPU right before the
> DMA starts, so forwarded packets do not show it. I found it with
> software IPsec, where the receiver counts the packets that fail the
> integrity check. I had 23 bad ones of 3.4 million.

It would be best to prepare a minimal test case so that I can re-test it.

> 
> Could you also send me the marchid and mimpid lines of /proc/cpuinfo
> from both boards? Mine has:
> 
> marchid : 0x8000000009140d00
> mimpid  : 0x8a000

K230: c908v*1
marchid : 0x8000000009140d00
mimpid  : 0x50000

A210: c920v2*4+c908v*4
0-3 (c908v)
marchid : 0x8000000009140d00
mimpid  : 0x100d000
4-7 (c920v2)
marchid : 0x80000000090c0d00
mimpid  : 0x20c4000

Also, Guo Ren, could you please confirm this?

Thanks,
Han

> 
> If your cores have another mimpid and really do not need this, I can
> limit the patch to the one of the SF21H8898.
> 
> Thanks,
> Mateusz
> 
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv
> 

Sent using hkml (https://github.com/sjp38/hackermail)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
