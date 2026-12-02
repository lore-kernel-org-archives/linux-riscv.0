Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE8E4606A322
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 04:07:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0Tj5JARN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PniYTuTo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:Cc:
	To:From:Subject:Message-Id:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FvMam0Ca7XDEgCxzXl/+rFTZlJZ34AxWcUeGrSeSkgM=; b=0Tj5JARN1c1P5YLS7tggvAp2Zg
	DlxITsRN99M8Wso4qrVr8kflxQDyBS6fCHS5riPQAS7Vsqa1V3T+oTinb4lOKmxQA9z6Wfccx5PHv
	Yzlny+B8o/432lKgDBakJTRFzYwoguwvbMUC6fBsKdPiBfcyxIR96G0N8omsOmNH6jRJWafevjGel
	kR7uUwregQP36MZaTln5FiVcgfJcpLqAo5dkKkJg3B3HnRqXu+aIGt4P1hKoEOKiMpD6v0YU/S7n/
	JqKDQbYTJq1MVOo00iUK2Om5+d1KFtTlrFP+s6mNSVK9dRpFZWRhAa6l4B4WfhZs0DMTL61b2Q2ci
	wJJanQNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbcc-0000000AAZB-0PRo;
	Wed, 02 Dec 2026 04:07:10 +0000
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbcZ-0000000AAYX-2bx1
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 04:07:08 +0000
Received: by mail-pf1-x435.google.com with SMTP id d2e1a72fcca58-8b32bc605d9so6080170b3a.2
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 20:07:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184426; x=1796789226; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ICAIu5rsNFAEp+o5alrfqdl+znI9wwcst/4cqHXUf6U=;
        b=PniYTuToqcFlzrSAizASNXHJvSwKdSvv6R/V0IdHh9Z7fKqoCwERJMmAop+yFz70k5
         x0worcVWV+ClDpVYwqCMvxkw3cmWHeuEi0qgJhaqgxTGfJPrXMGxMgXH7ufdrMaHdw/o
         YmxDKTKCXQQXQ3uh7eyZoHzfS/lxwjmOyKCv/6yfR7+32lr93fzRTpbLa0S+fkYZ+p4K
         2R9Kkx8GLJ5uJpfO4GiPZNQUcLAa3so8sQtruUCZ+1t4Yz8jpHM4FUTqSrK3GPfe8BCx
         jTz+homFiY4VXEG8TX5uF7/uQXLSomFmT09pAjJ1DrQ2Yf6q/Vo7oB7aRCN/N9dhrg3H
         ug5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184426; x=1796789226;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ICAIu5rsNFAEp+o5alrfqdl+znI9wwcst/4cqHXUf6U=;
        b=u25FFpY0PO3HpPEThbRpiAepIHndazrUh7FqrW3N3uEToH43/au0lfN4owb0tdeRZY
         nAojjugs3UVZEOgj+0q7veEyDfXDoY/GykgG1DRssvIE18qwtl4bgHK6q+afc2atmPou
         5KUEv44ZGgAloym1JdRhGvR+FzQ3lHnahib6Ou2qVsqK/62pUqi1XTyaHS4vG828w/HN
         oRftB0QZrovwL/YauEgMsDUXHviVl9AGo+1WssYS6k29iUAiiSFf4IGh9wWsemhi9PoN
         ziQacXg5qlcBPwuK3gMfG2hC/welaEpAt51kyc6gHTmX3lOBDGqwNQ4Zk0AEFlrF01pr
         VgCw==
X-Forwarded-Encrypted: i=1; AL+hErETiJwLzZXdDhrjSGOUXPFuhvIlqVSpCcq1YKU8Na13bYhnY++KlQC3tapuXplNWrjFkWgFeISg/EcpRQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z8GCQWxdtr2fJwjSK2QTDoyen879vOd53wgCdWMd6MlbtJHKwVM
	mvw4dcM1D/YUxWNcZryAC7C4bwblTKmdR9AoadoZTEEvi0HUXJWf+9G+
