Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A4B606A330
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 04:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YOU+dfn5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q84+kKR/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pB1EmoY6nrezbFaqnjkUPetkXQPykb5dRz2Mq3A7z+0=; b=YOU+dfn5fHZzNJAJ21tXh7QvlV
	HXpsGPmC98SuVMVs7TufrDJ3UwRs4wyxhwDO9E4jvENKLlD8g75FpJ+j+mkKUlhN79QKL6usAjN79
	C6EOLTd1I1PDz17/jvGZFc0KJxYYc0J1kkkNU8eo81qmSTlyZveZgagYrDUL6piPlAJhxwGBNXpEx
	fT0QcEERB263JSwX1hI/l+iueA/ba4CavZtbSmhJKsJLhlpq5tfD5kS/maVS0CklGhM1k2UNrbylg
	LDYyld3yR94oLdk86ZN+em6oSdmzKBWwcK4sNTuOw5oSlYjxgsGu2EtuW+nPboFqLWlN1SbZyiAjo
	42UEgpOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiORw-00000003NbE-2yet;
	Tue, 29 Dec 2026 04:04:36 +0000
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiORt-00000003NaD-3FPl
	for linux-riscv@lists.infradead.org;
	Tue, 29 Dec 2026 04:04:35 +0000
Received: by mail-ed1-x52d.google.com with SMTP id 4fb4d7f45d1cf-6ceed5105cbso7112006a12.1
        for <linux-riscv@lists.infradead.org>; Mon, 28 Dec 2026 20:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798517072; x=1799121872; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F0kjyW+n3eeeym/l9S+VZLS1PK8R/fxSnCE2x++74ws=;
        b=q84+kKR/N+ETw9Iv/x5f+/qs6iTgJ7JgSkOAzOG93pWQpwkn58xV6guBbvcDTokoKE
         iO3Pe47+TWPw+rjJah4draDiFddCvID5/+UAsHWXC2hX2RbcpprN3HZ3JR1d/qEkmb5Q
         XmbrfVO7qv9ijkPZ8FdqYXGV23lQdDcr/U4xFu9444vopXvLFqqglDfBfHDOjPg9feWc
         RyewuWwMT2gNKx8lqCTTK7qJPjQ4d7QfzdV0AMn5V0Qe0ZFjWXVJvPIcz03Fb33a1bih
         NG0ASDSZjuMLDP7mM71kLZyizli0xryMY5gj/zaCJAbVjjvKpWEIijhdfsjdrLQw68+d
         5LPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517072; x=1799121872;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F0kjyW+n3eeeym/l9S+VZLS1PK8R/fxSnCE2x++74ws=;
        b=K+7X/LAoWz8vBIq/mUElebtC5LLV0BfyqAiEGx9h+icrXCvfOcEjlqMhXUbkxELblN
         F1Ja0QBpQqN9XjagMsqG0SuRcuYeHuizV5fS6gYXGNqk2HL6oCBloB57p6KYXC/ctsuP
         oM1kRQ75Mo/NIZv9nE10gqv2Co/IXcsvVqDwqdCxW9qF5GWQkGV6B7/PNJipj9zWCBin
         hg+j8zZ0WLX0LuNiL5BIJqRq3g2xlLujWMR0dALq8z8imDncs0o9L88ZRC78vLgabc0q
         oEoXiMLaIH/LPeZo1gfs+ZGgDkLQpwFeZWpYVQQgMSvTkxBeFlM7EHP/odcfHH6cC20t
         nXRw==
X-Forwarded-Encrypted: i=1; AL+hErHhi3J1E/erzVczLzSxJxUqib5l1sKJWfiC3paDlHzPErCU2l8CaMa21P+O+qhLt24wwpylj/LDMXeYgA==@lists.infradead.org
X-Gm-Message-State: AB4q+uG10qCUrUp472MEDzyWZM2tpB0gW3V3RsoiUbucy3tFwZnjDnGA
	3P7osl2CV3q9QqtVMoGV970KRZqwx9J+aEBbEcQE7trFFtrWG7SgZJGK
