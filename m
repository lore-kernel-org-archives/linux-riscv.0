Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB89F606A31A
	for <linux-riscv@archiver.kernel.org>; Sat, 26 Dec 2026 06:05:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OemqeGDO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EaO1MXZg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=uwwB5ENBiksICh2Dw7Ft4rtGncuoeKvRAGI73JAz/ng=; b=OemqeGDOV9q/MsaQutUEGvStyx
	rIcNLpPm7uhbX6k7NFXNC6tg9S/kBLOy3EysrKpQgSLSiccKAE+7DydUVS1ppmk3qlHVo2xDZpa8t
	uzkY3JIfh2GbJLJPMwc8i+w8POhygHqMA18JHNQuKJ8VNCKn3VB9p8IYcrFmdg7RykPprnXE36M2a
	4MAMnoF5EOrhlfpy0ZN3xvdaxnix65bJ/FWYaOD3eZIMfiW0zdVVdpKvHRdMBoXzCIRYa/HjFw6zP
	jg4B0d4OW1WPbb0rtyRHCQWVB2sBxtlFRK/KQJ9rci898p1Z3bXlMvB0qAmOWH7p00IQ6N5Cy0kQq
	rDd9kUXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhKtg-0000000H3wG-3vZq;
	Sat, 26 Dec 2026 06:04:53 +0000
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhKte-0000000H3vb-0co7
	for linux-riscv@lists.infradead.org;
	Sat, 26 Dec 2026 06:04:51 +0000
Received: by mail-pg1-x52f.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso2155567a12.0
        for <linux-riscv@lists.infradead.org>; Fri, 25 Dec 2026 22:04:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798265088; x=1798869888; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qwpj+5zrMoB+9h+RQV8AU/Tm7d9/ASySxczL/qZrkAo=;
        b=EaO1MXZgO6bBXsN9fogJcKFmPFWfZ2h62x8/svZC4WEmx2gWYKfo58qpxoyQ4h2Lod
         yoeoC7MQ7ntdrZDFBJ4xjZnSIynEqdMZSTApv62AMHUnmzdKonO8woW9KyvYfQ1hTmoc
         FPlVY7VtdJz7XdG9Va0l4jAkBxmoT52wtpNsFPrAXIgPN/0dFNBkDupoCIjgscuswwgO
         Hd/XQqPjlJ1j1Rkkh5ZRe8St00cebYkI8LReQMM2PSHVoOhdWL0rN66xO9lrAvOeTNsB
         NVHfXIu4mhKUJBf8C26lnVNSctE3+l+8JTFcx5XphVDMHOhkIlbuNVkpxi/djqouHs4u
         UagQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798265088; x=1798869888;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qwpj+5zrMoB+9h+RQV8AU/Tm7d9/ASySxczL/qZrkAo=;
        b=W0fmxFQ5PioYe3lruxQ3YvIyrM1gwIa0nudv3piMjoo6CHZLA8/haNnpOP/RnL/KuQ
         LPZeiggfV7BielwPl9OyzI18ctyCX5xOWLxBIPVQ8RVcbF33tZMKhjshtk2GCKJQftBL
         Ipk7Gs878LH+b6UAIeV7+L7CsaTXdYHib+LFs0UYU74+ip2Ageh1HmLorLQIgND0iFe3
         CSQD5hNfE8podpyCXk4iNa9XD2fKE8Boj3rVEfL1B7TAbEmqMsCS5bSwyd14oOYs4n46
         OfihgTMjTdpk82iYcaAoMpAVyNrWcmQmsHB2v8plo5pbPQooVNRWcMDc7dhvihSqUSU7
         RJlA==
X-Forwarded-Encrypted: i=1; AL+hErEo/pTvS2IX+sFTVXU/uzPWmt5bLAXDz8W+5icpprtHcrPIwPwk3EdyqjmxnA4GvJp47FoFpmbohZzysQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFP8udJWDUYSRGgkAO8UiKxRODZFYCELXGnauCTRYkOh6x1DuHO
	RI7hAejuIzRXTUXa++4VgZh/7YXaT6HeHywg6viuM/tbiDH8u9jlL/I/xwO61ZmQ