X-Gm-Gg: AZFdTZdoSjZUAi/69IG/VDLbEiDD5wIO3N/XTJhMxtKj5PHe2fRr59fst6zxJDiQ/Fw
	VUkmYdkI95AD1dlhTxVBTyS0FjjB8dBhAi4q2hgN0x2l3WeJYp57WN64nL6r5Ygzs1Aj2BhMrT7
	vhuMrGsZ9TzzZ/rgXY38kTgXrkBurhpvg7dKrLFTObz1qyz5Q/J4O654EKXIIZCTt8uYkk67ePo
	m7MTj3iS9FDmQfJWbu4nWKzfRd6oVtpORcAWLfJUSM90FrsOREGKY76BYKbol9ofR052WvIblvC
	a9p/7ZaFjESGHP7cj60tLW0nQHw1VMLBw3IdB8C9Ijzl+EpIj5ocq52k/PsSIbjdevDFSgQs72i
	GKXE5iEEcSPtOm7ucpqUejIgTXa7fsXJy5mEi4tYF2/dOmM7oWnrMugEjrkE8hUoSB6dkkSG7gf
	GEvX3VXbPpk6OLA+r8+rdpBhUTfVoXN8Ki6jdsS21KSVcPUvWyXRmMi1dQ+wURLAlEJquQ+r4fT
	rk8J9EWurZZW5w1SKE4EfUn22w5Hf5Z6oZaPj9CMTYA0z8NaDFcQwbnyWnITKWRbCxj6zOI7gL5
	0PiCV6hM1FF2yXaZ9BU1O6wtFYm0S3wdqjgQPjrBEz92TigBuNq9Q3EBoiWi49m7KDoYVEIeJTE
	iZ32goU/5NsvvKv4xnUZIxc6GdiakSl98+6yPAAIMuFcuejSrbknN7FQ=
X-Received: by 2002:a05:6a00:10c4:b0:886:3bd6:fe65 with SMTP id d2e1a72fcca58-8c87b9d0526mr41994300b3a.19.1796184426014;
        Tue, 01 Dec 2026 20:07:06 -0800 (PST)
Received: from localhost ([153.61.198.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm20735054b3a.14.2026.12.01.20.07.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:07:05 -0800 (PST)
Date: Wed, 02 Dec 2026 04:07:04 +0000
Message-Id: <DN9Y8L5AIGLD.W827PTR0U1KG@gmail.com>
Subject: Re: [PATCH v2 06/12] bpf: Don't read user memory without an mm in
 tracing helpers
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "James Houghton" <jthoughton@google.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Arnd Bergmann" <arnd@arndb.de>
Cc: "Sean Christopherson" <seanjc@google.com>, "Paolo Bonzini"
 <pbonzini@redhat.com>, "Jim Mattson" <jmattson@google.com>, "Jens Axboe"
 <axboe@kernel.dk>, "David Hildenbrand" <david@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>,
 <x86@kernel.org>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>,
 "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Chris Zankel"
 <chris@zankel.net>, "Max Filippov" <jcmvbkbc@gmail.com>, "Dinh Nguyen"
 <dinguyen@kernel.org>, "Simon Schuster"
 <schuster.simon@siemens-energy.com>, "David Sterba" <dsterba@suse.com>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "KP Singh" <kpsingh@kernel.org>,
 "Matt Bobrowski" <matt@bobrowski.net>, "Peter Zijlstra"
 <peterz@infradead.org>, "Arnaldo Carvalho de Melo" <acme@kernel.org>,
 "Namhyung Kim" <namhyung@kernel.org>, "Steven Rostedt"
 <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>,
 <linux-mm@kvack.org>, <linux-arch@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-block@vger.kernel.org>,
 <linux-btrfs@vger.kernel.org>, <bpf@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <linux-perf-users@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-riscv@lists.infradead.org>,
 <linuxppc-dev@lists.ozlabs.org>, <linux-kernel@vger.kernel.org>,
 <kvm@vger.kernel.org>, <io-uring@vger.kernel.org>
In-Reply-To: <20261202023920.595207-7-jthoughton@google.com>
References: <20261202023920.595207-1-jthoughton@google.com> <20261202023920.595207-7-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_200707_656829_1CA3EAC4 
X-CRM114-Status: UNSURE (   8.77  )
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
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 06:39 PM James Houghton <jthoughton@google.com> wrote:
> +	/*
> +	 * Tracing programs may run in any context, including kernel threads
> +	 * and exiting tasks, which have no user memory to read. That's not a
> +	 * kernel bug, so fail before the user copy helpers warn about it.
> +	 */
> +	if (unlikely(!current->mm))
> +		ret = -EFAULT;
> +	else
> +		ret = copy_from_user_nofault(dst, unsafe_ptr, size);

The nofault helpers exist for callers that run in any context.
v1 had the check inside the helpers. That was the right place.
Nack to v2.

pw-bot: cr

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
