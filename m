Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEAA5606A31F
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 08:56:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dmkdMXYw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wn/a5Iu/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QvHKEmJLVHJTenNWbc6mKrKv9FSXt+YJOtbkdtQj+Sg=; b=dmkdMXYwuUIcWwhY4lCmugrCgM
	CYfl2YM/FDUgHHUgylMoqOxTkCB4EQMmhPkBlivPuNWjWFqTzkj/hWqcUDEQN8K7AE/feDhLAzFtN
	FxQ/yF/zVR+uIeXsAJFBgAjfknKZDKYu3/5pQB5/U6aKFJ36U+uSEQb/nMoqC+HLvbHYhga9//SJT
	RswBz3pEukoFzjEpGB3OzUfJn2FecyCEne2ms24WNd2oL7Q3lAFy2AECIgdsHA9KPwxGH6KqszkXV
	lvMnyLej7XMPNQll/vr7vd2DjCuQd2cWCpFJrMZ2FNpplgO1aNspGDRvXwN3mmgFpJ2VifZ7gq4aV
	3ktPLyxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiT0D-00000003gV3-25gy;
	Tue, 29 Dec 2026 08:56:17 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiT0A-00000003gUG-3fOK
	for linux-riscv@lists.infradead.org;
	Tue, 29 Dec 2026 08:56:16 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c598e3634b5so1036812666b.1
        for <linux-riscv@lists.infradead.org>; Tue, 29 Dec 2026 00:56:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798534573; x=1799139373; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8YpoUEkcNAlBlV0fn5HMDK2pwqw24YjHN4mfxjhpEhM=;
        b=Wn/a5Iu/46rlDdgvZYkyjGLqgtBpB5jLyUsB7/AoCAXNm5UoXrg3djI0/JZHR8pDil
         FeAns1t6/7W24sznh2rTpVYIfcQPr6ISGI76OC7KF2+9JQ1jCs37K4gUIJJGwrhE1Dmh
         BoTu/0rqGoazEPgWaFgVChiuSyv4URcIwpsSzl2NNvCCfCOqqtFOuaurt64+OMGyv0P+
         yLJBU+0FDqJXJZQTh7TttGJ91HQz9zzv0mSQ7wrL2/Sn/x9fPqFOjmUsVdyjsMiX6EN4
         WmRVOjmu7n16LNPlwcqe+KlUZbT82CZi9nbH6VpHTINkBwt858hz4mJD5gS6qOyQ3J+M
         sK1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798534573; x=1799139373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8YpoUEkcNAlBlV0fn5HMDK2pwqw24YjHN4mfxjhpEhM=;
        b=gL98QVTLoJOdZv/mqD+qb66vlRukwjd0p+gvbfka6FGKjvsO9KIcLu+HAW2qOWRCoX
         iIY9WKxCnEAWT0vIdtdEndfI3aGTYvIQ6UXvgwEF1yYWBDZH0BcRzerTf4OrTnGOKNCQ
         DZv949mulbLOnkb1vbONDnfC21oTO+4tzvAmg7q5P+PcWryDpJGxXLzEt+BvOPXTB7lt
         Ir8vJz2INtszadExRhCfUkw7pKn0FYEfyXBy2kv1OtiMKbWH+GJpMe/d3sKsoWZwZs18
         ejz0tvodkNTJTEFaAApOUC0j7+xhYEnT2mV/umaC2NlcAEUA5z9XNDxvblVYS5xktKx2
         wX0Q==
X-Forwarded-Encrypted: i=1; AL+hErFSXptLKCFOqik0/mAHI5QhwgtOCxXdq0uIS/uSIOZogdO410VI9q4q+4n2Vaksq1pgwT3+N1Ndr4SkuQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHP1818268sNSFtdng/F37NcJ5NFSuOwwPW7r52CxL13ZdVJH4a
	VILg1bwG4VtX8Zoqet6gTC49ZgdMAoWokxbUy+NYojEP0DiQcHMY+7rK
