Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81B08606A31F
	for <linux-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 12:58:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=riDPElR2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dhn4U8+W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=T6ONGykyczA3xAXtGdajQrSr345inwdZNTyveY+haKk=; b=riDPElR2UfEuWbDPSNCNOgICBS
	GmJN/YXzzmBFyetBXCpX8oyKLYEJ4LpgHN0QMODF7kxaE+t9hN+QpGfY5zh39a7YFJxeGn5BtKptg
	AGgCzwExIYa431u0buWyHpwiLF9vH+9LFmoDByn9/hx2tALkF61OOVTAvwX/BQNfUPXbGbx+T624l
	O93yycF79uuvruMhJOdiaQRgJvE13KnUeB3SeXOW4DZq5IWMuPZrsIo7nktj1NLAlPFj8+Bnw0Zzp
	d+Q8ss0HbtHMERYse+rsLpSWXPsChnS8AQKpgTtFBFdzXHZl4ViPRYfSGn4TpzFTYojPxMPVJ/HxE
	MMuRWBIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitFX-00000005ekB-3Vp8;
	Wed, 30 Dec 2026 12:57:51 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitFW-00000005ejZ-2n4h;
	Wed, 30 Dec 2026 12:57:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2014142F5C;
	Wed, 30 Dec 2026 12:57:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50C6B1F000DA;
	Wed, 30 Dec 2026 12:57:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798635470;
	bh=huGuYrXi2/1XQvkKJfuZY6fKPstMyMZnO6geE/gugJw=;
	h=From:Date:Subject:To:Cc;
	b=Dhn4U8+WOfvqQckNtTlCcd9aBCF/CllDuraGt0EnwOsBel1VGA7tHPD4JaFI7JVOW
	 apJ+maGSqWBtPZJVNCxlbuWXj1kF3Ee+EhR//B0qXpIr+SqAgeP1d8z0Hj6mTXZ0wF
	 LrMIRmf4BKD7Cj1oVH6GOpa//k/k70BjHggfy4pnt7Qo2HtoVZRlmklx/7bRtYTDHt
	 PB9w8MFoNX29ZOuKNPKErt5CUxC3ycP4JjFG2ufjYtsflrZlXjdJPeRjUYOkTSAKOT
	 w3rALzo7UcSFEoADxpz8TTRjE3zgNIjS8z5b4gtM3Qlp9azReRfLia26xjHF5o2COD
	 txOGeMMjIF06w==
From: "GUO Ren (XuanTie)" <guoren@kernel.org>
Date: Wed, 30 Dec 2026 20:57:38 +0800
Subject: [PATCH v2] RISC-V: KVM: Check VS-file locality before accessing
 HGEIE and HGEIP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261230-aia_imsic_put_fixup-v2-1-f3ce03d0cb90@kernel.org>
X-B4-Tracking: v=1; b=H4sIAMH/NGsC/32NUQ6CMBBEr0L225puFWL88h6ENKWssFFb0kKjI
 b27lQP4+WYybzaIFJgiXKsNAiWO7F0BdajATsaNJHgoDEqqBpU6C8NG8yuy1fO66Du/11n0KHt
 E6uVgaijLOVApdmvbFZ44Lj589pOEv/S/L6FAYaW9YHNCKVV9e1Bw9Dz6MEKXc/4C6rMKILcAA
 AA=
X-Change-ID: 20261224-aia_imsic_put_fixup-b10b11eb0da5
To: Anup Patel <anup@brainfault.org>, Atish Patra <atish.patra@linux.dev>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Nutty Liu <liujingqi@lanxincomputing.com>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Andrew Jones <andrew.jones@linux.dev>, 
 Fangyu Yu <fangyu.yu@linux.alibaba.com>, Guo Ren <guoren@kernel.org>
Cc: Anup Patel <apatel@ventanamicro.com>, kvm@vger.kernel.org, 
 kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org
X-Mailer: b4 0.14.3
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

HGEI numbers are local to each hart. The IMSIC put path uses the
HGEI number saved for a blocking vCPU without checking which hart
owns its VS-file. If the vCPU migrates in kvm_vcpu_block(), its
VS-file can stay on the old hart until the next guest entry.

  Hart A                            Hart B
  HGEI 3 belongs to vCPU X          HGEI 3 belongs to vCPU Y

  X traps on WFI
    prepare_to_rcuwait()
    HGEIP[3] is clear
  X is preempted before schedule()
    put(X) sets HGEIE[3] for X
          |
          +----- X migrates ------> load(X)
                                    X calls schedule()
                                      put(X) sets HGEIE[3] for Y

