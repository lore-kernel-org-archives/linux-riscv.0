Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16198606A332
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 17:29:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nM7Zyy3O;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BryKaatn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2sNsyY+/V2+c4goSuy6BkTcw7TUzNe9Jx5oXdTKopus=; b=nM7Zyy3OPkQfV5ABoEnSomrNH0
	6cEv8z+VXDSb03tjVCM34bDeIel+LYDNpKgHGlyZDeGArXQGADx5snbMQhWAUjJ+D22Ga8ciLyjLW
	s9KPRDBsm4qyYOwoTnurH68AVqsEBMN5aAXBS0YfTrw0L3z39oDntIuBojoavJYe2GWXSCo4P1t1u
	xko5UQDek8ffl9Kc1CDjD2pHiaS9gNkUruMNC+T0AEL64P+C8uTl19+S07lmKy3A9T47wSk8TqgBJ
	cqBI4LUgWRsRxlQT+9ZiVDw7u9glwGdsoPjRdLFDuC3CWpxqBrePc6F6hv84RxxDm5AumraZxT35l
	pTjMjXbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYo8f-0000000CMm8-0KLC;
	Wed, 02 Dec 2026 17:29:05 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYo8a-0000000CMkX-48Kr
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 17:29:03 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso135947975e9.1
        for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 09:29:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796232539; x=1796837339; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yZSoTVHN/Pi1Ab+vqq+A8ChSxn9Jqwmgx3qN8Pp8pZM=;
        b=BryKaatnBdQ3iPj1k7JtT/TOgd7vl+KZzF3K/GMl+nCHD7q1jdP0VY9NBDVvcEo3As
         fkMN9ZCaSi+zUneokASCSPTNMjFWCPZbkJ8e+WJZtNyXgv3H6cFUHAoKC8aeqFz8ZztG
         rgZp062EVU2P71qWmgJgAZvMr4eDlgv6RSxq0HxsfW8IQ2rf9nwiabMQkeZy7BkZgeuh
         7axRcEn/Uaw14P2nPh7eH9EILYj0EixSTRjnhP3qiJahAJtDCAEV55TlpxlC1WvWUmIp
         S2m4968ZSBLBFmP7jMAJ5aLVwTI93bp2GPavpOmXf1qhgvt+HTEzGaSUADURRV6NXroG
         EfCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796232539; x=1796837339;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yZSoTVHN/Pi1Ab+vqq+A8ChSxn9Jqwmgx3qN8Pp8pZM=;
        b=uBM/01zxkGovIl7FX0x5bm/1mk95D4L+t7l3pfFc5Q+UjhTxxfpt6Wq5w9a3lfdQTy
         S1pJthlFNQyc+PjWUdFbHu+6C3D576hJaOAngtba4wzn+cIzZuPV9dBTwWSYFAjuH1wA
         hsKDcZQWboWqcacikcyPyHtIjwvusKE+0PXsJkdbzfI84L25UUD3Db9Dnac6EAzVekmH
         GPTnOdbwPwACeuHZOHB8K9bTQ0GKWrBFPujFTQdGl4je5gDkIxCrf2BXZXNN8qVaem5T
         AfmobLRjV4JgKKZXxm/B5Yr1X4fW/9iZ/3FOJyEelWhFXSGqaezvvGmumkgNPK6CPCGS
         C9lg==
X-Forwarded-Encrypted: i=1; AL+hErHN24tv3pRm65kf31MUefU2OfixNm3pBr17oKuoLQSUOaRBwGACk/rlT7cFevrmwZyyTyC0BC5sjkrRZw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/LZdbkCeoB3vSlGjDQZsJ0JlxAAHyjfUo8OF/Qp17ZW1QWOe/7
	Q+/tgz1fz+5iFswELQXvS4DbaClEWnOgOfhZ2bLKI5oLpnFnlpj5j0ss
