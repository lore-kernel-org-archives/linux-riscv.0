Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E20606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 07:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NK9FJVwn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tiVyM34x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tID9Ftk2ctRMxabFNsi1vTCHTNFhARo/EN34oOCe0dw=; b=NK9FJVwnfh0h2n8XevVtSr/Tu1
	g/exrOnfSymAUxleYCDoeA/aFYyyz+D6avP6GnAL9Y9hdA/2JXPvM+EivYOYaki7oJRD3nee79dp0
	14gvSSFqspgT7+XJg3+R+v2Q35HB35xfSSjJQLl45d6LJjDNlfsLpBzhxINUipxImr7uIvDSDb6e8
	f91wg1p29XHNLVgEAzQu3nb8GEjpBfNKuPX0oqxvhjWJBfQqP+dz4j2fRZ+QcDTMO4YXCFTM4LoNd
	Euv7enYJyglZ6rhlPtGrODtJ39KfRl7+z/kuVQfrLHJ87ieIhfBq9Pc+1/Lpzl/KIy+GhuS6OHYFj
	Y1QFTuLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6Ft-0000000G0Su-1u12;
	Thu, 17 Dec 2026 07:50:25 +0000
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6Fr-0000000G0SS-2CBh
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 07:50:24 +0000
Received: by mail-pf1-x42c.google.com with SMTP id d2e1a72fcca58-8e647b688a3so554916b3a.0
        for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 23:50:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797493822; x=1798098622; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j88P8owqtar/7U5FQLGehQv4E8Elg37gT//3xnpAXWQ=;
        b=tiVyM34xK0toOSw0q0pG8VT9dHzPsP65g0P0SyuG52YLAyRKhVkZEMXZJV1CZY1TRn
         mFtmHi1FlF0Ang5vf4FJMOXI7uRNzOiEs2QLxeHSGGDlgLZRnoChIp+uWAbnYQPBOizJ
         4gptDdtm2X7+rnD+ErS/eqPoQwkYNrUn/AxjXYswB4VVDk+8/SILA0sLULS78Nsdz+JF
         jy3TDp8LrCtpuqTV/4whNmOcq3IUEwKHI5wflueWV8z6sdMHFz9XRO4wiS3OSm3MjCDO
         gfkV6iXWi1wsBbm9kdA8z5C8a7NyMi3Su6eJwqujPNeSe772qT713OHSCAACDiWlGX11
         FNCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493822; x=1798098622;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j88P8owqtar/7U5FQLGehQv4E8Elg37gT//3xnpAXWQ=;
        b=u57Un1lv7JNw/wwI24OtWRQO5g07fxMKTWg90VfHzUCbdkBjm4RX6EIIU8G9wBbg98
         Gxf0e/20PDOJiZ370VEK7r0BO63ao4avjPzgaMScwYGSWIDsAHcoi14B1zIQ/N9n54oO
         STVyUZSvTt20+sfdQYfTHENpMQ3xOjGjOsByuS55rEen6iRqN0XOlyJ6Uh7GqKy3/y5v
         F1sPF0eytMCG5npnmjtdlGbEuf3qu+U9J/K5YADZc78uwV91hkEto6Xyll/hWNfeEKLU
         qT4gH6BOYY5HgZwx/8kNcUHb5dOs8rgshyP++58HYfstXzAeIWEEdvUJdkakWP6BQB2N
         J6ug==
X-Forwarded-Encrypted: i=1; AL+hErGbIkcUG3KZDrm7K6iJru8mwvNEsiKRyw1C57IXzcfQBDczkAIjkDkfT9R80WtGREGXHvt5vYZeoxlk8Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uHVnVeC2o0NKlFKbnYMjDsP93isGEpICmjdWykba565nEyNKQHF
	SRikzEiBWV5TjVrn59d1jfNA9xzXx5BJDqIMQLmTT32fDv9opjT0aqxsCkkr4AGYOIg=
