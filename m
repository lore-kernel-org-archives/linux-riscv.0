Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD62606A32C
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 21:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZsBX2wIB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LIEkPE1v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:Cc:To:From:Subject:
	References:In-Reply-To:Message-Id:MIME-Version:Content-Type:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0bzvWJ6d6SAxP+NMToEdLCKT2J3FxWyRqQTXEKUr7Ws=; b=ZsBX2wIB8XFL44UzsW2eDBSuqz
	jAcO9n8NuLU/wIK0Fw7TJfOldMXalOIlw/R7tgHV0qwohj6dEHSNn6WK8u3r/Ue8QX2Bk3jGI5iOI
	psEBNqfYC9X18j5eh9HB2vdcHKM/lV2q68ECsMGjkTcRGmrk+FneY+RNR925/JCr+emmZ3OQaqwUX
	2qCfZ6zQ3NUhCF7LA0j27jRQ99XjNHQkY7VGVPzvttVFbqT42CRClDbRLogrN28IWu/Vmz0qTSrRN
	0mYTiLFhbXeO08SroGrVLna8xBjGLbiDLfmrMoSLX9Mm+isPuawwxacjDktDAt9XiHazaC//fNnUw
	0mYJdUAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYVib-00000009UoI-2EtT;
	Tue, 01 Dec 2026 21:48:57 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYViZ-00000009Und-3BG4;
	Tue, 01 Dec 2026 21:48:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8167240445;
	Tue,  1 Dec 2026 21:48:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2181C1F00898;
	Tue,  1 Dec 2026 21:48:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796161735;
	bh=tmH60Fyb9fscUCSflJKG9znLW42gnpsj+2jdIsoKi6E=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=LIEkPE1vGgjBb2ex7S7h25fdqzUHwiR4e53EIDbJ7OFYRwmQTW4qpQm0MvkxJSnHd
	 eRvXu1g2OsKu6LlOUg+EAGg/H5WPlwNzFkHuo2EZ8ivk5c9cCokv3U3uxfvzsk9MR+
	 UFCyLP82O9ENPxah4l+CYuN73nGr/XhAXgd+Zd1SvL1vhDQf9Xy+vTuiq02nPt3pn4
	 AeV040vRzh9b6P5J+FVjZi7fbzbwaOgPtiUDvSZBFXGXsyPb5NSUESSYZRMO+6B2iN
	 zGJgNcdsZLcd0HHvfkglGpOFWj16NlId7bLyA8gDQy2O8N/6lzKh59mUN/wwcYjDQT
	 4TT5bAo4UJInw==
Content-Type: multipart/mixed; boundary="===============3227720252816238364=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <c66da142fa61e8dc93688e93a74bb78d8248bf2e50f2ce4b5e8867b1d8982e21@mail.kernel.org>
In-Reply-To: <20261201042201.3199928-22-song@kernel.org>
References: <20261201042201.3199928-22-song@kernel.org>
Subject: Re: [PATCH v3 21/22] riscv: Mark helpers called from noinstr code notrace
From: bot+bpf-ci@kernel.org
To: song@kernel.org,linux-kernel@vger.kernel.org,linux-trace-kernel@vger.kernel.org,live-patching@vger.kernel.org,linux-arch@vger.kernel.org,linux-arm-kernel@lists.infradead.org,linuxppc-dev@lists.ozlabs.org,linux-riscv@lists.infradead.org,bpf@vger.kernel.org
Cc: rostedt@goodmis.org,mhiramat@kernel.org,mark.rutland@arm.com,peterz@infradead.org,tglx@kernel.org,frederic@kernel.org,paulmck@kernel.org,catalin.marinas@arm.com,will@kernel.org,maddy@linux.ibm.com,mpe@ellerman.id.au,npiggin@gmail.com,chleroy@kernel.org,pjw@kernel.org,palmer@dabbelt.com,aou@eecs.berkeley.edu,alex@ghiti.fr,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,ojeda@kernel.org,kernel-team@meta.com,song@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 21:48:52 +0000 (UTC)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3227720252816238364==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> riscv: Mark helpers called from noinstr code notrace

TL;DR: Possible incomplete fix: two plain inline helpers in
cpuidle-riscv-sbi.c, run while RCU isn't watching, may become traceable by
ftrace/BPF fentry once inline stops implying notrace.

> diff --git a/arch/riscv/include/asm/cpuidle.h b/arch/riscv/include/asm/cpuidle.h
> --- a/arch/riscv/include/asm/cpuidle.h
> +++ b/arch/riscv/include/asm/cpuidle.h
> @@ -10,7 +10,7 @@
>  #include <asm/barrier.h>
>  #include <asm/processor.h>
>  
> -static inline void cpu_do_idle(void)
> +static inline void notrace cpu_do_idle(void)
>  {

The same cpuidle code has two more plain inline helpers that run while RCU
is not watching and are not covered.  In drivers/cpuidle/cpuidle-riscv-sbi.c,
__sbi_enter_domain_idle_state() is __cpuidle and calls:

	ct_cpuidle_enter();

	if (sbi_is_domain_state_available())
		state = sbi_get_domain_state();
	else
		state = states[idx];

	ret = riscv_sbi_hart_suspend(state) ? -1 : idx;

	ct_cpuidle_exit();

Both sbi_is_domain_state_available() and sbi_get_domain_state() are plain
"static inline", for example:

static inline u32 sbi_get_domain_state(void)
{
	struct sbi_domain_state *data = this_cpu_ptr(&domain_state);

	return data->state;
}

Their out-of-line copies are untraced only because inline implies notrace,
which is the situation the commit message describes for cpu_do_idle().  The
compiler can emit out-of-line copies here as well, since __cpuidle callers
carry __no_profile and __no_sanitize_* attributes (for example with clang or
KASAN).

Once 3c5bdbf65e31 ("compiler_types: Move notrace from inline to
__always_inline") removes notrace from inline, could those copies be traced
with ftrace or BPF fentry while RCU is not watching?  That commit does not
touch cpuidle-riscv-sbi.c, and no later commit in the range seems to fix it.

Should these two helpers be marked notrace (or __always_inline) along with
cpu_do_idle()?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46748297297
--===============3227720252816238364==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============3227720252816238364==--