X-Gm-Gg: AZFdTZfC/urDprbxnCZmjs548Ea5JMuTvFBJ5/X5o22XE2u2do7afxM/qDf4k/lXnHA
	pS3RQdQWghITkhPlxh4qAlS7tmWYyQA1JjFBkzVaIo0W2RzO5AyS2TvOki5Rq2om6FpsUR5T2qM
	SCAYjYyjV8mUdxeqCwIfdPznri2uy4CJx0E+jhP+vN+eGNmkQp8EPxOC+ZOqGI8sJKbLFa9mNv5
	Ds7S9C5NuTb0m+7cPtMfsmPbsuPPkeghZbbsV2lwV/EeY1DAOz2KK919wqv8jxHN9kkxQyQ9xna
	aNYBh9sLxfcUUm1MmY2zRUrMfnreKq4cJPoT/Z1PYyyg2iAz/dO4oDMm2zXCrj4lgIFZ0yNbG5M
	qjrij/0SbHuY51B/nHXD3f4RvP2cLHQIK0tPrGxV3qKXwtZB7OhUvaxpU6iBAEBdzQADOjL1aVe
	aQ8p60MmYra9UhYAJd4krvK29yIzo1+Ftial72KU/G6y8ul0GAi37KSLyS1QiPZHNIzeDqf+37z
	bSA538mpjf5IVfaId/8KTYVZJCoIByIZaVP6EteU8x4pzrOY2YDOUurVcTrYqtd1HtrfTQ6oVyx
	GtEFddw4hw8XT7BYKNo45pF+s1GZh5pS3KS2K1AnJUqiTgBoTt2wDq6dZA==
X-Received: by 2002:a17:907:3e8d:b0:c55:c7ee:93a2 with SMTP id a640c23a62f3a-c59ea81982cmr1331016266b.24.1798517071645;
        Mon, 28 Dec 2026 20:04:31 -0800 (PST)
Received: from debian13.wyjok.lan ([185.12.23.156])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec13sm840156266b.79.2026.12.28.20.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:04:31 -0800 (PST)
From: =?UTF-8?q?Mateusz=20Trzesi=C5=84ski?= <matjss3346@gmail.com>
To: qingfang.deng@linux.dev,
	guoren@kernel.org
Cc: conor@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	rabenda.cn@gmail.com,
	gch981213@gmail.com,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] riscv: errata: use the T-Head cache operations on the C908
Date: Tue, 29 Dec 2026 05:04:25 +0100
Message-ID: <20261229040425.70395-1-matjss3346@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <e9d24579-c02b-4996-a378-60bd166d5567@linux.dev>
References: <20261221121140.36526-1-matjss3346@gmail.com> <20261221132715.34498-1-rabenda.cn@gmail.com> <CAHuHQG3qqjXc5UXfNTsSnQtqYFM+0jFdq52ecdodj8613cXmsg@mail.gmail.com> <20261221150303.1428296-1-rabenda.cn@gmail.com> <20261221160058.4581-1-matjss3346@gmail.com> <e9d24579-c02b-4996-a378-60bd166d5567@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_200433_815633_B9B5B7C0 
X-CRM114-Status: UNSURE (   6.06  )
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Qingfang,

On Tue, Dec 22, 2026 at 09:34:52AM +0800, Qingfang Deng wrote:
> FYI, SF21 uses an earlier revision of C908 (C908R0S2), which may contain
> bugs that the latest revision fixes.

Thanks, that would explain why the A210 is fine. v4 mentions it, and
only does this for the mimpid of the SF21H8898:
https://lore.kernel.org/linux-riscv/20261229035237.69657-1-matjss3346@gmail.com/

Thanks,
Mateusz

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
