Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84AC8606A31A
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 13:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Iysfnaow;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=DrxqxdiZ;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=v+AKyt3R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:References:In-Reply-To:
	Message-Id:Cc:To:From:Date:MIME-Version:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=73K9LLrG9zVIWTLEJZAb83zKOYs9GtE0eaNB4/7c5b0=; b=IysfnaowxMDh4qHtQO+CDWwO9M
	GqsQUHl6A5vuHKXCf6yhL1CoCyU9X7mEstfdohArbbIsjNMtnL56694UNpBBsaD67Go9qsqX8xo0b
	LokWHwaXU7HftNZJig9thQws5CPv0ZoVd59xrixPZNG9y99AAAfueZauUeQXbCw1WpHuTXEuxbfvM
	ogPxq0tn/N5SBBo+7Gx7+CdknzWKLT3KBLvgtEq8Qo5ZmVYExPLYJofihnz6m3NllFKS3/B9SyiHN
	sBLFJyszNNDK8iaKa5XOaD7AQwpPQ/6E1lRZQIE/OzE+BhS3mSUkBRdI+uiAtYKfPsKxcqGZ7MyAK
	UJ3NQIuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjzC-0000000BXy7-0eDU;
	Wed, 02 Dec 2026 13:03:02 +0000
Received: from flow-a7-smtp.messagingengine.com ([103.168.172.142])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjz8-0000000BXxA-03J7
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 13:03:00 +0000
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id E6D6A13801B7
	for <linux-riscv@lists.infradead.org>; Wed,  2 Dec 2026 08:02:56 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Wed, 02 Dec 2026 08:02:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796216560;
	 x=1796223760; bh=9/IJK9IQi2sMfSUf13p3tXoXfvY7TZQPpcMg/xNGjpI=; b=
	DrxqxdiZnilK1FP0mAQBHZGKlgYgweqhQn6Ra/EefmZxyRdArW4QkTEbamBg6VKD
	UtKUn32ryP2c8JW8aZtEYv/VdjV0SZ2X7ysG8XbFnwyIOSUg1CQ/w/fvqIXvlKDG
	SxNmS50JoRWOmTc/X//xoevjUB0s+nlmsMd8EBVUS1BRh7DksT34MRR+sR8KhFAB
	OjcHs8qgMA8THVpwe5nY+o96LvV9z32NI2onpe+/CCozsXlIrzH5zGisnPtDFwCh
	eH3mQBlE//9h6m0q/tnaGtMJ/m69FOmFjaRWjBd3BRaIFACoegSO0SDTggG8o9H/
	8IHZE6xUDIFy7Gsj94HQvg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796216560; x=
	1796223760; bh=9/IJK9IQi2sMfSUf13p3tXoXfvY7TZQPpcMg/xNGjpI=; b=v
	+AKyt3RqZPc+f+5l2d4pjV+aiH5hBMHhgmPLtvu231uKIOHg4slOcTNeTkH9FIu8
	b+SM3tmSZnpKt3Ep4BCRxeOoODYdKOL/tz9dfxdAtWB5+Vf1bX7l/CiLvUfNXpjn
	6CVnIUNoMF6OiDEBT8e+6roCpXtg5hzfzUhlRQSN/239TXxOPcpk1f1v0951Vq5Y
	/1KyFZOfUXRjmLvjWYgFnXaN1zupWJJaGu6wBScy79FUMbr9VBooh3uS6rWDbXvE
	4il1mf+aAX8Y4mYXBZyGZj6GsafK+5rw104ilcXA11vszsgm95fz3l4s1tZH/r72
	8gNC/6AOUKArre/K/t3OQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796216560; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmc+;
	s=fm3:rsa-sha256:Bwhyydo9095+QhnxMlsKwNBrxcURPP0JYN5TbCGoMXLfd2c
	kHobfa/pDKEA7udCPg8u8UvN+HPfc6n+xkkqy7YHR6RfwkZrLSImuNYN1DFph6oB
	HjNFDdjXWy7Z2nO/cphiNjF/9BiukVeJhBw2BRKX+vBhR6SvnCWcKvWe7TfFVoDo
	qSlL0vv4mAWP2dQ7+hwZTK86GYTZO5wcnlZ90CuAJxONXMH7v+fQUogl8dP3dhj/
	A29EibP9SnMIJkh/F4/C0HAWnLcSIYyDzvIgEC0PIsNrcYx3YvvH87CGqgkLGBnf
	FsCNMFF6guOCuGDHaaEl43tsuEFCyV7E4sT9yWA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:jCLoQLoV5MS6Nd4eYahFuc7OtU+ezT8n0HGoIeKAnIw=:m9RlZYhnmQfg6KfBh7/KkP96RGAP/CmkWNXlaOZ6EjA=;
X-ME-Sender: <xms:4xYQayNbckU3AVmBOglDa_82Eq22SZBgsMIktwfVXxPK-32hd8-X2A>
    <xme:4xYQa7wTZYniiV4ke37p6zgE9rzCCsZQhwJR-jE2N8Mo_DIEn1XjPc8dWVPonR0p1
    DKJpRT-JOWxCnU-QvmcqeYpuh2wdLrbsOtnD33U0XYG2F4NEZTPxsQH>
