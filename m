Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C9B606A339
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 06:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pq4dXbGm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=multikernel-io.20260707.gappssmtp.com header.i=@multikernel-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KFstfQPo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=22L1XLlwT/1oLt0ErXXfbj0R4NxVPQtaJR4GRo19LNU=; b=Pq4dXbGmbA4uQDoYpxKyJxV1+f
	N/Avv0UufAa7OnO9wFjDREDVDVE0iB1Zo1aotXAYggqtOnDG6NbXzuP15R0cprs76C01hOpxn2nqa
	GObuc0+qphaQ/dIXcCBBxrUHCXgL7bFCfkW9DOK82/M8lpuMadN7K5c75If7CQ8g+Iv4Vgv/vojl2
	C/K7QG5EwkwNcZmHUqnsy8sCqAcUOsN10OSdq10eqHczjQrxMtfp+VFS1QmPZJhy+PNoN+O8LFZpF
	JwiWT1Hyt2T7EQTLYxwkByViekDULL/U69G8unY1tzh/smQktR8ijTe5/8r++lhIU5ZdQKOmN2PE/
	vADy6jDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeDl-0000000AS2I-39JG;
	Wed, 02 Dec 2026 06:53:41 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeDi-0000000AS1x-3TzC
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 06:53:40 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-386ab9ab619so19179261eec.1
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 22:53:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=multikernel-io.20260707.gappssmtp.com; s=20260707; t=1796194417; x=1796799217; darn=lists.infradead.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AGomIIjks6oy6TNR+N25k/j4yycfQfUGTnKc1Aj5grk=;
        b=KFstfQPo6w5ij5ev+mkcMie6WiQg7AjiqEa/FsbCFprAAb6UhlyYZvOGh8YPne52JY
         kB4sI8/0l2FoGk+3CyXDjSXVUGtDJidShoXfXA4Cxmccx76K+qhXz/qS1cybUF6FbVPy
         2DFlBGAhQHiPbBBTGlpGr6NkbYRC6Rm/C3o3+7feSjyzRk25Z4O16FNq7mgZlu8cV68h
         fMUHzpSHVuscT6DENO6hluOVs4S5NMSsel4jZBSR/qS/dkO9V17QP1OwFIzek23zDDCk
         iyiu2a7EBPzXNlE9mfPK2rwM/C67ASJSxOgjkwMHKfRUOAvTh44ix4rbYRwW6dIcJWGm
         q3Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194417; x=1796799217;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AGomIIjks6oy6TNR+N25k/j4yycfQfUGTnKc1Aj5grk=;
        b=KLePrnoPxrxNsILbebdPh4yTCjeiMn/SR5T2ueVNhZj/atB5ikf6N4giHN7yTYhusv
         NBWFanNY7dlNHLgZ9ievwdG7ZPtmhwuQzACFLaW+HnRP+8lPPfgo3M2neIcjx2SyUrmF
         MGtcJ87l7HMbEh9Qh4XXKKylpjU4a1xIcZJD8idnUvE8iz211PV7skklRo40ijTTltLZ
         BoICCIAL1hjG5M/NbqMq8NCVQ6l2Rx25gm4RZXCiEvefkL78SBIJmlCKQZsFAjbItq4j
         jhgGxRJJjF9J0KJfldG7G3bnuZM3YC4GHLvvre53JuIV3NV3yhIALY3gizsg2/aZf/Hf
         Uw+g==
X-Forwarded-Encrypted: i=1; AL+hErG5wzsP9HqHEcT64lgnRpB8XqyD8iu9PG1pSEXwFa2hXjLTu5fivDF6WGJSoLZNukD3IPZrYBkQu6x9Ag==@lists.infradead.org
X-Gm-Message-State: APuU4Z8bBKN66i6rI41l5Kzw5t2Y/kNFvz2GGX8DU788OniBqm2dUTe0
	Zlx720goEOFUKgg3AeLUjH8iInWsJLDVYoUUu2pp5bX1klHzocK2+7iopmm7we/UgZBOogylI6E
	p27SN2Dg=
