Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2471606A31A
	for <linux-riscv@archiver.kernel.org>; Sat, 12 Dec 2026 20:07:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XbHI87xb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouveQIUL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:Message-ID:
	In-Reply-To:Subject:cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ETTJQ2iJIWmeakHsKp6SI8f/8mPBcI3azPZF6mDNKt8=; b=XbHI87xbe/YMsIta6qhmMtVfIX
	ZKGmKMRvr9DK3aQS3ruozNq+66zVzUHsk8w5J6mOQTWtbZCakUqGsHXjwc6mJKc6cNsCz+5qYoD4i
	rNxmPxByVrGdVavpkdIcWqkxjAPkOfRN7Hmd8o/O69Zm9kWDuvaJTD9sA0HBD6rDhAf8o5EQnt5Jb
	GNzkB0Dop77uzTBPbG5aSyCSvts9L1gC6uPbtmDW09rBnoOvjjfKSoo2mLHsyraqfmNItW0wNYRuj
	59j61dSMJ3/vCpmfOGK1XdUgJputIdzBG+VLPKmhN27WXOph2wn+Lsh2C0GqJ4365hW7GnBMrJuv/
	HMbb87GQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcTN4-00000003Zv5-48RJ;
	Sat, 12 Dec 2026 20:07:07 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcTN3-00000003Zuv-1tPt
	for linux-riscv@lists.infradead.org;
	Sat, 12 Dec 2026 20:07:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A969C60116;
	Sat, 12 Dec 2026 20:07:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C8071F00936;
	Sat, 12 Dec 2026 20:07:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797106024;
	bh=1kMJ9xJLm9p5SnDI6lbUwKfd5nHFM3tV9cY/VT+BpS8=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=ouveQIULiF7CdpjpussurgMilKvGNIdnWYS9F2YpFCn7X3+6ct8WGNVWl5EcVusbS
	 H0bmFN4Eh3OjLLLbeodiJM+1hL3MGt9Rz4CmhpSxBZCVU6+fsK30DoXeVb0F6LGnYa
	 MXGpHL9nrF9keN5rv7NBxr9ksEgjk9DlEzpypjU88c7XV6FLL5piJ3lNDwJN0fgkys
	 pZ2WRlQgkaBxmtvfQMo1NOSs6IZV138Sn6hsLusNt1n0PeIJTU82JyCw9SIXlGY3SN
	 B9B912UtSClM6/hGxwPIuUoywYbljhoHQu16rKrL8kzAaMruiCTVtd5jBzcww5qeUN
	 /+/xgUJZz6zmw==
Date: Sat, 12 Dec 2026 13:07:02 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: Guodong Xu <guodong.xu@oss.qualcomm.com>
cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
    Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
    Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
    Randy Dunlap <rdunlap@infradead.org>, 
    Radim Krcmar <rkrcmar@qti.qualcomm.com>, 
    Florian Weimer <fweimer@redhat.com>, linux-doc@vger.kernel.org, 
    Andy Chiu <tchiu@tenstorrent.com>, Mark Harris <mark.hsj@gmail.com>, 
    linux-kernel@vger.kernel.org, Conor Dooley <conor@kernel.org>, 
    Andrew Jones <andrew.jones@linux.dev>, linux-kselftest@vger.kernel.org, 
    Paul Walmsley <paul.walmsley@sifive.com>, linux-riscv@lists.infradead.org, 
    Peter Bergner <bergner@oss.tenstorrent.com>, 
    Aurelien Jarno <aurelien@aurel32.net>, 
    Zihong Yao <zihong.plct@isrc.iscas.ac.cn>
Subject: Re: [PATCH v10 0/4] riscv: hwprobe: Expose RVA23U64 base behavior
In-Reply-To: <20261126-rva23u64-hwprobe-v2-v10-0-bea130335fc4@oss.qualcomm.com>
Message-ID: <5de4e7a4-37c6-ce3e-c2d5-6fb82595fe4a@kernel.org>
References: <20261126-rva23u64-hwprobe-v2-v10-0-bea130335fc4@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 26 Nov 2026, Guodong Xu wrote:

> This series builds on Andrew Jones's earlier RFC [1]. It lets userspace
> check for RVA23U64 conformance in one call, instead of walking hwprobe +
> prctl across every mandatory extension.
> 
> The series adds a small framework that resolves profile-class bases
> (currently RVA23U64) from the kernel's ISA extension bitmap at init time,
> and surfaces the result, together with the IMA base, through
> /proc/cpuinfo. hwprobe reports the same bases, derived from its own
> extension keys, so that they follow what the kernel enables for user
> mode. Later patches can add other bases, such as RVA20U64 or RVA23S64,
> without changes to the surrounding code.
> 
> One change since v9.
> 
> >From Radim's review of v9 3/4 [3]:
> - hwprobe no longer reads the isa_bases bitmap. RVA23U64 is reported
>   when PMLEN=7 is selectable and all RVA23U64 mandatory extensions are
>   reported in IMA_EXT_0 and IMA_EXT_1 (I, M and A are the IMA base, and
>   Zicsr is implied by F). The bit therefore follows any fix to the
>   extension keys, including the host-wide rules in Radim's series [4],
>   with no second copy of those conditions in hwprobe.
> 
> Part of me is a little concerned about the hardcoded masks,
> RVA23U64_EXT0 and RVA23U64_EXT1: they are an exhaustive list of the
> RVA23U64 mandatory extensions, and another exhaustive list, as
> __set_bit() calls on RISCV_ISA_EXT_* bits, already exists in
> riscv_set_isa_bases() in cpufeature.c (patch 1). Merging the two into
> one source is not straightforward. But as said, RVA23 is ratified and
> no further change to the list is expected, so I tend to keep them as
> they are in v10.
> 
> Unless someone has a different opinion; please speak up.
> 
> With that, series outline (v10):
> 
>    1:  cpufeature: per-hart and host-wide isa_bases bitmaps; RVA23U64
>        detection for /proc/cpuinfo lives here.
>    2:  /proc/cpuinfo: print "isa bases:" and "hart isa bases:", e.g.
>        "rv64ima rva23u64".
>    3:  hwprobe: expose RVA23U64 as RISCV_HWPROBE_BASE_BEHAVIOR_RVA23U64,
>        derived from the IMA_EXT_0/IMA_EXT_1 bits and PMLEN.
>    4:  hwprobe.rst: note on what "supported" means for a hwprobe bit.
> 
> Note: patch 4 states the rule for all hwprobe keys, but some keys only
> follow it with Radim's series [4], such as the Zicbom/Zicboz keys.

Thanks, queued for v7.5.



- Paul

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