kvm_vcpu_is_blocking(X) remains true until finish_rcuwait(). The
second put therefore enables wakeups for Y. A pending interrupt in
Y's VS-file can now cause an unnecessary SGEI on B and a kick to Y.

Set HGEIE only if vsfile_cpu matches smp_processor_id(). At this
point kvm_arch_vcpu_put() has already set vcpu->cpu to -1.

There is no need to send an IPI to arm wakeups on A. In the case
above, the sched-out notifier on A has already set HGEIE[3] for X.
If X migrates before the check, the change in commit 873f10cf8e4d
("RISC-V: KVM: Read HGEIP CSR on the correct cpu") lets X leave the
wait loop. With VSIE.SEIE set, the IMSIC pending interrupt check
returns true for a remote VS-file.

The HGEIP read also needs to check the hart executing the CSR
access. During directed yield, X can check whether Y is runnable
while Y is being scheduled out. Assume the same HGEI assignments
as above and that Y has VSIE.SEIE set.

  Hart A (vCPU X)                   Hart B (vCPU Y)
                                    Y enters kvm_vcpu_block()
                                      prepare_to_rcuwait()
                                    Y is preempted
                                      kvm_sched_out()
                                        Y->ready = true
  kvm_vcpu_on_spin(X, ...)
    vcpu_dy_runnable(Y)
      kvm_arch_dy_runnable(Y)
        kvm_arch_vcpu_runnable(Y)
          ...
          imsic_has_interrupt(Y)
            vsfile_cpu == Y->cpu (B)
            read HGEIP[3] on A

X reads its own HGEIP[3] while checking Y. Compare vsfile_cpu with
smp_processor_id() so that X recognizes Y's VS-file as remote and
returns true without reading HGEIP.

Fixes: 873f10cf8e4d ("RISC-V: KVM: Read HGEIP CSR on the correct cpu")
Signed-off-by: GUO Ren (XuanTie) <guoren@kernel.org>
---
Changes in v2:
- Check vsfile_cpu against smp_processor_id() before setting HGEIE.
  This leaves kvm_arch_vcpu_put() unchanged.
- Apply the same check before reading HGEIP. During directed yield,
  kvm_vcpu_on_spin() can query another vCPU whose vcpu->cpu differs
  from the hart reading the CSR.
- Both paths hold locks that prevent migration. Using
  smp_processor_id() preserves the CONFIG_DEBUG_PREEMPT check.
- Explain why WFI wakeups are preserved when a vCPU migrates before
  or after the HGEIP check in kvm_vcpu_block().
- Update the Fixes tag to 873f10cf8e4d, which introduced the
  comparison with vcpu->cpu in the HGEIP path.

v1: https://lore.kernel.org/r/20261224-aia_imsic_put_fixup-v1-1-c0c816310025@kernel.org
---
 arch/riscv/kvm/aia_imsic.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/riscv/kvm/aia_imsic.c b/arch/riscv/kvm/aia_imsic.c
index 302938972aa0..5206b129dcb1 100644
--- a/arch/riscv/kvm/aia_imsic.c
+++ b/arch/riscv/kvm/aia_imsic.c
@@ -616,7 +616,7 @@ bool kvm_riscv_vcpu_aia_imsic_has_interrupt(struct kvm_vcpu *vcpu)
 		 * does not match the imsic->vsfile_cpu hence this function
 		 * must check imsic->vsfile_cpu before accessing HGEIP CSR.
 		 */
-		if (imsic->vsfile_cpu != vcpu->cpu)
+		if (imsic->vsfile_cpu != smp_processor_id())
 			ret = true;
 		else
 			ret = !!(csr_read(CSR_HGEIP) & BIT(imsic->vsfile_hgei));
@@ -647,7 +647,7 @@ void kvm_riscv_vcpu_aia_imsic_put(struct kvm_vcpu *vcpu)
 		return;
 
 	raw_spin_lock_irqsave(&imsic->vsfile_hgei_lock, flags);
-	if (imsic->vsfile_cpu > -1)
+	if (imsic->vsfile_cpu == smp_processor_id())
 		csr_set(CSR_HGEIE, BIT(imsic->vsfile_hgei));
 	raw_spin_unlock_irqrestore(&imsic->vsfile_hgei_lock, flags);
 }

---
base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
change-id: 20261224-aia_imsic_put_fixup-b10b11eb0da5

Best regards,
-- 
GUO Ren (XuanTie) <guoren@kernel.org>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