X-ME-Proxy-Cause: dmFkZTE6rcEl3VN3Sh7oFHz0l8U3C7nldpd1EAl+fQ3vs0OZn7tKs5ADtsxPCtsJrlFXh/
    uu4YQR2I3vxboxosuASTQ5Sug04uc+2lxedqCMkivctIYEPbBQaP26vEeqyM3Tic5/XG0t
    ouS5XAsMwdK/36nUgnpCVKwcfmNhcBndwdjFB/9WDLI04KjTn1C5fo/m/I9u921w2phGpv
    4IYJcttnPR6X27UrGVFlwU9gyhiAAy0bjZZhwNdydjt3Dt/NuP5r23oTuTxVEPUP4yo/Y0
    EMUKs1HTGxa4ucSaOoliX52Bn2+q/+1j9X4wSO/slHZZAcIuDbBI1qf3Mn43KrbFZvL+BS
    AuYKT1xYeDoFrMDVNnRqvSLu8z420/g+DCcKHTWtqeJ8vJqmJdGZrD8D9Q94KYIJLnJEYN
    N9J2CaSsqygg6dqBCzk66T+Y9dmV2J6iGuuoICYDKvJvxho0VCw+Z2hcfV835Icm0iHH7Q
    bmXRbPcd11OhX0HoNR8Res4r37BCLXX0Xx8cDNjskSu6iR1afQp0Gdz3zZZZMKH+PgAdzE
    gvrOxzVydVfhPtEPeYV/z22CVU7DwvQzJ0a4DZr5OqRGh6VuEkyrKMboOb6B15Y4HKPQno
    EstLGJbYQf/WDvXdj6WHU+tvcfaejaoC+SLCWs7nBeB0vE32kiqXBn88An8A
X-ME-Proxy: <xmx:6RYQa74YB1TC9NXATHassoP3YYdLIqfwjnqCQUWulOX8aqlvAiBpiA>
    <xmx:6RYQa_Js3JFpdskpGlRWBgeXH81_r1oa7gL2hmpo8j2WwyHOrsKQEg>
    <xmx:6RYQa7nGnA65yvnoVQ3P8TCoEsDNJvXNrhaF9wuNXEGCM6MxnU89tA>
    <xmx:6RYQa9X8a0EtcfSq7_zzHC3ypStKPYXixrH2xoqvLRDeq7K2os4mvg>
    <xmx:8BYQa4pLYL7V_axr4ux7uPhIWYaPTYAOpHt51ncqIaerSt0lLAYxmYQc>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id E664732A0099; Wed,  2 Dec 2026 08:02:26 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: Aosl1Dtb0UaR
Date: Wed, 02 Dec 2026 14:01:46 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>,
 "James Houghton" <jthoughton@google.com>,
 "Andrew Morton" <akpm@linux-foundation.org>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>
Cc: "Sean Christopherson" <seanjc@google.com>,
 "Paolo Bonzini" <pbonzini@redhat.com>, "Jim Mattson" <jmattson@google.com>,
 "Jens Axboe" <axboe@kernel.dk>,
 "David Hildenbrand (Red Hat)" <david@kernel.org>,
 "Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>,
 "Borislav Petkov" <bp@alien8.de>,
 "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org,
 "Catalin Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>,
 "Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>,
 "Albert Ou" <aou@eecs.berkeley.edu>,
 "Madhavan Srinivasan" <maddy@linux.ibm.com>,
 "Chris Zankel" <chris@zankel.net>, "Max Filippov" <jcmvbkbc@gmail.com>,
 "Dinh Nguyen" <dinguyen@kernel.org>,
 "schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>,
 "David Sterba" <dsterba@suse.com>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>,
 "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "KP Singh" <kpsingh@kernel.org>, "Matt Bobrowski" <matt@bobrowski.net>,
 "Peter Zijlstra" <peterz@infradead.org>,
 "Arnaldo Carvalho de Melo" <acme@kernel.org>,
 "Namhyung Kim" <namhyung@kernel.org>, "Steven Rostedt" <rostedt@goodmis.org>,
 "Masami Hiramatsu" <mhiramat@kernel.org>, linux-mm@kvack.org,
 Linux-Arch <linux-arch@vger.kernel.org>, linux-fsdevel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org,
 bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-riscv@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Message-Id: <a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fastmail.com>
In-Reply-To: <DN9Y8L5AIGLD.W827PTR0U1KG@gmail.com>
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-7-jthoughton@google.com>
 <DN9Y8L5AIGLD.W827PTR0U1KG@gmail.com>
Subject: Re: [PATCH v2 06/12] bpf: Don't read user memory without an mm in tracing
 helpers
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_050258_375763_11ED92A8 
X-CRM114-Status: GOOD (  10.20  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026, at 05:07, Alexei Starovoitov wrote:
> On Tue, Dec 01, 2026 at 06:39 PM James Houghton <jthoughton@google.com> wrote:
>> +	/*
>> +	 * Tracing programs may run in any context, including kernel threads
>> +	 * and exiting tasks, which have no user memory to read. That's not a
>> +	 * kernel bug, so fail before the user copy helpers warn about it.
>> +	 */
>> +	if (unlikely(!current->mm))
>> +		ret = -EFAULT;
>> +	else
>> +		ret = copy_from_user_nofault(dst, unsafe_ptr, size);
>
> The nofault helpers exist for callers that run in any context.
> v1 had the check inside the helpers. That was the right place.
> Nack to v2.

Looking through it all again, I agree with this now, as it simplifies
the rules. If {copy_from,strncpy_from,strnlen}_user_nofault()
silently fail on !current->mm, a couple of patches in this series
are no longer needed, and James has checked the remaining users
for correctness.

     Arnd

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