X-Gm-Gg: AZFdTZfyYsr5pwa9Ag7VHUbEjSRl4RoGzPusEumh12YXdqAeudXOW1O5rDFVgcMM4J8
	XQYEecS1uMMd2/BSFMlia3FTqE0Rc0YSQLl1sYhG/EJpQsZ5DRb6J4aq/q6fYVkgNmHvEFCLJcX
	nw4qQiWAVSFz54abl1Yr7ennpMQokQEOyITlDT1CT+10I5Zhw83mxi3TY9kohcmI3KCLjDt4ti+
	vQcnirkgOobv6UZHujYS69dN/9Bxu/tq+xBXPqGk1jWWBHnCgh3UyyAdKdsT0SC4YARulpQOupN
	LXwO3wjJFzyQblJpuw5d/tLTiZNqNakrXsztPxZkrErByzd0xjBnxOht69MVPNR94e9IoeBqtHX
	qvQTJbEvihur8f7flvF6UN+XfIEKJoQKTu4jJcu+bfR25ocbYk8VELxJvsAuO6oNpjFwIaEimoR
	xd4vKmD0GB8wtUgSIa+WwAwgCAg2p7GTIiBUYxZpnJsBMv6uy/bFdaGRhzgupvBwLvpuI8WjgvS
	mkfPLW1exwPtFtEL9qxTOn07avPkDcVHrtQassAcreSEkzyh7UNe6QbXTJ8z/TuKCcsMj7iio+V
	JyKJmBnoT61LG6KnVFMyyzMhkXNmCqtwnXqwxzTZn1md4TgZdxdlNzZ3V0RoJk0gZQXzO4RaV49
	N4U/0a7Q=
X-Received: by 2002:a05:7300:c011:20b0:386:b100:467f with SMTP id 5a478bee46e88-386b1004ac7mr33595366eec.11.1796194417104;
        Tue, 01 Dec 2026 22:53:37 -0800 (PST)
