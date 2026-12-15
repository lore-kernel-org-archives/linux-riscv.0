Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF21606A31D
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 13:42:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VtT+sIHV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GnhtiKSF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aJB6pXcp3+dixO7tA86a0ThpHA6yoR9l37HuzmveLjA=; b=VtT+sIHVvvOi4oZyGGnNosEZZ8
	zetrvORnbnl+aI4eNohQsCAWvR5xplKJFUwaKo+5t76tPS4ujTYpuWqRfm64S8cqzYYzwgSVJeVxU
	k3QFiS5tbmOuYmIIpZI+JmR41uP+TuuxHh921Oq5swr8r2ULJkgel35mgtZJgZ7zAkw7mBPHx9QQm
	7/T7KeU0iaLI0z7tqC6juDBwM4TgDnCntf4H102sGT0LVvFZ6t/LKtFrncYWbfeFWU2FmjB5NSlTO
	g5Q0FEBuoov0FMvZ46UFDNZ0UZwEEtBNDLc8VA0poi8y7oz4O5x8WAzDK4nyLDVnkag9oJzi25Cit
	QeLYxJQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSnl-0000000Ah2K-1JNG;
	Tue, 15 Dec 2026 13:42:45 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSnj-0000000Ah1K-1jce;
	Tue, 15 Dec 2026 13:42:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D969F4344C;
	Tue, 15 Dec 2026 13:42:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE85E1F00936;
	Tue, 15 Dec 2026 13:42:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342162;
	bh=5LVGA2RXsy67xCCNkgw7IS8IID1cqZt+Vcoa0wfYd8Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GnhtiKSF2rrh5cXaoY2/TujefuWGr31+vAJbFXX4Z9xvQsVVgDITegrYD4O2b5uDa
	 N51WChf4EqkOf92CYsbKtuA4HPM5NMXycEylPoa82+qi/5Urw1BA2b1wJRwhTIzz0h
	 0TvrQtOhNn9GB3METpVOqYwzRWc2cK12Ycu76WqhTUzuPinok+9D2+6PCcNXo9/DPM
	 S184jtN12x+D+OgobOWkRGv3Vst+CSpyb7NmlF15hgCzvZkSh6QbSkhAquBOvUqQiA
	 gLb3zmEUEiiOU+tMf58qF7krlnFKhKJhgQtAiQxk20jvtMlM1OWhRhj75I3j1Snwlp
	 WIGEJ+bqmY/qQ==
Date: Tue, 15 Dec 2026 07:42:36 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: chleroy@kernel.org, catalin.marinas@arm.com, sshegde@linux.ibm.com,
	akpm@linux-foundation.org, shradhagupta@linux.microsoft.com,
	sohammetha01@gmail.com, yeoreum.yun@arm.com, arnd@arndb.de,
	tzimmermann@suse.de, seanjc@google.com, bp@alien8.de,
	piliu@redhat.com, mpilaniy@redhat.com, pjw@kernel.org,
	me@linux.beauty, linuxppc-dev@lists.ozlabs.org, kas@kernel.org,
	linux-kernel@vger.kernel.org, npiggin@gmail.com, tglx@kernel.org,
	dave.hansen@linux.intel.com, gaohan@iscas.ac.cn, alex@ghiti.fr,
	thuth@redhat.com, rppt@kernel.org, kernel@xen0n.name,
	palmer@dabbelt.com, leitao@debian.org, guoren@kernel.org,
	sourabhjain@linux.ibm.com, maddy@linux.ibm.com,
	mclapinski@google.com, will@kernel.org, tangyouling@kylinos.cn,
	graf@amazon.com, devicetree@vger.kernel.org, Yeking@red54.com,
	blum@kernel.org, pasha.tatashin@soleen.com, mhklinux@outlook.com,
	x86@kernel.org, ben@cressey.dev, loongarch@lists.linux.dev,
	ebiggers@kernel.org, baoquan.he@linux.dev, coiby.xu@gmail.com,
	chenhuacai@kernel.org, linux-arm-kernel@lists.infradead.org,
	kexec@lists.infradead.org, bradley.morgan@linux.dev,
	linux-riscv@lists.infradead.org, prudo@redhat.com,
	mpe@ellerman.id.au, rick.p.edgecombe@intel.com,
	ritesh.list@gmail.com, hpa@zytor.com, vishal.l.verma@intel.com,
	qirui.001@bytedance.com, hbathini@linux.ibm.com, mingo@redhat.com,
	saravanak@kernel.org, mark.rutland@arm.com, aou@eecs.berkeley.edu,
	pratyush@kernel.org, hui.wang@canonical.com,
	ionut.nechita@windriver.com, ardb@kernel.org
Subject: Re: [PATCH v9 02/11] kexec: Add helpers to load the elf core header,
 initrd and FDT
Message-ID: <179734215526.129132.92345955034163302.robh@kernel.org>
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
 <20261127100925.3019877-3-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261127100925.3019877-3-ruanjinjie@huawei.com>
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 27 Nov 2026 18:09:16 +0800, Jinjie Ruan wrote:
> arm64, LoongArch and RISC-V load the kdump kernel's elf core header and
> initrd by hand, and arm64 and RISC-V also build the device tree for the
> kexec kernel and place it as a segment.  Add helpers for them so that
> every architecture keeps its own placement policy, which the caller
> puts into the kexec_buf:
> 
> - kexec_prepare_elf_core_header() builds the header once per image and
>   returns the number of memory ranges, which x86 needs to size its
>   crash hotplug reservation.
> 
> - kexec_add_elf_core_header() places the prepared header as a segment.
>   The caller provides the kexec_buf with its placement policy and the
>   size to reserve: x86 and powerpc put their crash hotplug reservation
>   there, the other architectures the header size.
> 
> - kexec_add_initrd() places the initrd from the image.
> 
> - of_kexec_add_fdt() builds the device tree for the kexec kernel, packs
>   it and places it.
> 
> Cc: Andrew Morton <akpm@linux-foundation.org>
> Cc: Baoquan He <baoquan.he@linux.dev>
> Cc: Mike Rapoport <rppt@kernel.org>
> Suggested-by: Mike Rapoport <rppt@kernel.org>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---
>  drivers/of/kexec.c    | 35 +++++++++++++++++++++++++
>  include/linux/kexec.h |  6 +++++
>  include/linux/of.h    |  4 +++
>  kernel/kexec_file.c   | 60 +++++++++++++++++++++++++++++++++++++++++++
>  4 files changed, 105 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