X-Gm-Gg: AZFdTZf6hAncjIZAaBlzzB4UPYsm2uF4kbzmbv2vxnHpAC7TNLtioq0VSi1oAdjAAUZ
	D/5SkJeVzCNb7mra3L8jxdaxul54daud/MEmfV7KzRYZ5SU6iQNZb+NFivSuuFAIc7mxP3VF3yh
	dfJAUYxfZDLnTHpvBR0GCBVfi2h5oR0v6AhNbgp3GopfvUFpdglePs64qkJ2AfL0TWl+5kEB7bf
	4PWDIcBcQqJM5VKg9AzadJcISRqPvFpj/gMqR4qPuA8XoevQpxlhOYumwbGHud3xR6hLqRe5Qi6
	SpAv0PylCHh+xDKF/0Mi1gXX0EZ6hQ8QM1qWBzVx5yChtxJje88GGNbJj6eDQ3zPwstpouF/3We
	AG73HtWknSriefaFApVM+z/xLuNG71sQDRAIP+ZG0O+h4IgxjCEwZUtWMtIHXPnWfCcVjTW1h87
	UBaVx99ATJwETvjJg2yxR5L26lgMPW+qaYSKOW3uPHYFoXCqQEEs3GZgRs9pdmHCDBZx/VAJOP0
	m7URLMKK1qE6spw7rT508GZFM0uosho0ZD/hOy0xH+SRf0HElrjLAqfq7T9uh0sHMiJASRrc6AH
	yf/1zskOIhopSOVmQoFZvo7Xf4V3h+n62Zh/F9V0bANowrEZN5hBX4sNP1Kw1UBdPus8qdy6RZR
	JG0Fo+PIB
X-Received: by 2002:a17:902:f651:b0:2f5:a149:efed with SMTP id d9443c01a7336-2f772300d4bmr107426715ad.55.1798265088318;
        Fri, 25 Dec 2026 22:04:48 -0800 (PST)
Received: from a-virtual-machine.localdomain ([218.194.32.161])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75509fb9bsm109174725ad.34.2026.12.25.22.04.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:04:48 -0800 (PST)
From: "Yuhang.chen" <yhchen312@gmail.com>
To: Anup Patel <anup@brainfault.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Sean Christopherson <seanjc@google.com>,
	Atish Patra <atish.patra@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Quan Zhou <zhouquan@iscas.ac.cn>,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] KVM: selftests: Add a RISC-V read-only memslot test