X-Gm-Gg: AZFdTZc5vua8DEe+/JXNVXM4gYr+N+WXNDzxcVduLVwvhKidnTAHpgQerqkCGNNNkUs
	BAn29RhvNCK21RLniGHUpwYDNhguRspLdcL7F3zS+UmOURHHSHI/FNAum3VVpMZ6Sd4oRL/zr2r
	OPJsRd1L86PcJcfXFwEEa3V365MWMM7PhKbJR8/C6T8tvnXmaudOjdiRAETiEsstT3KNRfe2ugu
	UgJ238gFJF5E4d+Vm3npTbkIikEQjhbDCMafXP6dstK5+baSWnNI4kwHDM8FxqqbqldtbbDXq7F
	Z6/yWZot18LvcaKg8KROTWTIGtbeTmtD7QAeegHLKnNAkBfaVzZ3f0YHhEZ7R5v5njrQH+WpwRq
	IT7AF4ud8iZNBeZgiFlrz/+1fP7W0jlhfVN1mgY93A+oVHcQGw/7iFYuHct/jSBU+vfF8kXeTSg
	8zsMumrfAMawaUanWDSQ3Y8mB1UUuFqu/a95Zvx34s8EV+py/o2MGlFEEMXC6QeZV1xNipO7E1f
	woiNEZqKRp/PU9uR23PzbNydw20+QrJmJR8XwUNm2KHh6Ptg8d77UR8YsbX4xkqgFpZJdu3Bpb7
	pW5Oq7GHqbDUWhKoZon3WkbfgqSM2ep54NSkCTEfUDXdEjKKv7i6CooDJQ==
X-Received: by 2002:a17:906:99c2:b0:c4d:31cd:9dec with SMTP id a640c23a62f3a-c59ea8257e2mr1238888066b.30.1798534572692;
        Tue, 29 Dec 2026 00:56:12 -0800 (PST)
Received: from debian13.wyjok.lan ([185.12.23.156])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f32f0sm861542766b.45.2026.12.29.00.56.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 00:56:12 -0800 (PST)
From: =?UTF-8?q?Mateusz=20Trzesi=C5=84ski?= <matjss3346@gmail.com>
To: qingfang.deng@linux.dev
Cc: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	conor@kernel.org,
	rabenda.cn@gmail.com,
	alex@ghiti.fr,
	guoren@kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] riscv: errata: use the T-Head cache operations on the SF21H8898
Date: Tue, 29 Dec 2026 09:55:18 +0100
Message-ID: <20261229085517.976511-2-matjss3346@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <dc376eba-fdf4-4323-9279-3b13dc5b41fc@linux.dev>
References: <20261229035237.69657-1-matjss3346@gmail.com> <136c91dd-87eb-4041-b58a-91f5586be5f0@linux.dev> <20261229055331.381073-1-matjss3346@gmail.com> <dc376eba-fdf4-4323-9279-3b13dc5b41fc@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_005615_084573_67F32DDA 
X-CRM114-Status: GOOD (  12.69  )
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

On Tue, Dec 29, 2026 at 02:25:21PM +0800, Qingfang Deng wrote:
> Without KVM, what's the intended use case of cbo.clean/cbo.flush in
> userspace you're going to fix?

I do not know of one on this SoC. I hid Zicbom because Conor asked on
v3 whether checks for it should return false when it is not usable,
not because of a user space program that needs it.

> Self-modifying code should use the baseline riscv_flush_icache()
> syscall. For user-managed non-coherent DMA, your patch just breaks it.
> If the goal is to enforce the memory ordering in userspace, it's better
> to trap and emulate them - by clearing senvcfg.CBCFE while still
> advertising Zicbom. ARM Cortex-A53 errata 819472, 824069, 826319, and
> 827319 already use this path for its `dc cvau` instruction.

Agreed, that is better than hiding it. For v5 I will keep Zicbom
advertised, leave CBCFE clear on these cores, and emulate cbo.clean and
cbo.flush from the illegal instruction handler with the T-Head
operations and th.sync.s, like user_cache_maint_handler() on arm64.
cbo.inval already traps, since CBIE stays 0.

Conor, is that fine with you instead of hiding Zicbom?

Thanks,
Mateusz

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
