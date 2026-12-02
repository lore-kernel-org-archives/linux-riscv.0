Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 357BF606A335
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 10:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tEnC1MQ7;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=k2XFz0c0;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=bZgOWKPd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:References:In-Reply-To:
	Message-Id:Cc:To:From:Date:MIME-Version:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=e3tpLLC95mYfCnEnM4m138qmIi4zZCHKj6FGAh1dBtY=; b=tEnC1MQ79j35fZXBQ4wgEvalhc
	+YEZ3KvTVcU6T27gppJ2HNYYTMlQywEO2s7ulq9SvvfPYQ5xAW8VXB/cHYCyyHMLjeVmd8diKYfFF
	m6qMlz6HdB+UNG7XQSI+kcjYk2Pyn5iKEEdlnbzimmOkOadgM1uHs/TyxSXSlOp1XxU6A845Pnq3p
	7OPcgRmkdUlz5MZtm2Qhjvnvni8rknzH44LRY5KEczr4oRJxVJ4927REU42GuezmsmsN50gssqBN9
	ND9YCO9eYnI+SN7eP4J8zMl/rBxWR5dBawz+dVbz7aG5R9XSZHO8VbVXxPc/fgcveJiQzi+/Byr8k
	7IjOLgvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhML-0000000B7Mg-00mn;
	Wed, 02 Dec 2026 10:14:45 +0000
Received: from flow-b4-smtp.messagingengine.com ([202.12.124.139])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhMI-0000000B7Lb-1lpM
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 10:14:43 +0000
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id 9FCA313002E9
	for <linux-riscv@lists.infradead.org>; Wed,  2 Dec 2026 05:14:41 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Wed, 02 Dec 2026 05:14:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796206461;
	 x=1796213661; bh=6/HZZ71ItkKa4usOtwtj0wexN2+YafoXuu+gkEeM69U=; b=
	k2XFz0c0Y9yPb4Nb97PKIIUj/QJqqZb9+gtRz5ypPd9C4w6ahQpfNGKMyqJ1AcHN
	MJow+97sruxEl5h9o5VJ1Qd3ONUiQhFVLSolxcA3ZpivWVUMhcgLHzXhCouj8l7/
	OOuar4b4J9gaEOYntuVxMc5//vXtwduYCw9Vtm6IctYXTjVYVWzAIExavIEJn0rl
	O+U6LD3XQNVjWqjL8DmKooBJZTRXvY+ysjgmms/k6tH37QePMghJzWjSMf6JJ7QY
	gi5FEaTWWZFg0ZH5MbyHtFDjLnVb8u2C2sopek0EQo7cNo2KqAMrCsW8Y/26w6HK
	BySZqlUSuyzWUxk+PHVCGw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796206461; x=
	1796213661; bh=6/HZZ71ItkKa4usOtwtj0wexN2+YafoXuu+gkEeM69U=; b=b
	ZgOWKPdmEBR6FUX3s6yxiMgsCywL/vyp2VZ9ZfwME87mEgo+y5G0aVXhbp52Hfl1
	3dH8Ca21ZF10GyUqZ+iXHsbVhk13H07WUZG/CiHPV2vtP/oApaoNbrAmGXy63IQN
	uQOl/RXgSBMyigvbNHQiALbX7uu2aP1Mzj1lLLhtUIYhIDu3YT47Qvp36mMmNxTc
	i8CmQRDCKPHD5v3k4A20POFOReBlkqXFhZk9QMX6JmnsSDNdQw9B7pP9ORJX8QZB
	8pXEr2hCLqVXvpeRaKUIIWYBWl9vycdJTiJ4RS7OaoFhWL/inXXBLxqO5GjJ/zo8
	bOplNeLyXI9jknHWa7ZFg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796206461; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmc+;
	s=fm3:rsa-sha256:m5fTFReJIiUwxSpfSbC7UjdLIcFpBhBd/a4fgjd7Aoqre94
	XhNRA6uifhS/2m7xcL9u2vjiodn7mrYD4jnyW7sMrDRHE/o9j7vzaCnWQjLCppZH
	mBBp22LClrF0py4pM4uZpRGtbaku5eNGSL8Cg9bnSPv53Mt8aHCroEWoY5wUCy31
	89iBGXqHo0HQOCajy111rsw2UtTTAKvE64IGE7u9b6EM5/UmCYa4G0figBnwUiE9
	YADkuyh8MR9DJrhakBEjO6yvMDq/MPsc42NIk3UxVy83DhQBot2JTt4OQUfzC9on
	Xu746svCwoNIkaZhPxQFooosEFCgzrb2AgOgpkg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:4KpaSy2/iodt+y/d7EMvOEEDqySHIY+J58iMjnsg8Nc=:vS+Z7fIpqmfOj4TA66pIPFcvS1yf26/lGiDxD7RKgJ8=;
X-ME-Sender: <xms:cO8Pa_ozdqXopgN44zaUxqfOtJmBLVs_JsRJDjefuz09tcd2LidNJQ>
    <xme:cO8Pa0eRDTh_DTQXL8-MEr91zSfQBZbPkvarIi-Lw9Yx9kZ9B233WSybUI9Wejm9A
    5K3s883BozxxkR6Ep0LFlsZk3caWCRZNcRmEL7q7cHuHtKIfjNYFngM>
