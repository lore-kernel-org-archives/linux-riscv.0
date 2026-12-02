Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C856C606A322
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 13:33:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MhWFWLXu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=s9+loznD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xVUl5a4je6ITchRwEdqLO6IQhwhK+M7dIchEQcz/+UQ=; b=MhWFWLXuixZnTUwO8I6tOPdZUU
	Fo1LTeHluVTtTPmbCk8R7PWqwTWKsssI3FNHoQFFOt9rp57Ixls8WMm6Czfam8EhQ7Ovwc1+QBuHT
	nCzRHwQ/jtQgxo8if1jBvkHWAlP9CjWZEwU1FClRnMn+nOnHlKLIjQNSuAMZdbAkizBg+/yu9qmo9
	YsHx5Z/j9uCyRzWQR8+lKmAb5UZZBwUYmyLsaVYomuKZsBdcCp+ZdhsnZ8mNm3jNRdG52o2kOv23u
	TGNm+QPchmPly+5tz9cnSAAB4ixBRQAAAv1UB9DOkyza+mVbtC26EF+UdsXZ1iWnVfvNbY/sJQnJq
	yHF/YWMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkSa-0000000BbXm-0BiZ;
	Wed, 02 Dec 2026 13:33:24 +0000
Received: from smtprelay0013.hostedemail.com ([216.40.44.13] helo=relay.hostedemail.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkSW-0000000BbXO-2HYS;
	Wed, 02 Dec 2026 13:33:22 +0000
Received: from omf05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0CD5D12032B;
	Wed,  2 Dec 2026 13:33:14 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf05.hostedemail.com (Postfix) with ESMTPA id 744D620011;
	Wed,  2 Dec 2026 13:33:00 +0000 (UTC)
Date: Wed, 2 Dec 2026 08:32:59 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: James Houghton <jthoughton@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro
 <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>, Sean
 Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, David
 Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo
 Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
 <dave.hansen@linux.intel.com>, x86@kernel.org, Catalin Marinas
 <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Paul Walmsley
 <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou
 <aou@eecs.berkeley.edu>, Madhavan Srinivasan <maddy@linux.ibm.com>, Chris
 Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen
 <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>,
 David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko
 <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya
 Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, Matt Bobrowski
 <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, Arnaldo
 Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>,
 Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org,
 linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org,
 bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-riscv@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
Message-ID: <20261202083259.6a20484c@gandalf.local.home>
In-Reply-To: <20261202023920.595207-8-jthoughton@google.com>
References: <20261202023920.595207-1-jthoughton@google.com>
	<20261202023920.595207-8-jthoughton@google.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Queue-Id: 744D620011
X-Stat-Signature: wzugs7xuad5kfzjkauh7wfc94fk64ioe
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19MRORN6/8+1a4i4bqG8fwkcD3Xf0wZPEw=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=WeM1VafyU081F26uQua432FKgi3xVR7OO1ip5I2sLf4=; b=s9+loznDyGSJ9jaNFlatjjsk4X99OuMMP6j4/NUNAqYSoYAvLTmTbjavJu/QbqaLTmiKz5dXbyVBM+WcK1qEpOy8SYcQmdCeRwYG2CnQRGs6CknrmIzpb6VgMp2qm9NKVMKQZGPdmrNW+2/pdTlEwMF5RaEAOsB5yA13TSXSuMs=
X-HE-Tag: 1796218380-486511
X-HE-Meta: U2FsdGVkX1+mbVAGsuSbuB06S6ngxVQulKjCKCWIPlVBs0cDG38L9kzvXJaw12Qa5x+nqtumE00qPr35US20Xi9Fm72HsobkBMSUudPBic2t5cMrDBDDNr1X2nJb26PFtEvREJtZD5f5lYZEnRmlZ9JtVsOHNHjt2HQ9f0U9wSmHjxNhuVEqLSXMrwS1ckMYno/8VIs8JIMDk4wdL/sLx9Y8N/wdXy54q8UpAkcrtcsqR19uSJ2wEgIuu+NeJJucGMkZT1b3TFIo99qsKKE+cThxwmNJ/m8h1YFqmHbltlywUlhafVRQZz7UkMkrF+nDOZA/JeA84DOIsWAtJTFkVP2ON4YuN42y
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_053320_677857_24162167 
X-CRM114-Status: GOOD (  18.28  )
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
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed,  2 Dec 2026 02:39:14 +0000
James Houghton <jthoughton@google.com> wrote:

>  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> -		if ((unsigned long)str_val < TASK_SIZE)
> -			ret = strncpy_from_user_nofault(str_field, (const void __user *)str_val, STR_VAR_LEN_MAX);
> -		else
> +		if ((unsigned long)str_val < TASK_SIZE) {
> +			/*
> +			 * Synthetic events may fire in any context, including
> +			 * kernel threads, which have no user memory to read.
> +			 */
> +			if (unlikely(!current->mm))
> +				ret = -EFAULT;
> +			else
> +				ret = strncpy_from_user_nofault(str_field,
> +						(const void __user *)str_val,
> +						STR_VAR_LEN_MAX);
> +		} else
>  #endif

Instead of adding all these crazy checks, and then we need to play
whack-a-mole when we add a new one that triggers the warning, can't you add
a helper function for this?

	strncpy_from_user_trace_nofault()?

Where it can be used by places that do not care if there's an current->mm or not.

If you are reading user space for tracing purposes, it may be done from a
kernel thread too, and that's not a bug. It should simply return -EFAULT.

-- Steve

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
