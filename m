Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3635606A31A
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 01:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IlYrHt7N;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=HHZxMTj0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:References:
	In-Reply-To:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jL4VNh3iOcFApdev8jKjMhI5O7Sgd4046k95K3wQFm0=; b=IlYrHt7NSf8IcTEA9pQXIokgiB
	UajlOslGDVB0sjQvEOiCaMtxyx5JDlaikgY/TKASwZigcXXUm9dIvY9bxMr5y/77rqRDfd9muqGeW
	Hk7YysdVBumE3z0dHjMAl6ckpw+8+CsF/SeYrjSLIazb5w+jepmI00ZG2HrVooQrEeCiLUgedTFkJ
	kCFQJEg0szDgM386O4jwJH3YjaXn7ktkQuc/EW91IuwKas2XuK9Q+svrPkKBS1Qf2pPt6cYJFIlB+
	aQK16lgc013X6jyaeBYVy5bjwXEKewK9Hi/M+4x/M5+PNx5LECJy3CH3Q9s39RmHKARM+NsIyMwos
	sk5Zm7iA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZc6-00000009vTa-1LdM;
	Wed, 02 Dec 2026 01:58:30 +0000
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZc3-00000009vSp-257g
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 01:58:29 +0000
Received: by mail-yx1-xb12c.google.com with SMTP id 956f58d0204a3-67dabd38cdfso12916492d50.2
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 17:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796176706; x=1796781506; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7IVnEMyK2RrdG0ItosV2qrrOlm1GAPk81FljeLUHlhM=;
        b=HHZxMTj0rRvv26NSRL6zXFf5w4wODyFHbmwHHscy/aPtqnIFSlk9Ny/6oEmGNvix4R
         PPnFeLuXM49YRzu8Nwctg+cnJ82HlpaMvuiGHtBjydBe9rSfUnHzoeSMioaUmzo//g46
         CVe7U/Rtlj9WDW2oktXCfn31V88NGHDvyoMJg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796176706; x=1796781506;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7IVnEMyK2RrdG0ItosV2qrrOlm1GAPk81FljeLUHlhM=;
        b=bIaX8RryO5aT3STBArnif2Sq/+Rf27eY20W4MOgiXNWo1Y4AK0DwTWfHFXzx4FRfNp
         kufgOEsf6pLWPVlmHuj3hAeYidWLIVJanQqm0fW3Wi27UeP+M7W9m5XHIXPrDWa72UGe
         FnsIW8x/Fd0hOQgvY9H63h7ZYth3mrGe4b3KrwVXZTdjs/L6QbgXqtjZ2TGhnunvA/gD
         O4f7chwzjkzLOOAmcGh2vagviJFQGT4Ew9gT6pcn4n+4SOK2r2//qHsbuPd0A1bJZrRZ
         /G/8AzeNXX/Q5wyzsMtwvXGUAXvyzzQF0jdgKaoQjQeo+C5XUJXE83nxO6Id4SUb3Irq
         w6rw==
X-Forwarded-Encrypted: i=1; AL+hErH6HXaBUt+9SdX4pyfdR8pxL2980iBCsD9dPLYxmZfMngQrxF7Ln9oTSZDSDn/cPegJP3ADJjqyO0+Vbw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/+c2dYCVMq/SgftutfpZLOr7eWsOjzV4bqcqKYrXkDkbhciH15
	nGlilopHvKdcHZGmYd/1PGKN6SlJKyEGbqeBBWHgwMSmYG4bjHhU8rn4QjjJo36R+qk=
X-Gm-Gg: AZFdTZctf6YS4vkLyj8ynLhjAOeN7IX3Pzcms+Bu8YddPY9BJBk6sSECQr3H6VI0v4p
	FtWrG5JN0o+aRr6OY5ZlqqrQamhdp6L/7WiK1MPhlrSWyH7JDIiiBMg8QNztpzcgX++9ZVPm7/l
	gqrQJF8btM7WmrL2H1SAwHtwx0lQREKM5z6ml0SXPlukfatArAsVdmsYsHJW0DE2v14QGChGAfo
	4/+kDMBo+ku9DTnPCD+8QmllmOyEGolQfPQCEk4RB+A+4mPlYm2HycPfBIn8eSXV6kA7bdxKnri
	9LAV3Jc3GylehiTAINtIhAgdd0Nzt+BHp2f48IlZTm4dFIr+CeHkHtJVGDbf2lZAyMOEC280wY2
	CkVZyVhvkvmYBr/TQJyy9lD3W/CrUgQ1QGH3afCCpPIUfaEHcPxik8rrlZ1Eg3bv1myUb9tPVxH
	ASWgzHVf5fZWYNzJ8UsP9GO0rFpPnpWqxZ4EC+/+ieKGls9lLmYK+S6/C1ORTJSvAdmUwWxW14n
	wmX28bPi8s/DeCWJUj95xYVsa0z8vCbYbiY58iZ3+AVQGMyc0fZqxJ+1mBnma7faNN0ipXs5c/p
	AgjejdTbPNufHhVfNhuBZlukf+BGhQSiiF9CLbUdLdTsYQvPkU10PpeYZwIW/DHOLTCy0UdGs79
	YXeCq8RiOHw0AB7hekHPet+/AC4G6IZQrR1QeIwZYplXD+sGilO0YdIvdmeZYmRYaEKmRNkfDgB
	2PqWbv52Q6aJmVHQoiD+IDmGabp7eOtT8ivfoEHBBTsG8r/5B3ujnY3ckwIxdAs5GUJeNmBCUBP
	bkPVBAdyQww2YtAoBjpuZs=
X-Received: by 2002:a05:690e:408e:b0:67d:b16a:d97f with SMTP id 956f58d0204a3-67df43cf2e9mr19984330d50.16.1796176705692;
        Tue, 01 Dec 2026 17:58:25 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33b8352sm17207683d50.21.2026.12.01.17.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:58:25 -0800 (PST)
Date: Tue, 01 Dec 2026 17:58:23 -0800
From: Chris Down <chris@chrisdown.name>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>,
	Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>,
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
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
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v2 0/8] mseal sysmap: Choose system mapping sealing at
	boot
In-Reply-To: <aw7kfyJGeLQft7Hj@gremlin>
References: <cover.1793718940.git.chris@chrisdown.name>
	<aw7kfyJGeLQft7Hj@gremlin>
Message-ID: <aw97PxiftNHJG413@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_175827_548985_1FC2F385 
X-CRM114-Status: UNSURE (   8.52  )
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lorenzo,

No problem, that's fine, and thanks for taking a look at it.

I'll trim the series down to the core, with the cleanups and the
selftest rework separately, so there is less to read when you get to it.
No rush.

Cheers,
Chris

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
