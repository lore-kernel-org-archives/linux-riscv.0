Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8573C606A696
	for <linux-riscv@archiver.kernel.org>; Sat,  2 Jan 2027 10:16:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=203ZRf+g;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ardPmibN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=k/YcRb3EcRGwFDaemI5kfE5eZ21/lO2oHUxp9Y7meVE=; b=203ZRf+gbjf/lNiHkTzUqOQWvZ
	mVNgwPoha+ZElBSTmoW47mpVvB2Aa9PPaHxZ/TPg3yY4sH9bplL6J/J7RTPy+a5AmWsyECUv3Xt2/
	WCkHcq3gGukNM2XJGrwQ8AFsUHM0JFOXJY7wKd1q/ppibHswEdzcCpLyY+8D4nR6ipbtTWaFDsi8U
	nVeD3bDkOrTQAGBGsrMamB1wNYXdZwaBVHqqK+xFJkVU08fEKkPGdKu76H3G/+fIdynEYcgkEkD7T
	rwwBcoKDjTtEBsJRv6NZagYFdytmVwWL2qTI140kURrw07UEkecfoVNcOqLluWBHrpC3jMh0D8Mnu
	cP2jg/Kg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjwAB-00000002MO2-2nfm;
	Sat, 02 Jan 2027 10:16:39 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjwAA-00000002MNY-14v2
	for linux-riscv@lists.infradead.org;
	Sat, 02 Jan 2027 10:16:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 805D060F14;
	Sat,  2 Jan 2027 10:16:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id AC0AE1F000C4;
	Sat,  2 Jan 2027 10:16:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884997;
	bh=wKn1ZzhDFxFfC82t6zla+t6i9VTLbOJCJNEuU2mhj50=;
	h=From:To:Cc:Subject:Date;
	b=ardPmibN1hR5s6siGaPh2JXwK8DB3EAvnlaa+qQ6YGwSr6tzJiToPTp7GtAklhSnk
	 tYyvZoHuQeqCjOuC6GBXdYueStp01Au1oNAeqfmMjPsUIECRdJhmK19DoEND/j/3M4
	 VcPVCinIJLmumXFJWJ3kBtou8TpUYe5qH/9knbx94NhOQuTI+OJcalvgdC2LimrsBO
	 I4O0Urp060X9YSbwxVLXV2KQoZHISZCclE9PpkOoG4xEQt7Quk82F6Nis5QajZrUjY
	 HA1/zhJYnN7SlL8FHDweBLXYLjW490uxOEDtH90p+AoAvqp0oqMGSsY29Wwnthu1Rl
	 Zatqo0U/U7Bvg==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-doc@vger.kernel.org,
	linux-efi@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	x86@kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v5 00/10] tpm: vtpm_proxy: vTPM proxy driver refurbishment
Date: Sat,  2 Jan 2027 12:16:17 +0200
Message-ID: <20270102101627.2103016-1-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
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
X-Spam-Status: No, score=-13.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

OVERVIEW
========

The vTPM proxy driver is used in SoC development on FPGA prototypes [1],
but it has two problems there:

1. TPM initialization is slow because the driver polls for responses. I
   ran into this a few years ago while working on a RISC-V SoC.
2. The emulator cannot be deployed at boot time. It is started from
   userspace, which is too late for IMA.

On a RISC-V SoC in the FPGA pre-production phase, a TPM can sometimes run
in machine mode, hosted by OpenSBI. The firmware then uses the Physical
Memory Protection (PMP) registers to keep the kernel from accessing the
TPM's private memory.

BREAKDOWN
=========

  01    Use atomic bit operations on proxy_dev->state.
  02-04 Allow retries after -EFAULT, honor O_NONBLOCK in read() and
        report EPOLLOUT only while waiting for a response.
  05-06 Cancel pending proxy_dev->work on close and queue it only after
        copy_to_user() succeeds in vtpmx_ioc_new_dev().
  07    Wait for a response on proxy_dev->wq instead of polling.
  08-10 Register tpm0 before ima_init() on x86-64 (RFC).

REFERENCES
==========

[1] https://lore.kernel.org/r/ayezc_NFWte7eKo7@kernel.org/

CHANGES
=======

v5:
- Use the vtpm_proxy name throughout patches 08-10. Rename
  LINUX_EFI_VTPM_GUID to LINUX_EFI_VTPM_PROXY_GUID without changing the
  GUID itself. Rename /vtpm on the emulator's ramfs to /vtpm_proxy.
- Accept vtpm_proxy_elf= when the firmware does not support Secure Boot.
  v4 stopped the boot if the SecureBoot variable did not exist.