X-ME-Proxy-Cause: dmFkZTERGTMJQGctYk8j+JN/q13HAUX55r4Owc3e4+4QjHv44jV9X8JDSgLzRfohX/Nz4+
    dn9c+XFNjOPnFzygunxlsfAPEm8OTkRxBJAUx64WQ2rQzxG71VuWLHDpjxKXTsPOCqQ4ra
    yRbQZuafKYUu5GXB/xuz9QC77n6J/Xrm35Ut+BiyzgdW69kItJOzhRsWih7A9spVmJEVbm
    IL9OPs3qVdYUQ4eak5Gp87P7Ktp8Q9wEgLZJXjOP4Z2H8SAQ5rssnmazKTh+fhel5qCzUD
    e/I+VAw5s+qU6FKiKBR/yYkCQ9iG/1lxeIOxqbrWW7A1jTafdYXqD6J1cZVNnjpVOYVVV/
    STArJUfEg3yyw/9znAFdPYgZOPl9hU3z6rcjUhaPuob9wUqUpAk65AvalP1KSh0rGtGwfb
    HIe3uoM7nN2nmXgi6Vvv389GF/3DtPLFOylQrdOkxtc3aLvhZbI8Bt0WnHu/6Ix7ujrj6a
    3xOfQT2wmC5v8saHY6Um3UybiDzSLB/ALCEeqGOtvwhqhZ7JIPr8SB7zU8cOe2jg77aapx
    tDXtcaFqWo28j4orQOASmkxWr5dICFi6QcRQAgdkkA6AZPCCtluEf0Q3QCbLQuX56KvotO
    LA1Jcvv7muJSAX+4Z/8r9Rs45QYezCOqoW+gRRd1F2NNOnVIU2xauvRzA70g
X-ME-Proxy: <xmx:eO8Pa617vs35Lug0fYU6LItF9XOAS3tUe8gKdAVSYCC2DUKYVUmRAg>
    <xmx:eO8Pa7VGKJ47zl9dFmDBMYfdJXkWtt-99swi_RoBY1cvoxmEb7sj6A>
    <xmx:eO8Pa8CwUUpJWDg6abPmPI70fmvnF_OAl4G_fnU-W6AHTilh8VweAw>
    <xmx:eO8Pa9DrKQiBWNChWtLdN4LUXw0CXL0M-Ckg58kM2fkKmOZXOwc6Ew>
    <xmx:fe8Pa2nhW9lmTgytIhyOtTHGkWjzv_JAvyerMADVxpgvcLNfrlH4xW9p>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id B94E832A0099; Wed,  2 Dec 2026 05:14:08 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: Ar1eZHMG_OgJ
Date: Wed, 02 Dec 2026 11:13:27 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "James Houghton" <jthoughton@google.com>,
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
 "David Sterba" <dsterba@suse.com>, "Alexei Starovoitov" <ast@kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>,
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
Message-Id: <9bde8682-9327-4ef4-9824-9264bdf95d9a@app.fastmail.com>
In-Reply-To: <20261202023920.595207-8-jthoughton@google.com>
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-8-jthoughton@google.com>
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_021442_503119_FF77A58B 
X-CRM114-Status: GOOD (  16.49  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026, at 03:39, James Houghton wrote:
> Probe events (kprobe, eprobe and fprobe events) fetching user memory,
> event filters on user space strings (filter_pred_pchar_user()) and
> synthetic events with user space string fields can fire in any context,
> including kernel threads and tasks that have already gone through
> exit_mm(). There is no user memory to access there, so these accesses
> should simply fail.
>
> They currently call the user nofault helpers regardless. Without an mm,
> those don't reliably fail: the user half of the address space belongs
> to whatever mm happens to be lazily loaded, if any, so the event may
> record another task's memory.
>
> Check for a NULL current->mm before these accesses, and fail as if the
> access had faulted.
>
> A NULL mm here isn't a kernel bug, as these events don't choose the
> context they fire in, so this also keeps them from triggering the
> warning that a later patch in this series adds to the uaccess helpers.
>
> Each of these has read user memory without checking for an mm since it
> was added: user memory fetches in probe events in commit e65f7ae7f4da
> ("tracing/probe: Support user-space dereference") and commit
> 88903c464321 ("tracing/probe: Add ustring type for user-space string"),
> user space strings in event filters in commit 77360f9bbc7e ("tracing:
> Add test for user space strings when filtering on string pointers"),
> and user space strings in synthetic events in commit 0934ae9977c2
> ("tracing: Fix reading strings from synthetic events").
>
> Fixes: e65f7ae7f4da ("tracing/probe: Support user-space dereference")
> Fixes: 88903c464321 ("tracing/probe: Add ustring type for user-space 
> string")
> Fixes: 77360f9bbc7e ("tracing: Add test for user space strings when 
> filtering on string pointers")
> Fixes: 0934ae9977c2 ("tracing: Fix reading strings from synthetic 
> events")
> Signed-off-by: James Houghton <jthoughton@google.com>

Reviewed-by: Arnd Bergmann <arnd@arndb.de>

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
