Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47246606A337
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 18:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OS7exg6l;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tBKPUyLz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+Kc3wYKaXUaBJR2/lrwMQCZzJWth11qDvC+HanAC6pM=; b=OS7exg6lUt1VTnQhWGm6WcW3GF
	nwq6zYt85NrDumFd9Mf9TRvNn9bXeSp1FFpDlwijPJvTBjzkiQSL4QqvWrli74fRz1284YdRWRf+z
	Jtcmgo6mp7jiXJomz7lFkcKfJ9sLLN+z9UImCfLNY+lN8Q7fXvWUfB+5I9tWeDUA0NIZ3NERFgKiQ
	jXYHgMq95CoYmfc9IHqYTv0chwNIGGYkVoPejRIMu3t0uIA2ttueHWHggA/2d/ge0M4fOrDcbMKOm
	tEhxU51Twx9xw8SC5x/0sUc5BstjFWzKAu6/cvD0u/uR6VOv76pLUd3uUv1fO38rPWWrHJLnUqcRd
	Ubi+wrOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfiFS-00000008zp5-2WAB;
	Mon, 21 Dec 2026 18:36:38 +0000
Received: from mail-ed1-x529.google.com ([2a00:1450:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfiFP-00000008zoA-2Ijs
	for linux-riscv@lists.infradead.org;
	Mon, 21 Dec 2026 18:36:36 +0000
Received: by mail-ed1-x529.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1f1so4965370a12.1
        for <linux-riscv@lists.infradead.org>; Mon, 21 Dec 2026 10:36:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797878193; cv=none;
        d=google.com; s=arc-20260327;
        b=flHx1vU8cRw5haKeU6guYa5zC+tWfWRNMXkxdVi4hD7TBX4hQQLmk4TDzHRHenoswe
         DYo8GmMk6Jt+1r7yCMwtV2URTHb0ims88rubWHPSBxHDeDGlArgLL6k8ouIgJ+wISnhG
         QNmbEmQ0znC1aMx/WIKHts7Dw1w2wOZ2dSmqVYl0T+woBKNvNgbkTpXEuKEhiBCNFLAW
         2OdLo40guHjVSiTDFXOVS1XD0zOKtucHlqZNFTQYEA0WBjzrUT3ONdvOZph1GVXSYMyh
         BrK2X7mzxgb9cEdKiCgBOpxeW2NYInFsWR+9cOEhFVP3H34AI3vwPU+KJ4d2MWsMShF9
         l5aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gzr3Z9tsQftLlgsPsdt19S54Llf3ypOnGhdp8QrnWyA=;
        fh=+5cb55HAaG+/t9cU4tQeHvTTUdDPty7pzygDWrBY15k=;
        b=JzoO3iVTF6eicJEASAC8FuSu9HByAogQmNI1zz64B6zVM86fmkuLEahmJvkB4AHstA
         m8T6CDUdiFic1DGN2J1zkRJK3QTb8OnAxLhTD7Se2rDrgJIgKzLcNWG1NqczAiFJEsAv
         pvTuP0q8KfflWqyv3St5YNamyElvzSNcefSjsTTz8axu0jh6Uy+cuMKFuRJoQExyXrRC
         0pbTvduQBBgg63/2bK44X9m3/Whwy8Zm8fe/sDn6VlzsE4mpSmO5rZizRr46axBhvGCq
         FRTn7sLWzgXncUi5Ed1Vaj4xETSVXLGo4IpJbxvbW/qHwnP35/1jKfv4xG/lc3BvMRMI
         oSDw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797878193; x=1798482993; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gzr3Z9tsQftLlgsPsdt19S54Llf3ypOnGhdp8QrnWyA=;
        b=tBKPUyLz3n0v5WPq5mQ0F86Gecvkh9cQwGiA4GydNN+DgLJYODrzg7KqA1zHEIt5rO
         5OcAIz6Hgx7HOyX84FVXT8AUt/eRvzqWWAH36eA4PRo/73O0n0S+AMOquKtOOB4t1QDJ
         lKhuJRUGJbVf77YkvD4oAYr9g/xwuXV1wSjKtYxsgI0rB9b0AkBb/VzTNhC6jm189uto
         zQ1wtNPpjuBMaNO1TAWwXITJJBeEHpKCd0Han9EOh8EHHuRsesJXrd5cQWFn6OCwO4PL
         xe1t/gDQhochA9R3VlaS6pbeqfhMQCBKVIPeQpsvc8t4xMY5F/rrqV3VdPA69aSym+Cn
         oRvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797878193; x=1798482993;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gzr3Z9tsQftLlgsPsdt19S54Llf3ypOnGhdp8QrnWyA=;
        b=iDRcvG8sYQZ4rLLpvN1Sm0tJWYhuxQhKpcQTXku9Hz9MI1DYlCE2hPLkLXrZ6I4SNM
         +mtiGJI12FjXohCvcdj0ZOS6vbxpjux9/XGCrsOZcICrtufHaiDuODJRR3ycygWTAcmj
         gWDA5H9d0yrpyhaKM1jl4e7zSirMI6IkBsePLnDb6CnHhFyhmxHI9X0sEmDbTs2JA8Fh
         pQyDOcFxv5ATsQGzqHvztluB8LFCVCsNx74/44zG+zCgkzklBjbhsKGvW+4f7ByhP3Cy
         +cG0PEPEq8v3vNDaz/v84dyKK+FmltPt1CHfd74tTfXDFVLOOkz0wvTYZ2f9Eb8mXmEK
         MT4Q==
X-Forwarded-Encrypted: i=1; AL+hErFdIQr32EwQKAhXxb1JRbNy3ebaAEJdmavb0Yj7CQxfE1Ru0KG5leONpGqmLxEX+7Rv10TiFOreoyIzpg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFTH19t8Wk5r3QsEc5aRjO1M5ii5g/pN0l7DcE3eLAonx4DXYX9
	ckJBJaz/3jtVVuC5D5HQESA7hxs+v8AiBx85djeW3hH4JrfyZjHa6wXwq4onhkF49axzoK/qO2S
	l5ThDlAE+eIRTCpCx544CO+8nFo2XKsg=
X-Gm-Gg: AZFdTZfCK9hfvMBl2/w0528TAVFKKU/H2mu74dyGBO6EknFw9SUPh5NO0FsE8YI6tIy
	bgiCiELFC1HHXeECwQtJWJJSFUp7HGOwJckv72t7McbPz7gvSQp7F1PehrVIrib9gVw6tFe0r+W
	abs3Y7ZNithVZrwer+t3CkxpzbLJvFFoXMfsxXvZ4IYvSTcTN3rb0yJsUi+n3vj/L1JkKslUBZd
	CLDAJj5EEwBvakV2cSAlFpDujqLg4wpZqx9+M72MiEC8jCSJCEwHbK3bwad0PZKTxcn9yqd8IdJ
	2ueyigg6bKC80hxVzU3xpMNAyFxOuFBuiI8grD4LS+UNdjFuTQ95gtk2gniMR7BdSe7Vz4hD4OU
	7OOhACF1Ui8SyRnPgozQp0I5y5jGYXJwpderUvVEpmBBwmyiNDq9Df1xx2A==
X-Received: by 2002:a05:6402:c6d0:20b0:6bc:4a26:9982 with SMTP id
 4fb4d7f45d1cf-6ce6543ad9emr2871145a12.37.1797878193221; Mon, 21 Dec 2026
 10:36:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221160058.4581-1-matjss3346@gmail.com> <20261221172118.2870898-1-rabenda.cn@gmail.com>
In-Reply-To: <20261221172118.2870898-1-rabenda.cn@gmail.com>
From: Mateusz <matjss3346@gmail.com>
Date: Mon, 21 Dec 2026 19:36:21 +0100
X-Gm-Features: Aa3M54oCMzd2To7b9mVFbQD4eu9rra6_JuD8MZih8lOkp-Mvz3fSd-1e7VE0jyo
Message-ID: <CAHuHQG1D67164cJDRgmC0QoGSgK9B-XBfJ+kLnO=is1+kSLoyg@mail.gmail.com>
Subject: Re: [PATCH v3] riscv: errata: use the T-Head cache operations on the C908
To: Han Gao <rabenda.cn@gmail.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	guoren@kernel.org, qingfang.deng@linux.dev, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_103635_594137_5E064503 
X-CRM114-Status: UNSURE (   5.24  )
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Han,

Thanks a lot for the careful test. That settles it for the A210. I will
send a v4 that only does this for the mimpid of the SF21H8898, 0x8a000,
so nothing changes on your boards.

I will wait a little in case Guo Ren knows what differs between these
cores.

Thanks,
Mateusz

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