- Use the last vtpm_proxy_elf= option if it is repeated, so that the boot
  loader can override CONFIG_CMDLINE. v4 stopped the boot.
- Do not use the emulator when AMD SME is active. The EFI stub writes it
  to memory before encryption is enabled, so the kernel would read
  garbage.
- Release the server file with __fput_sync(). In v4, if the emulator
  exited right after registration, tpm0 stayed registered and IMA waited
  for up to two command timeouts of 120 seconds each.
- Mount the emulator's root without SB_KERNMOUNT so that Landlock accepts
  rules on it.
- Set the mode of /dev/null to 0666, as init_mknod() applies the umask.
- Add vtpm_proxy_elf= to kernel-parameters.txt and document that the
  emulator runs as UID 0 without capabilities.

v4:
- Drop v3 patch 08. Using WQ_UNBOUND for tpm-vtpm did not reduce the
  median time to start eight vTPMs concurrently.
- Add RFC patches 08-10 to test IMA with a vTPM before mounting the
  root device.

v3:
- Retain the dedicated tpm-vtpm workqueue. Registrations waiting for
  userspace could exhaust the active slots on system_dfl_long_wq and
  stall unrelated work. Use alloc_workqueue() with WQ_UNBOUND so that
  registrations queued on the same CPU can run concurrently.

v2:
- Report EPOLLWRNORM alongside EPOLLOUT and wake pollers waiting only
  for POLLWRNORM when read() consumes a request.
- Return EPOLLERR alongside EPOLLHUP so that select() with only writefds
  set does not block indefinitely if tpm_chip_register() fails.
- Use wait_event_idle_timeout() so that khungtaskd does not report the
  sender as hung while waiting for a response. TPM2_CreatePrimary can
  take up to 300 seconds.

VERSIONS
========

[v4] https://lore.kernel.org/r/20261224122500.2024904-1-jarkko@kernel.org/
[v3] https://lore.kernel.org/r/20261220174406.2545901-1-jarkko@kernel.org/
[v2] https://lore.kernel.org/r/20261220164551.1836126-1-jarkko@kernel.org/
[v1] https://lore.kernel.org/r/20261220155457.1497298-1-jarkko@kernel.org/

Cc: linux-doc@vger.kernel.org
Cc: linux-efi@vger.kernel.org
Cc: linux-hardening@vger.kernel.org
Cc: linux-integrity@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-riscv@lists.infradead.org
Cc: x86@kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>
Cc: David Howells <dhowells@redhat.com>
Cc: Eric Biggers <ebiggers@kernel.org>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: James Bottomley <James.Bottomley@HansenPartnership.com>
Cc: James Morris <jmorris@namei.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Mimi Zohar <zohar@linux.ibm.com>
Cc: Paul Moore <paul@paul-moore.com>
Cc: "Serge E. Hallyn" <serge@hallyn.com>
Cc: Stefan Berger <stefanb@linux.ibm.com>

Jarkko Sakkinen (10):
  tpm: vtpm_proxy: Use atomic bit operations on proxy_dev->state
  tpm: vtpm_proxy: Allow /dev/vtpmx after -EFAULT
  tpm: vtpm_proxy: Honor O_NONBLOCK in vtpm_proxy_fops_read()
  tpm: vtpm_proxy: Gate EPOLLOUT on STATE_WAIT_RESPONSE_FLAG
  tpm: vtpm_proxy: Cancel proxy_dev->work instead of flushing it
  tpm: vtpm_proxy: Queue proxy_dev->work after copy_to_user()
  tpm: vtpm_proxy: Wait for the response in vtpm_proxy_tpm_op_send()
  efi/libstub: Install the LINUX_EFI_VTPM_PROXY_GUID configuration table
  x86/efi: Reserve the pages allocated by efi_vtpm_proxy_load()
  tpm: vtpm_proxy: Register tpm0 synchronously in vtpm_module_init()

 Documentation/admin-guide/efi-stub.rst        |  31 +-
 .../admin-guide/kernel-parameters.txt         |   9 +
 arch/x86/platform/efi/efi.c                   |  75 ++++
 drivers/char/tpm/Kconfig                      |  14 +
 drivers/char/tpm/tpm_vtpm_proxy.c             | 422 +++++++++++-------
 .../firmware/efi/libstub/efi-stub-helper.c    |  15 +
 drivers/firmware/efi/libstub/efistub.h        |   8 +
 drivers/firmware/efi/libstub/file.c           |  80 +++-
 drivers/firmware/efi/libstub/x86-stub.c       |  16 +
 include/linux/efi.h                           |  16 +
 10 files changed, 515 insertions(+), 171 deletions(-)


base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
--
2.47.3


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