X-Gm-Gg: AZFdTZc7Pi06vLLYLKH3tkRboNmO0wokLmkHTffUqAowsJGeiy5Sq+R8eNiSUKEQn+u
	VBSRs2vviiIVO6lSu8WGyJdbokTclMECscuJx8brr1CZ2skQVjtcUjWbb5J9cYCJqlSop45ICG6
	e/mClfedQoKvWbsusTZWQNfriiTOlFH8A5bwryf11y+jUBlwpX7bbZv05o7igUtFdaGJMLHTpSp
	zgMI5618e0KXrPXAiSpl3+jimr/fGRpdkncrfBm2VA2Fp43N+zXR7duuXwIxEgCk7dd1yp+uWGV
	PBUAHci1AbgC64eLxzSJr6rbdZvMgrt8ymt/528wKrsAJX8cpORYHeGOo7+45JJiRyO3vt6GtWi
	HFe21U0KoXcKUihVxaGArW2Kf2xeWQTh3c97bTrXHfURiTolo5parlAXsgcmRkbdkmCTTvYtm6n
	DT7bcob+ad/XAGVoAXNhUmbxgK4A8tXDW6HmtUaduiOGojTahUnAdxo+xvGjF/K7O6v9KeACXpU
	1vWaJlVOuF4fxNdXn7AiVJ+VrH49x9cs4MyrhhZ7retXxpkro5to3P7ZsMN7eRufq0Y9mqa7hDR
	dr1uLZCmTvdltldup8NLCnEdSNsizaBIvWrZtgV0hb790RYQj5M=
X-Received: by 2002:a17:90b:3e8a:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3b97000705dmr541120a91.14.1797493822211;
        Wed, 16 Dec 2026 23:50:22 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b94aee70ebsm5137648a91.3.2026.12.16.23.50.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:50:21 -0800 (PST)
Date: Thu, 17 Dec 2026 13:20:19 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Shuwei Wu <shuwei.wu@mailbox.org>,
	Natanael Copa <ncopa@alpinelinux.org>
Cc: Yixun Lan <dlan@kernel.org>, Viresh Kumar <vireshk@kernel.org>,
	Nishanth Menon <nm@ti.com>, Stephen Boyd <sboyd@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Aurelien Jarno <aurelien@aurel32.net>, linux-pm@vger.kernel.org,
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev
Subject: Re: [PATCH 2/3] cpufreq: dt: Support initial OPP synchronization
Message-ID: <ayOUO7Av8-yH8Iog@vireshk-B250M-D3H>
References: <20261215-k1-cpufreq-fix-v7-4-rc6-v1-0-a0a03cd70564@mailbox.org>
 <20261215-k1-cpufreq-fix-v7-4-rc6-v1-2-a0a03cd70564@mailbox.org>
 <20261215221310-GKD253862@kernel.org>
 <DNLV12IRAWKF.37FCV2ALIY6K6@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <DNLV12IRAWKF.37FCV2ALIY6K6@mailbox.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_235023_599092_A2334F1D 
X-CRM114-Status: GOOD (  13.09  )
X-Spam-Score: 1.2 (+)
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

+Natanael,

On 16-12-26, 12:08, Shuwei Wu wrote:
> Hi Yixun,
> 
> Thanks for the feedback.
> 
> On Wed Dec 16, 2026 at 6:13 AM CST, Yixun Lan wrote:
> > Hi Shuwei,
> >
> > On 20:24 Tue 15 Dec     , Shuwei Wu wrote:
> >> Add a sync_initial_opp flag for platforms where multiple policies
> >
> > I'm just wondering if introducing the flag is really necessary?
> 
> As Viresh suggested earlier [1], I use the flag simply limited the
> change to K1, the only platform where multiple policies share
> a regulator.
> 
> [1] https://lore.kernel.org/spacemit/20261205195637.GA35858@air/T/#t

I was expecting Natanael to come up with a solution this problem as a
V2 of his earlier patch. Do both of you work for the same organization
? Natanael, are you also looking to send a proposal for this or want
Shuwei to go ahead instead ?

-- 
viresh

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