Received: from localhost ([2601:647:4080:d44b:ad52:d54f:afd9:833a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm29263191eec.22.2026.12.01.22.53.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:53:36 -0800 (PST)
Date: Tue, 1 Dec 2026 22:53:35 -0800
From: Cong Wang <cwang@multikernel.io>
To: linux-kernel@vger.kernel.org
Cc: multikernel@lists.linux.dev, linux-riscv@lists.infradead.org
Subject: [ANNOUNCE] mklinux v7.0-mk6: multikernel Linux, now on RISC-V
Message-ID: <aw_Abw7wC_0aQcNM@pop-os.localdomain>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_225338_975689_C0BBBAD6 
X-CRM114-Status: GOOD (  25.74  )
X-Spam-Score: -1.9 (-)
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

mklinux v7.0-mk6 is out, together with kerf 0.6.0. mklinux is an
out-of-tree branch of Linux that lets one machine run several Linux
kernels side by side without a hypervisor. A host kernel sets aside a
pool of CPUs, memory and PCI devices, loads another kernel into it with
kexec_file_load() and starts it on those CPUs. Each kernel then runs
natively on its own share of the machine. The kernels talk over
shared-memory rings and IPIs, which carry a console, AF_VSOCK and PCI
config space access, and a kernel can take the whole machine over from
its host, which is what kernel upgrade and crash recovery are built on.
kerf is the user-space tool that drives all of this.

This release is 88 patches on top of v7.0-mk5, and the tree is 419
patches on top of v7.0.

What is new
===========

RISC-V
  Multikernel now runs on RISC-V as well as x86_64 and arm64. Harts
  are started, confirmed stopped and released through SBI HSM, and
  every started hart enters through a fence.i stub. An Image is loaded
  with kexec_file_load() and boots from a device tree the host builds
  for it. The doorbell is an SBI IPI. A spawned kernel takes its MSIs
  in the IMSIC files of its own harts, and the IOMMU of a lent device
  is given those files. A kernel is forced down through an SBI SSE
  software event where firmware has it, which reaches a hart with
  interrupts masked, and with the doorbell otherwise. RISC-V memory
  hot-remove learned to split the linear map leaves a partial removal
  ends in.

Foreign CPUs
  The pool is defined over the machine and not over the host, so it
  can hold CPUs the host kernel has no logical CPU for, such as the
  heterogeneous cores of a SpacemiT K3, and an instance can be started
  on them. They join the pool without being asked for, and the root
  device tree shows them as cpus-unclaimed with one node per kind
  under /cpu-kinds. Every CPU of an instance must be of one kind. On
  RISC-V the harts the device tree leaves out are discovered through
  SBI.

AMD IOMMU
  What VT-d got in v7.0-mk5 now holds on AMD. The host describes its
  IOMMUs to another kernel and writes the remapping entries of a lent
  function, a spawned kernel remaps its interrupts behind the host's
  IOMMUs, and a kernel that took the machine over claims them. On both
  vendors a spawned kernel's interrupts are remapped behind a bridge's
  alias.

Kernel file descriptors
  kexec_file_load() returns a file descriptor for the kernel it
  loads an image for, and KEXEC_FILE_MK_OPEN returns one for any
  instance that exists. An instance is started, halted and inspected
  through ioctls on it. A start can bring its own command line, which
  replaces the loaded one for that run, so boot parameters change
  without loading the image again. A graceful halt waits as long as
  its caller says.

Isolation
  Root in a spawned kernel can no longer reach the rest of the machine
  through /dev/mem, /dev/port, iopl(), ioperm() or TIOCSSERIAL, until
  that kernel has fenced its host and taken the machine over. An
  instance gets a message ring to the host only if it asks for one, so
  a static partition that no kernel can message can be created.

Devices
  The PCI functions of an IOMMU group are lent together, with one
  owner and one domain, and a group that holds a bridge is not lent.
  An instance can read the expansion ROM of a function lent to it,
  which a GPU driver needs for its video BIOS.

Faulty CPUs
  A core that dies of an AMD core parity error is marked in its park
  cells, which every later kernel on the machine inherits. A kernel
  that takes over shows the marked CPUs to user space in a
  multikernel,faults node, so that it can leave them out.

kerf 0.6.0
  Spawned kernels can be locked down. "kerf start --lockdown" boots
  one at either of the kernel's two lockdown levels, and "--deny" adds
  individual confidentiality restrictions on top of integrity,
  enforced inside the spawned kernel by kerf-init with a BPF LSM
  program before the entrypoint runs. Everything that is a boot
  parameter is now chosen per run on "kerf start": lockdown, console,
  network, entrypoint and extra parameters. kerf runs on RISC-V hosts,
  and the new "kerf cpus" lists every CPU with its physical ID, its
  NUMA node and who holds it.

ABI change
==========

The reboot() commands that started and halted an instance are removed,
and so is /proc/kimage. A loader has to use the descriptor that
kexec_file_load() returns and its ioctls: KEXEC_MK_IOC_START,
KEXEC_MK_IOC_HALT, KEXEC_MK_IOC_INFO and KEXEC_MK_IOC_CMDLINE. A
spawned kernel can fence its host, with KEXEC_MK_IOC_FENCE, only when
the host started it with KEXEC_MK_START_MAY_FENCE. A running instance
cannot be unloaded.

kerf 0.6.0 uses the descriptor, so it needs v7.0-mk6, and kerf 0.5.0
does not work on v7.0-mk6. Its command line changed as well: the
network and console options moved from "kerf load" to "kerf start", and
a spawned kernel now powers off when its entrypoint exits, as a
container does. The kerf release page has the full list.

Getting it
==========

  git:      https://github.com/multikernel/linux.git, tag v7.0-mk6
  release:  https://github.com/multikernel/linux/releases/tag/v7.0-mk6
  kerf:     https://github.com/multikernel/kerf/releases/tag/v0.6.0
  docs:     Documentation/multikernel/ in the tree

The release page has the full change list and deb and rpm packages for
x86_64 and arm64, built with the Ubuntu 26.04 generic config plus
CONFIG_MULTIKERNEL=y.

Known limitations
=================

- A RISC-V instance gets PCI devices only, no platform devices, as on
  arm64.
- There are no prebuilt packages for RISC-V yet; the kernel has to be
  built from the tag.
- The prebuilt packages have no debug info, hence no BTF, and are not
  Secure Boot signed. "kerf start --deny" needs BPF LSM and BTF in the
  spawned kernel, so it needs a kernel built with them.
- The in-tree DAXFS is removed; it is maintained as an out-of-tree
  module.

Testing, bug reports and review are all welcome, on the list or in the
issue tracker at https://github.com/multikernel/linux/issues.

Thanks,
Cong

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