Date: Sat, 26 Dec 2026 14:04:38 +0800
Message-Id: <20261226060438.1148541-1-yhchen312@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_220450_403961_689E6815 
X-CRM114-Status: GOOD (  14.74  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RISC-V KVM supports KVM_CAP_READONLY_MEM, but its selftests do not
exercise guest accesses to a read-only memslot.

Add a test that reads and executes code from a read-only memslot, then
checks that a guest store exits to userspace as MMIO with the expected
address, direction, access size, and data. Resume the guest without
emulating the write and check that both guest and host observe the
original backing value.

Keep the host backing and the guest VS-stage mapping writable to
exercise the G-stage permissions enforced by the read-only memslot.

OpenAI ChatGPT drafted the test and changelog. OpenAI Codex reviewed
the test and verified it with an RV64 cross-build and KVM runtime
tests inside RV64 Linux booted by QEMU TCG.

Co-developed-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Yuhang.chen <yhchen312@gmail.com>
---
 tools/testing/selftests/kvm/Makefile.kvm      |  1 +
 .../kvm/riscv/readonly_memslot_test.c         | 86 +++++++++++++++++++
 2 files changed, 87 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/riscv/readonly_memslot_test.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 6e70ee45854e..927a83a75d09 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -249,6 +249,7 @@ TEST_GEN_PROGS_s390 += s390/irq_injection
 TEST_GEN_PROGS_riscv = $(TEST_GEN_PROGS_COMMON)
 TEST_GEN_PROGS_riscv += riscv/sbi_pmu_test
 TEST_GEN_PROGS_riscv += riscv/ebreak_test
+TEST_GEN_PROGS_riscv += riscv/readonly_memslot_test
 TEST_GEN_PROGS_riscv += access_tracking_perf_test
 TEST_GEN_PROGS_riscv += arch_timer
 TEST_GEN_PROGS_riscv += coalesced_io_test
diff --git a/tools/testing/selftests/kvm/riscv/readonly_memslot_test.c b/tools/testing/selftests/kvm/riscv/readonly_memslot_test.c
new file mode 100644
index 000000000000..0f73008b83f5
--- /dev/null
+++ b/tools/testing/selftests/kvm/riscv/readonly_memslot_test.c
@@ -0,0 +1,86 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "kvm_util.h"
+#include "ucall_common.h"
+
+#define TEST_GPA	0xc0000000UL
+#define TEST_SLOT	10
+#define CODE_OFFSET	8
+#define INITIAL_VALUE	0x12345678U
+#define STORE_VALUE	0x87654321U
+#define CODE_RESULT	42
+
+static void guest_code(gva_t gva)
+{
+	u32 *data = (u32 *)gva;
+	int (*func)(void);
+
+	func = (void *)(gva + CODE_OFFSET);
+
+	GUEST_ASSERT_EQ(READ_ONCE(*data), INITIAL_VALUE);
+	asm volatile("fence.i" ::: "memory");
+	GUEST_ASSERT_EQ(func(), CODE_RESULT);
+
+	/*
+	 * The VS-stage mapping permits writes. KVM must exit to userspace
+	 * for this store because the G-stage memslot is read-only.
+	 */
+	WRITE_ONCE(*data, STORE_VALUE);
+
+	/* Userspace completes the MMIO without modifying the backing memory. */
+	GUEST_ASSERT_EQ(READ_ONCE(*data), INITIAL_VALUE);
+	GUEST_DONE();
+}
+
+int main(void)
+{
+	/* addi a0, zero, 42; jalr zero, 0(ra) */
+	const u32 insns[] = { 0x02a00513, 0x00008067 };
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	struct kvm_run *run;
+	struct ucall uc;
+	gva_t gva;
+	u32 *data, value;
+
+	TEST_REQUIRE(kvm_has_cap(KVM_CAP_READONLY_MEM));
+
+	vm = vm_create_with_one_vcpu(&vcpu, guest_code);
+	vm_userspace_mem_region_add(vm, VM_MEM_SRC_ANONYMOUS, TEST_GPA,
+				    TEST_SLOT, 1, KVM_MEM_READONLY);
+	gva = vm_unused_gva_gap(vm, vm->page_size, KVM_UTIL_MIN_VADDR);
+	virt_pg_map(vm, gva, TEST_GPA);
+	vcpu_args_set(vcpu, 1, gva);
+
+	/* Keep the host mapping writable to test the memslot protection. */
+	data = addr_gpa2hva(vm, TEST_GPA);
+	*data = INITIAL_VALUE;
+	memcpy((u8 *)data + CODE_OFFSET, insns, sizeof(insns));
+
+	run = vcpu->run;
+	vcpu_run(vcpu);
+	if (get_ucall(vcpu, &uc) == UCALL_ABORT)
+		REPORT_GUEST_ASSERT(uc);
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_MMIO);
+	TEST_ASSERT_EQ(run->mmio.is_write, 1);
+	TEST_ASSERT_EQ(run->mmio.phys_addr, TEST_GPA);
+	TEST_ASSERT_EQ(run->mmio.len, sizeof(value));
+	memcpy(&value, run->mmio.data, sizeof(value));
+	TEST_ASSERT_EQ(value, STORE_VALUE);
+	TEST_ASSERT_EQ(*data, INITIAL_VALUE);
+
+	/* Complete the MMIO write and verify that the guest resumes. */
+	vcpu_run(vcpu);
+	switch (get_ucall(vcpu, &uc)) {
+	case UCALL_DONE:
+		break;
+	case UCALL_ABORT:
+		REPORT_GUEST_ASSERT(uc);
+		break;
+	default:
+		TEST_FAIL("Unexpected guest exit: %u", run->exit_reason);
+	}
+	TEST_ASSERT_EQ(*data, INITIAL_VALUE);
+
+	kvm_vm_free(vm);
+	return 0;
+}

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.34.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
