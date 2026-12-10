Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66F1A606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 02:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Bct+jyE5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=W8US3IXe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:References:
	In-Reply-To:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oHnbBgXy56uGcame2Zd5e1rhNiof7y2Ell4/wUkm0eU=; b=Bct+jyE5zAz2VFV3LTc1LEGoXK
	1jtiH7o6wgBfipUc8ffzTepJH+xzjVDzkN5rP55XnxBYfe6VhjsRuoaLEl0twNzjD1BICNhqEvRST
	3aUjJvWiWN6FP4HOoHd6gZZXXvTFEpA6f5AOlVnnw8O8VruE69t+fKLHnqHH3Ip86HVZgu1IkW0Tm
	NtN9CgnrSi7MiLtHlmZ+GTM+dnQQFM1nOWq1v632nL+fVIp41O2bMGXlscN3Q44uSS9bjv2hDdABe
	DXpjkwJpKh26N7q4jL/EpCVRe52QZ9mF2wq72yZQFEpRaQQCYsVNUd2/tSU34/IDgUHhL08c77BNM
	/PwymclA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbULP-0000000DjuY-1khg;
	Thu, 10 Dec 2026 02:57:19 +0000
Received: from mail-yw1-x112e.google.com ([2607:f8b0:4864:20::112e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbULL-0000000Djtt-2CGE
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 02:57:17 +0000
Received: by mail-yw1-x112e.google.com with SMTP id 00721157ae682-8b4cd576f2aso11802917b3.0
        for <linux-riscv@lists.infradead.org>; Wed, 09 Dec 2026 18:57:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796871434; x=1797476234; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+l4Z1a2nTKcXydRryj4ZAE45+jEK0v37YZN4LS1m8n0=;
        b=W8US3IXe7pTu1bFkMzXxQJJ7wcGQ6dHmrYu+OmJ6ydHEyR8YfSNVj1kQFUeVntdUOh
         /yZhtuZ9nNWVlv93HqU1x3OmdutbPYlSFOuN6w3RWKSUa+4YMWdL6dZLFkDNgnV4IWY6
         y3nBk2Yx9vWtXvrg/nM2dt97c4Q46uFaAIYsw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871434; x=1797476234;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+l4Z1a2nTKcXydRryj4ZAE45+jEK0v37YZN4LS1m8n0=;
        b=Vw2B1jIqtfbKNKEdUn3F9937gElSPHfg9FIPKieorawU2NezQ4PlbmdPKuXmydLNyW
         GOrjwtmn2IAUyJWvZyoOcEI6f7zZ3xh8bBwwkH2g9dmaac6HAXVhS564DRF4Ngp0EUfo
         aKjARInbRErq89v9hAzbNTbFkFeCVvmkytBD/ZTO2Mli3CfZNESniz3AUdi+4eDy9j1K
         KKX9OuzMKxQG17nargyjgE7q7zls2JkG/yzRnNm5Lwy2KhT+kwp0hrjIIsdGAWGkSiUv
         s1rd99b3Jl+t3yz5lMqcJD5z/o1Rv3Zt+LXenu2Ye6/EWrmd5OCM9mfNJReA9uTiHS+N
         2ozg==
X-Forwarded-Encrypted: i=1; AL+hErFw0Z8Q4Huo4y2hfc/2144QSk7+2kKNUzfGKA6Xh1mM/V6FN04jETQ7sJgTI+1TC8HUTiVacVDA9lzBCA==@lists.infradead.org
X-Gm-Message-State: APuU4Z9NoWpAqIgdCpcVo6IXMY/4ruc0Q31FPUF/xu5++pq/BDZyBOWA
	CqEjgEAWdg5ukLlifrVgQSJeAFER6A/xd5nT3LHovZXtti4YG5Rmy1XtgkFp/TZhXqY=
X-Gm-Gg: AZFdTZc3XaIWt/PiW4J8WcuuLQ7Cg7bjNyYTYL3cso8c594YK2pHIS5vKv1ILyU4Xtc
	R3R+uw6Y/7R/CDz+VFHYWUMjiiuB2qQ0FQ+FCbxRU2+vlbvSccvq5Ek+hhIvviVgNX2oYMkvDwX
	appEADxTipI7HLtjvnlUInkZH+DsTPGGmyJvXVdWv1hVTj/drq13ecBXzClQA0qxwuMEYic1PVd
	ZivQ9vFk/2Om76IPivyuCR8caIYE6Ilehr67MCi35dwIjl8U5H69DFkdBSP6uKkmJ+FNf5uHILH
	skgjaNKffSpN2WGKMHPjKVbWCP8PeajFacgjwtj/AkYZxFNJSu+2WAurhz3Czyjawk9x08YrSc/
	kVcFB6eMTmXQOwyWSGHa+5/9RV2SU1LQFheQSd1gsHurgW57jt6H61941jqa80Argz8KJXzKYDU
	DxwK+etXFXXtfaw7akzjZRVoJ68dFwqAuao9dvDQfu6og7WJ1trin3+bs4NTS0eiPnQVosLWs3J
	Cn5Atja1T0OKxCm7NE6bmQ6ccJd+70bFOOKaJbLulo4/6rjaJR4ptnmZPmHPHErkHi9eLQrPNXi
	11EKtr8MivwBmW9j9Z8gchXZBZZmg2B1AzhgVDv2TvSr0OPdK11cbbLhn9UJMOJwuMND7GaME7V
	Bb54eI9hhY2l6cHW2GDqF5+ldWt5CzqFiRjOSMlFKUkG9ArORMiLEGJYo1fRzLnVh+v/z4r+aF1
	gmxrxaio/AAI5kBR/91KDOZObA5dZQ0JXI2nseAw9SMb0ESTNrhu/kHVbBz1tHBd9BD2nyHTWiH
	E80/rNq2Q2eQazD+gY9
X-Received: by 2002:a05:690c:ec7:b0:8b4:cc2c:9094 with SMTP id 00721157ae682-8b735a4623bmr27603167b3.19.1796871434104;
        Wed, 09 Dec 2026 18:57:14 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73668b017sm18876757b3.21.2026.12.09.18.57.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:57:12 -0800 (PST)
Date: Wed, 09 Dec 2026 21:57:10 -0500
From: Chris Down <chris@chrisdown.name>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Borislav Petkov <bp@alien8.de>, Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Andy Lutomirski <luto@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Vincenzo Frascino <vincenzo.frascino@arm.com>,
 Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
 "Serge E. Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>,
 Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
 linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, x86@kernel.org,
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com, sashiko-bot@kernel.org,
 Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
In-Reply-To: <20261209203133.6942f991@robin>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
Message-ID: <axoVBuk0ugHqkcgv@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_185715_603313_88021233 
X-CRM114-Status: UNSURE (   8.27  )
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Steven Rostedt writes:
>Sashiko review! After it comes in, you just submit the next series to
>get the next update from Sashiko. :-p

Please don't give me ideas, I've only just promised Boris a week of good
behaviour!

Anyway I think I've found my first kata, and it mostly involves sitting on
my hands for a week and staying away from the send button :-P

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