X-Gm-Gg: AZFdTZexGXI/Iz/LVGZKX9IOspPgV8qfxBHc7AGZuIpUoA84BzYT67fwDF3dWel2dNS
	dlvzbhu9s9n2knzudWBw6ATqsIjHjY7gADMnJRoSRIrBVB0f74bchUN4uWXJy5gHWtUJZ1V+9Ww
	eQNV8mYcDetiWy7L/tXjonsaaoS8Wrl6LFU8cSy+YZ0grgdgayxYHAWd3PJiJJgmcXABUP3AD3q
	Pc/ooSrHituSzs41z1USc1dq/fyYQGYuUQsXDg53tT0w6WZIvF8GOlXg62OGil2xuSJCaIYjqj8
	kZJ0j/B8plDrzIw05ngEBfVQv0yI3XF5E9HVl6XTfWSLm2TVPSCa6s/6gwCEcgNUjqZvQwOyy3e
	UlprEN5WIoGjEeayI9m3C5MErjWsmZgLEDIJbnxLIDSVZGBGSuHZ9mvepXlBo3ZkNAGi7b3sG4L
	3ikjEMlTKb9n0Ls/mAX8Yp7CeVyZGHiPwEpRfBSSCWvmD64D1LPwkzrYftNq2NhnCia0XnwikI4
	pLZhUPaG3GuDpg55Jtu+4wGCVyqSCRWKQOVeWyqLrX16b3sFiVC5EREA/bBES/n+y2jddjEMizb
	rItnuT1Ct1/BbnfmC8lkx+QxnOMf4JEaPaVoqi0rEbY4AaenOM50jyDdAnoUp+29
X-Received: by 2002:a05:600c:1389:b0:4bb:6519:477e with SMTP id 5b1f17b1804b1-4bb88813b35mr834255755e9.17.1796232538885;
        Wed, 02 Dec 2026 09:28:58 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm1882605e9.10.2026.12.02.09.28.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:28:58 -0800 (PST)
Date: Wed, 2 Dec 2026 17:28:52 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: James Houghton <jthoughton@google.com>, Andrew Morton
 <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Arnd
 Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo
 Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens
 Axboe <axboe@kernel.dk>, David Hildenbrand <david@kernel.org>, Thomas
 Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
 <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert
 Ou <aou@eecs.berkeley.edu>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, Dinh
 Nguyen <dinguyen@kernel.org>, Simon Schuster
 <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, Peter
 Zijlstra <peterz@infradead.org>, Arnaldo Carvalho de Melo
 <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
Message-ID: <20261202172852.4b1c5227@pumpkin>
In-Reply-To: <20261202083259.6a20484c@gandalf.local.home>
References: <20261202023920.595207-1-jthoughton@google.com>
	<20261202023920.595207-8-jthoughton@google.com>
	<20261202083259.6a20484c@gandalf.local.home>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_092901_045061_18324506 
X-CRM114-Status: GOOD (  25.57  )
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

On Wed, 2 Dec 2026 08:32:59 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> On Wed,  2 Dec 2026 02:39:14 +0000
> James Houghton <jthoughton@google.com> wrote:
> 
> >  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> > -		if ((unsigned long)str_val < TASK_SIZE)
> > -			ret = strncpy_from_user_nofault(str_field, (const void __user *)str_val, STR_VAR_LEN_MAX);
> > -		else
> > +		if ((unsigned long)str_val < TASK_SIZE) {
> > +			/*
> > +			 * Synthetic events may fire in any context, including
> > +			 * kernel threads, which have no user memory to read.
> > +			 */
> > +			if (unlikely(!current->mm))
> > +				ret = -EFAULT;
> > +			else
> > +				ret = strncpy_from_user_nofault(str_field,
> > +						(const void __user *)str_val,
> > +						STR_VAR_LEN_MAX);
> > +		} else
> >  #endif  
> 
> Instead of adding all these crazy checks, and then we need to play
> whack-a-mole when we add a new one that triggers the warning, can't you add
> a helper function for this?
> 
> 	strncpy_from_user_trace_nofault()?
> 
> Where it can be used by places that do not care if there's an current->mm or not.
> 
> If you are reading user space for tracing purposes, it may be done from a
> kernel thread too, and that's not a bug. It should simply return -EFAULT.

Is there anywhere where it is valid to call strncpy_from_user_nofault()
when current->mm is NULL?
So the check could be moved inside.
Unlike access_ok() (and friends) this is a slow function and no one will
notice the extra check.

Thinks more...

I'd also have thought that kernel threads won't have anything mapped for
user addresses, so the access will fault, the fault handler will see the
flag that 'nofault' sets (or itself check current->mm) and return -EFAULT
instead of trying to fault-in the missing page.
So the extra check only affects threads that have mapped user addresses but
don't have current->mm.

David

> 
> -- Steve
> 


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
