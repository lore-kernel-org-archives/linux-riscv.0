Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6313A606A31A
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 05:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X5K5z3pU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NR/I+Eim
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:Cc:To:From:Subject:
	References:In-Reply-To:Message-Id:MIME-Version:Content-Type:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=r/r2S3nn2HzBkMyYjSV0S8q5Re6YuJORb6Lxor3sZwc=; b=X5K5z3pUhQHGEi/Et5xqoX9n7R
	Ri5VV0arX0TTiG0lUx+PEcWP3UUgukw5m4Iv36NxoiJV8LhV3efO9Jx/HGBCS6q6OZkKLm0Iv3NYU
	HiiPzOKJltDBVjL02Rn6sjIRm1UebOHuOB3bGwVV6BI+yO4XWePCu9ozhvs0qvvXlUtHlgOJI2Nun
	jWdXMUHT5s4fO2gnmDTT1FvbOEwdsa6cAyvGgWVcjICw/HJkTuUiTDNVK6mTBgXf9eEDTMJedDF6c
	YbXzYPynYKQoJIfh8sdAUHTM+Yw2NwsZGvtgcpd4AW2QhkfUkW+O2TJpyzP3g/Kmy8sNBoyjypDXN
	bykahdsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFK6-0000000CVh4-1T4N;
	Wed, 23 Dec 2026 05:55:38 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFK5-0000000CVgg-04V0
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 05:55:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1FDF76128E;
	Wed, 23 Dec 2026 05:55:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62B2C1F000D9;
	Wed, 23 Dec 2026 05:55:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798005334;
	bh=a3wm1MvaQwPbtKHeRPaaWS1aesW2w5SMDy5wX/VNWIk=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=NR/I+Eim61xSUIObcHjn1o+9CwoiUnPvcMUW6KNeUOB3UY8CGJDIoqUJuB6FdpdUi
	 co23KiCnx99Wr2EJFg0aj04ZBQXHbDFywAAgxls9w6CqOiddLFX07kwkok5NWNoqeQ
	 YJFROSkEup069JSE5ztCKcR80HaDg2JtXkKSeTe9ffE6/6R17uCR9ux0NQvVIJuwtA
	 JhoQ4oGYvLBEBFNwadaqxUxgIfkru1XHSWlcZpZYBVc7UBs3bz1gXHtLpw08hzAyJj
	 Eu36U2SzA3yMFuEv4lJMTUalxwSIQqzEsUhCBk93IWgIN2WdVDHqLPgwuRze3VjOw7
	 srCgVSTtSQ3OA==
Content-Type: multipart/mixed; boundary="===============1862267743081451192=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <ae75f9ed257e77243f7610240e907ec6ca48e5427e15c94994368a5976dbb70e@mail.kernel.org>
In-Reply-To: <c410627cf0cc5edbf372ab2c054f80f5e5148ce1.1798001241.git.jorgeekratos@gmail.com>
References: <c410627cf0cc5edbf372ab2c054f80f5e5148ce1.1798001241.git.jorgeekratos@gmail.com>
Subject: Re: [RFC PATCH bpf-next v2 5/6] bpf: Test helper fixups and instruction permissions
From: bot+bpf-ci@kernel.org
To: jorgeekratos@gmail.com,bpf@vger.kernel.org
Cc: linux-riscv@lists.infradead.org,linux-kselftest@vger.kernel.org,bjorn@kernel.org,pulehui@huawei.com,shuah@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed, 23 Dec 2026 05:55:33 +0000 (UTC)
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1862267743081451192==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Test helper fixups and instruction permissions

TL;DR: Nits only: the kern_sys_bpf() prototype might fit better in
include/linux/bpf.h than bpf_verifier.h, and the changelog could explain why
it moved out of syscall.c.

> diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
> --- a/include/linux/bpf_verifier.h
> +++ b/include/linux/bpf_verifier.h

[ ... ]

> @@ -1914,6 +1914,7 @@ int bpf_patch_list_build(struct bpf_patch_list *pl, const struct bpf_prog *prog,
>  void bpf_patch_image_free(struct bpf_patch_image *img);
>  struct bpf_prog *bpf_patch_image_install(struct bpf_prog *prog, struct bpf_patch_image *img,
>  					 struct bpf_patch_list *pl);
> +int kern_sys_bpf(int cmd, union bpf_attr *attr, unsigned int size);
>  int __must_check bpf_prog_seal_insns(struct bpf_prog *prog);

This isn't a bug, but would include/linux/bpf.h, next to the other
syscall.c entry points such as bpf_prog_get() and bpf_map_get(), be a more
natural home for the kern_sys_bpf() prototype than the verifier header?

Could the changelog also mention why the prototype moved out of syscall.c?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/51256755395
--===============1862267743081451192==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============1862267743081451192==--

