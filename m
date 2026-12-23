Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 528EC606A333
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 05:12:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EN6QvVav;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JeaU41yy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=a2dQ7hzxZprpgkxhy8cCTPXPvx9uAKKXDqRw8s2NjsI=; b=EN6QvVavYe8WCW5qjba9FJ3VnZ
	IWm7FMDDuF4glfrgNGTIzA2oCUqPin5y3HqqZ30z70xtq3MP9rVJJ0ll56kgMCotRYNxuven8Afsx
	jGX6qHtoX/d/uj5IhYBGFLa1JPFpvU6exOT5JTylYPHgaWqapd0OgBg/bqKReZhXuMpNenZ938vLT
	6hslhU6+1FNvuZUCfHSwHP3JusAqWzB+GYZ7K4/Hg/eaK9SeJbxS8BsIysuGtZg1b0tlHdTqWpfrm
	5keRYMFFeh+0DoPBRmTqIGdiVePF+8UINpZ/a96rdbY7pRgFEdNtv3vncWexr4/ZGF/rgW3OrIkK2
	SeQmhMJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgEe2-0000000CQ7B-49Wm;
	Wed, 23 Dec 2026 05:12:10 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgEdy-0000000CQ4c-1xCj
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 05:12:08 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bd84544573so10623075e9.0
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 21:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798002724; x=1798607524; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7lbHtQPZuut8pI5ntnP60qgsFmCNOUva7+m3afUKkOo=;
        b=JeaU41yyvlDqrSmFuil7gdg9pOJC6oBi0ceUVjozNEgjlmmpMJv0BUSeQziuiW7eGL
         GmQR6KBhCMxMQTpk+8t/rLXyj07yoEcm6DHB7NqZNFxKn0A/hSrl7h3Dx1Vz6cgOE36k
         1OLFkeBeqo8uM9EAjpj9azkSlIxV2MDnIJ/6m0XjRvfq7EoZaoVqrFTXrj8idTH06gYr
         +Z/DG9hoPVZgkUVnI0X3hf4aRPWQuaPc+5xl7eKPH+9owP+lzSuI+w+zUq7Oz2ZustaA
         jCudwxoO0xjXHaTdtKtU79Cfa5ci2z1FZrz2mvaD++xiwwRSBgJA4BI0F+GAmjNbNtbG
         uCiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798002724; x=1798607524;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7lbHtQPZuut8pI5ntnP60qgsFmCNOUva7+m3afUKkOo=;
        b=eLfWX20M/XZZdO6cHbAGXg1b3MJA+bjoHAFvZ3zNFDv88GgKj4d+pGpCtRuB3GeGz5
         P2E7fwHQvVl376rv2bFtzQLp0bj4eo+HDxlcyBRwKYyIGfPK1PD9cMM6r6DFZIhfZiQf
         O6W7eZfPImyZF8aPJkwhyle/Y4XxEKbGZGirJNlXD1nnjs70eFJhtPKbDlFJd0NUh5ie
         OqgnxjR+UMvDu0PdUeeofsnW7Femq24B/zN+SUGLswMeNWgzEKAj+jjcxotggNe8aug4
         R/85bcS90AWdp6mBJXbi3oUGx3vhn8GoRZnW0uub8/qYJx5O/mkuGd7K+6q29Jl3Orwx
         ZB6A==
X-Gm-Message-State: AB4q+uFQZ0Vcc10lQ1TP0xNio/+Gnz2Icxy94JfJR9rLEUNr8g4LUxgA
	4jge9lYtCTi6kZVbgDTeEbZeQ4z2h2tyE0Kk+2XR5LlrNm8mnPfmTQKy
X-Gm-Gg: AZFdTZeVO8KzY79TbKp4VNL35ZrKqMrRYotmE/BP8rHniWN25QpcuwXzBvkdMNlj6ug
	6M4s3onW8i3Fw3FTd2NQ0QEBFCbx/IMBgG8QS2+/r56/PZSxKs3+DzZq5hRdYOI5THhSDdmwEyT
	8SZuLuCVWCBgra++HPH85RdQcgPiPNQdTSr5jDlGuqqU0+p2v5VFEqZ7c9eXTfklZ9xXVYZwnQn
	MCHl8LECvsMZ16N/cPlxWnL5Lt1z8MfXnwuMRe398NwpA9fLfItoWtM3MOXZAhIQbyVFcpY+6e8
	0mArvkKkf93qCvxLi3EAVBgY+UJFCcfR3h734tAk2+IBCtDbRD5MUwbWF8syxhVj9h5pag2K1HV
	2gh1/bs/tK/eOupV6gvtyh4VR2sDy8OU0GH0PQiq2uEwr0IdgSFWJb4bGQPAZ88OHyhJX6/eqn0
	L5QTZmMdmfO7lKFDRqfHGp6hhjJfOKdGrspznXraOtFDlYuiWT4ezsueCIo5Nmdbw2psmTrBJUn
	wRMwnRV9bWphtbUoZdJ5r+forlfU64YKcvQDVs0l27kZDOlhcFIcmi9u+Dry80EFrAbxtw72M8r
	gA0Jvh567UGrT14AoFTMH2tMK99OQAEUK9tuYHV35FD5CPnPTpYlHvqTDYFMTH2/atAEo/ajnHd
	eP2l9Yyh8PvJgFxwUgMGgHFLFdS7OI8ckXXvhsR1OfaavBG/uoBL98MWM6odM0CWp5ZIQ0hG0Wz
	N/R3WdvHEPnnl+/9Av+p2Xn5ez8HgOzNvsvUF0ZmZo0p5Q/Y/VPS2neXWV+vT+p9p+fp0D7YFFa
	F/PpNKCkKJFL7Tunbdh5z+ajeXwwuhMgn+yvjSZ0QpAXht103AUNkj6HxnXtcue1ZMgXijNZU3t
	DnL+APwD1Qs=
X-Received: by 2002:a05:600c:8b74:b0:4bd:972f:d350 with SMTP id 5b1f17b1804b1-4bdcf8911aamr73734315e9.8.1798002724373;
        Tue, 22 Dec 2026 21:12:04 -0800 (PST)
Received: from DESKTOP-CFF38A7 (ppp-94-67-74-170.home.otenet.gr. [94.67.74.170])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm10587120f8f.33.2026.12.22.21.12.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:12:03 -0800 (PST)
From: nullKratos <jorgeekratos@gmail.com>
To: bpf@vger.kernel.org
Cc: linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	bjorn@kernel.org,
	pulehui@huawei.com,
	shuah@kernel.org
Subject: [RFC PATCH bpf-next v2 5/6] bpf: Test helper fixups and instruction permissions
Date: Wed, 23 Dec 2026 07:10:30 +0200
Message-ID: <c410627cf0cc5edbf372ab2c054f80f5e5148ce1.1798001241.git.jorgeekratos@gmail.com>
In-Reply-To: <cover.1798001241.git.jorgeekratos@gmail.com>
References: <cover.1798001241.git.jorgeekratos@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_211206_732205_3C94581A 
X-CRM114-Status: GOOD (  19.08  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check callback and per-CPU helper immediates, probe metadata with and
without a barrier, and zero-growth reservations at the size limit.
Exercise those cases with either setting of BPF_PROG_INSN_RO.

With protection enabled, inspect mapping permissions, check cross-page
updates and verify that two commits reuse storage without transferring
ownership twice. Exercise constant blinding, the final edit guard and
both JIT passes.

Signed-off-by: nullKratos <jorgeekratos@gmail.com>
---
 include/linux/bpf_verifier.h |   1 +
 kernel/bpf/Kconfig           |  12 +
 kernel/bpf/Makefile          |   1 +
 kernel/bpf/insn_ro_test.c    | 572 +++++++++++++++++++++++++++++++++++
 kernel/bpf/syscall.c         |   8 +-
 5 files changed, 587 insertions(+), 7 deletions(-)
 create mode 100644 kernel/bpf/insn_ro_test.c

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index b6938f276fb55ca8b61748c1476c3057530afbe6..e1d844ab74ce6e25e837a3fd52a736c07a95e784 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1914,6 +1914,7 @@ int bpf_patch_list_build(struct bpf_patch_list *pl, const struct bpf_prog *prog,
 void bpf_patch_image_free(struct bpf_patch_image *img);
 struct bpf_prog *bpf_patch_image_install(struct bpf_prog *prog, struct bpf_patch_image *img,
 					 struct bpf_patch_list *pl);
+int kern_sys_bpf(int cmd, union bpf_attr *attr, unsigned int size);
 int __must_check bpf_prog_seal_insns(struct bpf_prog *prog);
 int __must_check bpf_prog_replace_insns(struct bpf_prog *prog, u32 off,
 					const struct bpf_insn *insns, u32 cnt);
diff --git a/kernel/bpf/Kconfig b/kernel/bpf/Kconfig
index 5baca86e90ccef4ea72f20ac3c09090a746b7b7f..270e38845ba9d9735808fbf7380ee6e0ca6674f1 100644
--- a/kernel/bpf/Kconfig
+++ b/kernel/bpf/Kconfig
@@ -100,6 +100,18 @@ config BPF_PROG_INSN_RO
 
 	  If unsure, say N.
 
+config BPF_PROG_INSN_RO_KUNIT_TEST
+	bool "Test BPF instruction rewrites and page permissions" if !KUNIT_ALL_TESTS
+	depends on KUNIT=y && BPF_SYSCALL && BPF_JIT
+	depends on X86_64 || ARM64 || (RISCV && 64BIT)
+	default KUNIT_ALL_TESTS
+	help
+	  Test helper fixups, access metadata and patch list limits at boot.
+	  With BPF_PROG_INSN_RO enabled, also check page permissions before
+	  and after rewrites, including changes spanning two pages.
+
+	  If unsure, say N.
+
 config BPF_UNPRIV_DEFAULT_OFF
 	bool "Disable unprivileged BPF by default"
 	default y
diff --git a/kernel/bpf/Makefile b/kernel/bpf/Makefile
index 199c8635a71fe400bfab6db2b4addfec7509dbd9..ea8028c819c5b2275b5b759fc932d239eee4a732 100644
--- a/kernel/bpf/Makefile
+++ b/kernel/bpf/Makefile
@@ -1,5 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0
 obj-y := core.o
+obj-$(CONFIG_BPF_PROG_INSN_RO_KUNIT_TEST) += insn_ro_test.o
 ifneq ($(CONFIG_BPF_JIT_ALWAYS_ON),y)
 # ___bpf_prog_run() needs GCSE disabled on x86; see 3193c0836f203 for details
 cflags-nogcse-$(CONFIG_X86)$(CONFIG_CC_IS_GCC) := -fno-gcse
diff --git a/kernel/bpf/insn_ro_test.c b/kernel/bpf/insn_ro_test.c
new file mode 100644
index 0000000000000000000000000000000000000000..7e47af2b53b62f503fe092d3b05b1bfb7e1dca96
--- /dev/null
+++ b/kernel/bpf/insn_ro_test.c
@@ -0,0 +1,572 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Check the permissions of real verifier allocations without faulting on them. */
+#include <kunit/test.h>
+#include <linux/bpf_verifier.h>
+#include <linux/fdtable.h>
+#include <linux/filter.h>
+#include <linux/mm.h>
+#include <linux/vmalloc.h>
+
+#ifdef CONFIG_ARM64
+#include <linux/mmu_context.h>
+#endif
+
+static void free_fixup_env(void *ptr)
+{
+	struct bpf_verifier_env *env = ptr;
+
+	bpf_patch_list_free(env);
+	vfree(env->insn_aux_data);
+	if (env->prog)
+		__bpf_prog_free(env->prog);
+}
+
+static struct bpf_verifier_env *fixup_env(struct kunit *test, const struct bpf_insn *insns,
+					  u32 len)
+{
+	static const struct bpf_verifier_ops ops = { .get_func_proto = bpf_base_func_proto };
+	struct bpf_verifier_env *env;
+
+	env = kunit_kzalloc(test, sizeof(*env), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, env);
+	env->subprog_info = kunit_kcalloc(test, 2, sizeof(*env->subprog_info), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, env->subprog_info);
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, free_fixup_env, env), 0);
+	env->ops = &ops;
+	env->subprog_cnt = 1;
+	env->subprog_info[1].start = len;
+	env->insn_aux_data = vzalloc(array_size(len, sizeof(*env->insn_aux_data)));
+	KUNIT_ASSERT_NOT_NULL(test, env->insn_aux_data);
+	env->insn_aux_data_len = len;
+	env->prog = bpf_prog_alloc_for_verifier(bpf_prog_size(len), GFP_KERNEL, true);
+	KUNIT_ASSERT_NOT_NULL(test, env->prog);
+	env->prog->type = BPF_PROG_TYPE_SCHED_CLS;
+	env->prog->len = len;
+	memcpy(env->prog->insnsi, insns, len * sizeof(*insns));
+	KUNIT_ASSERT_EQ(test, bpf_prog_seal_insns(env->prog), 0);
+	return env;
+}
+
+/* Exercise both helper prefixes and the ordinary call in the same pass. */
+static void insn_ro_helper_calls(struct kunit *test)
+{
+	const struct bpf_insn calls[] = {
+		BPF_RAW_INSN(BPF_JMP | BPF_CALL, 0, 0, 0, BPF_FUNC_timer_set_callback),
+		BPF_RAW_INSN(BPF_JMP | BPF_CALL, 0, 0, 0, BPF_FUNC_per_cpu_ptr),
+		BPF_RAW_INSN(BPF_JMP | BPF_CALL, 0, 0, 0, BPF_FUNC_ktime_get_ns),
+		BPF_EXIT_INSN(),
+	};
+	struct bpf_verifier_env *env = fixup_env(test, calls, ARRAY_SIZE(calls));
+	const u32 pos[] = { 2, 4, 5 };
+	struct bpf_insn *out;
+	u32 i;
+
+	env->insn_aux_data[0].arg_prog = BPF_REG_3;
+	env->insn_aux_data[1].call_with_percpu_alloc_ptr = 1;
+	for (i = 0; i < ARRAY_SIZE(pos); i++)
+		KUNIT_ASSERT_NOT_NULL(test, bpf_base_func_proto(calls[i].imm, env->prog));
+	KUNIT_ASSERT_EQ(test, bpf_do_misc_fixups(env), 0);
+	KUNIT_ASSERT_EQ(test, env->prog->len, 7U);
+	out = env->prog->insnsi;
+	KUNIT_EXPECT_EQ(test, out[0].code, BPF_LD | BPF_IMM | BPF_DW);
+	KUNIT_EXPECT_EQ(test, (int)out[0].dst_reg, BPF_REG_3);
+	KUNIT_EXPECT_EQ(test, out[3].code, BPF_LDX | BPF_MEM | BPF_DW);
+	for (i = 0; i < ARRAY_SIZE(pos); i++) {
+		const struct bpf_func_proto *fn = bpf_base_func_proto(calls[i].imm, env->prog);
+		struct bpf_insn expected = BPF_EMIT_CALL(fn->func);
+
+		KUNIT_EXPECT_MEMEQ(test, &out[pos[i]], &expected, sizeof(expected));
+	}
+	KUNIT_EXPECT_EQ(test, out[6].code, BPF_JMP | BPF_EXIT);
+}
+
+/* The first three instructions already have liveness and stack annotations. */
+static void insn_ro_probe_metadata(struct kunit *test)
+{
+	const struct bpf_insn insns[] = {
+		BPF_LDX_MEM(BPF_W, BPF_REG_0, BPF_REG_1, 0),
+		BPF_LDX_MEM(BPF_H, BPF_REG_0, BPF_REG_1, 0),
+		BPF_ATOMIC_OP(BPF_W, BPF_CMPXCHG, BPF_REG_1, BPF_REG_2, 0),
+		BPF_LDX_MEM(BPF_B, BPF_REG_0, BPF_REG_1, 0),
+		BPF_EXIT_INSN(),
+	};
+	struct bpf_verifier_env *env = fixup_env(test, insns, ARRAY_SIZE(insns));
+	struct bpf_insn_aux_data *aux = env->insn_aux_data;
+	const struct bpf_insn *out;
+	int i;
+
+	aux[0].ptr_type = PTR_TO_BTF_ID;
+	aux[1].ptr_type = PTR_TO_ARENA;
+	aux[2].ptr_type = PTR_TO_ARENA;
+	aux[3].ptr_type = PTR_TO_ARENA;
+	aux[3].nospec = true;
+	for (i = 0; i < 3; i++)
+		aux[i].non_stack_access = true;
+	KUNIT_ASSERT_EQ(test, bpf_convert_ctx_accesses(env), 0);
+	KUNIT_ASSERT_EQ(test, env->prog->len, 6U);
+	out = env->prog->insnsi;
+	KUNIT_EXPECT_EQ(test, out[0].code, BPF_LDX | BPF_PROBE_MEM | BPF_W);
+	KUNIT_EXPECT_EQ(test, out[1].code, BPF_LDX | BPF_PROBE_MEM32 | BPF_H);
+	KUNIT_EXPECT_EQ(test, out[2].code, BPF_STX | BPF_PROBE_ATOMIC | BPF_W);
+	KUNIT_EXPECT_EQ(test, out[3].code, BPF_ST | BPF_NOSPEC);
+	KUNIT_EXPECT_EQ(test, out[4].code, BPF_LDX | BPF_PROBE_MEM32 | BPF_B);
+	KUNIT_EXPECT_EQ(test, out[5].code, BPF_JMP | BPF_EXIT);
+	for (i = 0; i < 3; i++) {
+		KUNIT_EXPECT_FALSE(test, env->insn_aux_data[i].zext_dst);
+		KUNIT_EXPECT_TRUE(test, env->insn_aux_data[i].non_stack_access);
+	}
+	KUNIT_EXPECT_EQ(test, env->prog->aux->num_exentries, 4U);
+}
+
+static void insn_ro_reserve_limit(struct kunit *test)
+{
+	struct bpf_patch_list pl = {
+		.insn_cnt = BPF_PROG_MAX_LEN,
+		.insn_cap = BPF_PROG_MAX_LEN,
+	};
+
+	KUNIT_EXPECT_EQ(test, bpf_patch_list_reserve_insns(&pl, 0), 0);
+	KUNIT_EXPECT_EQ(test, bpf_patch_list_reserve_insns(&pl, 1), -E2BIG);
+	KUNIT_EXPECT_EQ(test, bpf_patch_list_reserve_insns(&pl, U32_MAX), -E2BIG);
+	pl.insn_cnt--;
+	KUNIT_EXPECT_EQ(test, bpf_patch_list_reserve_insns(&pl, 1), 0);
+}
+
+#ifdef CONFIG_BPF_PROG_INSN_RO
+#define INSNS_PER_PAGE (PAGE_SIZE / sizeof(struct bpf_insn))
+
+/* Each test owns its allocation, so the page tables remain live throughout. */
+static void expect_pte(struct kunit *test, const void *ptr, bool writable)
+{
+	unsigned long addr = (unsigned long)kasan_reset_tag(ptr);
+	pgd_t *pgd = pgd_offset_k(addr);
+	p4d_t *p4d;
+	pud_t *pud;
+	pmd_t *pmd;
+	pte_t pte;
+
+	KUNIT_ASSERT_FALSE(test, pgd_none(*pgd) || pgd_leaf(*pgd) || pgd_bad(*pgd));
+	p4d = p4d_offset(pgd, addr);
+	KUNIT_ASSERT_FALSE(test, p4d_none(*p4d) || p4d_leaf(*p4d) || p4d_bad(*p4d));
+	pud = pud_offset(p4d, addr);
+	KUNIT_ASSERT_FALSE(test, pud_none(*pud) || pud_leaf(*pud) || pud_bad(*pud));
+	pmd = pmd_offset(pud, addr);
+	KUNIT_ASSERT_FALSE(test, pmd_none(*pmd) || pmd_leaf(*pmd) || pmd_bad(*pmd));
+	pte = ptep_get(pte_offset_kernel(pmd, addr));
+	KUNIT_ASSERT_TRUE(test, pte_present(pte));
+	KUNIT_EXPECT_EQ(test, !!pte_write(pte), writable);
+}
+
+static void expect_sealed(struct kunit *test, const struct bpf_prog *prog)
+{
+	u32 i;
+
+	KUNIT_ASSERT_TRUE(test, PAGE_ALIGNED(prog->insnsi));
+	KUNIT_ASSERT_GE(test, prog->pages, 2);
+	expect_pte(test, prog, true);
+	for (i = 0; i < prog->pages - 1; i++) {
+		const void *addr = prog->insnsi + i * INSNS_PER_PAGE;
+		struct page *page;
+
+		expect_pte(test, addr, false);
+#ifdef CONFIG_ARM64
+		if (!rodata_full)
+			continue;
+#endif
+		page = vmalloc_to_page(addr);
+		KUNIT_ASSERT_NOT_NULL(test, page);
+		expect_pte(test, page_address(page), false);
+	}
+}
+
+static void alloc_prog(struct kunit *test, u32 len, bool stats)
+{
+	struct bpf_prog *prog;
+
+	prog = bpf_prog_alloc_for_verifier(bpf_prog_size(len), GFP_KERNEL, stats);
+	KUNIT_ASSERT_NOT_NULL(test, prog);
+	test->priv = prog;
+	prog->len = len;
+	prog->insnsi[0] = BPF_MOV64_IMM(BPF_REG_0, 7);
+	prog->insnsi[len - 1] = BPF_EXIT_INSN();
+	KUNIT_ASSERT_EQ(test, bpf_prog_seal_insns(prog), 0);
+	expect_sealed(test, prog);
+}
+
+static void free_prog(struct kunit *test)
+{
+	if (test->priv)
+		__bpf_prog_free(test->priv);
+}
+
+static void insn_ro_reuse(struct kunit *test)
+{
+	const struct bpf_insn insns[] = { BPF_MOV64_IMM(BPF_REG_0, 7), BPF_EXIT_INSN() };
+	const struct bpf_insn patch[] = {
+		BPF_MOV64_IMM(BPF_REG_0, 4),
+		BPF_MOV64_IMM(BPF_REG_0, 5),
+	};
+	struct bpf_verifier_env *env = fixup_env(test, insns, ARRAY_SIZE(insns));
+	struct bpf_prog *orig = env->prog, *second;
+	struct bpf_prog_aux *aux = orig->aux;
+	const struct bpf_insn *last;
+
+	last = bpf_patch_list_add(env, 0, patch, ARRAY_SIZE(patch));
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, last);
+	KUNIT_ASSERT_EQ(test, bpf_patch_list_commit(env), 0);
+	second = env->prog;
+	KUNIT_ASSERT_PTR_NE(test, second, orig);
+	KUNIT_ASSERT_PTR_EQ(test, env->patch_list.spare, orig);
+	KUNIT_EXPECT_NULL(test, orig->aux);
+	KUNIT_EXPECT_FALSE(test, orig->stats);
+	expect_sealed(test, orig);
+	expect_sealed(test, second);
+
+	last = bpf_patch_list_add(env, 1, patch, ARRAY_SIZE(patch));
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, last);
+	KUNIT_ASSERT_EQ(test, bpf_patch_list_commit(env), 0);
+	KUNIT_ASSERT_PTR_EQ(test, env->prog, orig);
+	KUNIT_ASSERT_PTR_EQ(test, env->patch_list.spare, second);
+	KUNIT_ASSERT_PTR_EQ(test, orig->aux, aux);
+	KUNIT_ASSERT_PTR_EQ(test, aux->prog, orig);
+	KUNIT_EXPECT_EQ(test, orig->len, 4U);
+	KUNIT_EXPECT_EQ(test, orig->insnsi[2].imm, 5);
+	KUNIT_EXPECT_EQ(test, orig->insnsi[3].code, BPF_JMP | BPF_EXIT);
+	expect_sealed(test, orig);
+	expect_sealed(test, second);
+}
+
+static void insn_ro_batch(struct kunit *test)
+{
+	const struct bpf_insn first = BPF_MOV64_IMM(BPF_REG_0, 11);
+	const struct bpf_insn gap = BPF_MOV64_IMM(BPF_REG_0, 23);
+	const struct bpf_insn last = BPF_MOV64_IMM(BPF_REG_0, 37);
+	struct bpf_insn_batch batch __free(bpf_insn_batch) = {};
+	struct bpf_prog *prog;
+
+	alloc_prog(test, 5, true);
+	prog = test->priv;
+	KUNIT_ASSERT_EQ(test, bpf_prog_queue_insns(prog, &batch, 0, &first, 1), 0);
+	KUNIT_ASSERT_EQ(test, bpf_prog_replace_insn(prog, 1, gap), 0);
+	KUNIT_ASSERT_EQ(test, bpf_prog_queue_insns(prog, &batch, 2, &last, 1), 0);
+	KUNIT_EXPECT_EQ(test, batch.cnt, 3U);
+	KUNIT_ASSERT_EQ(test, bpf_prog_queue_insns(prog, &batch, 0, &last, 1), 0);
+	KUNIT_EXPECT_EQ(test, prog->insnsi[0].imm, 11);
+	KUNIT_EXPECT_EQ(test, prog->insnsi[1].imm, 23);
+	KUNIT_EXPECT_EQ(test, prog->insnsi[2].imm, 37);
+	KUNIT_ASSERT_EQ(test, bpf_prog_flush_insns(prog, &batch), 0);
+	KUNIT_EXPECT_EQ(test, prog->insnsi[0].imm, 37);
+	KUNIT_EXPECT_EQ(test, bpf_prog_queue_insns(prog, &batch, U32_MAX, &last, 1), -EINVAL);
+	KUNIT_EXPECT_EQ(test, bpf_prog_replace_insns(prog, prog->len, &last, 0), 0);
+	expect_sealed(test, prog);
+}
+
+static void insn_ro_rewrite(struct kunit *test)
+{
+	struct bpf_insn mov = BPF_MOV64_IMM(BPF_REG_0, 19);
+	struct bpf_prog *prog;
+
+	alloc_prog(test, 2, true);
+	prog = test->priv;
+	KUNIT_ASSERT_EQ(test, bpf_prog_replace_insn(prog, 0, mov), 0);
+	KUNIT_EXPECT_MEMEQ(test, prog->insnsi, &mov, sizeof(mov));
+	KUNIT_EXPECT_EQ(test, bpf_prog_replace_insn(prog, prog->len, mov), -EINVAL);
+	KUNIT_EXPECT_EQ(test, bpf_prog_replace_insn(prog, U32_MAX, mov), -EINVAL);
+	KUNIT_EXPECT_EQ(test, prog->insnsi[1].code, BPF_JMP | BPF_EXIT);
+	expect_sealed(test, prog);
+}
+
+static void insn_ro_limits(struct kunit *test)
+{
+	struct bpf_insn_batch batch __free(bpf_insn_batch) = {};
+	struct bpf_patch_list pl = {};
+	struct bpf_patch_image img;
+	struct bpf_insn mov = BPF_MOV64_IMM(BPF_REG_0, 19);
+	struct bpf_prog *prog;
+
+	prog = bpf_prog_alloc(bpf_prog_size(2), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, prog);
+	KUNIT_EXPECT_EQ(test, bpf_prog_seal_insns(prog), -EINVAL);
+	__bpf_prog_free(prog);
+
+	alloc_prog(test, 2, true);
+	prog = test->priv;
+	KUNIT_EXPECT_EQ(test, bpf_prog_queue_imm64(prog, &batch, 1, 0), -EINVAL);
+	prog->len = INSNS_PER_PAGE + 1;
+	KUNIT_EXPECT_EQ(test, bpf_prog_replace_insn(prog, 0, mov), -EINVAL);
+	prog->len = 2;
+	KUNIT_ASSERT_EQ(test, bpf_prog_lock_ro(prog), 0);
+	KUNIT_EXPECT_TRUE(test, prog->insns_final);
+	KUNIT_EXPECT_EQ(test, bpf_prog_replace_insn(prog, 0, mov), -EPERM);
+	KUNIT_EXPECT_EQ(test, bpf_prog_queue_insns(prog, &batch, 0, &mov, 1), -EPERM);
+	KUNIT_EXPECT_EQ(test, bpf_patch_list_build(&pl, prog, &img), -EPERM);
+	bpf_patch_image_free(&img);
+	KUNIT_EXPECT_EQ(test, prog->insnsi[0].imm, 7);
+	expect_pte(test, prog->insnsi, false);
+}
+
+#ifndef CONFIG_BPF_JIT_ALWAYS_ON
+static void insn_ro_interpreter(struct kunit *test)
+{
+	struct bpf_prog *prog;
+
+	alloc_prog(test, 2, true);
+	prog = test->priv;
+	KUNIT_ASSERT_EQ(test, bpf_prog_lock_ro(prog), 0);
+	expect_pte(test, prog, false);
+	expect_pte(test, prog->insnsi, false);
+}
+#endif
+
+static void insn_ro_cross_page(struct kunit *test)
+{
+	struct bpf_insn_batch batch __free(bpf_insn_batch) = {};
+	const struct bpf_insn pair[] = { BPF_LD_IMM64(BPF_REG_0, 1) };
+	const u64 value = 0x1234567887654321ULL;
+	u32 off = INSNS_PER_PAGE - 1;
+	struct bpf_prog *prog;
+
+	alloc_prog(test, off + 3, false);
+	prog = test->priv;
+	KUNIT_ASSERT_FALSE(test, prog->stats);
+	KUNIT_ASSERT_EQ(test, bpf_prog_replace_insns(prog, off, pair, ARRAY_SIZE(pair)), 0);
+	KUNIT_ASSERT_EQ(test, bpf_prog_queue_imm64(prog, &batch, off, value), 0);
+	KUNIT_ASSERT_EQ(test, bpf_prog_flush_insns(prog, &batch), 0);
+	KUNIT_EXPECT_EQ(test, (u32)prog->insnsi[off].imm, lower_32_bits(value));
+	KUNIT_EXPECT_EQ(test, (u32)prog->insnsi[off + 1].imm, upper_32_bits(value));
+	expect_sealed(test, prog);
+}
+
+static void insn_ro_resize(struct kunit *test)
+{
+	struct bpf_prog *prog, *new;
+	struct bpf_prog_aux *aux;
+
+	alloc_prog(test, 2, true);
+	prog = test->priv;
+	aux = prog->aux;
+	new = bpf_prog_realloc(prog, bpf_prog_size(2 * INSNS_PER_PAGE + 1), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, new);
+	test->priv = new;
+	KUNIT_EXPECT_PTR_EQ(test, new->aux, aux);
+	KUNIT_EXPECT_PTR_EQ(test, aux->prog, new);
+	KUNIT_EXPECT_EQ(test, new->len, 2U);
+	KUNIT_EXPECT_EQ(test, new->insnsi[0].imm, 7);
+	KUNIT_EXPECT_EQ(test, new->insnsi[1].code, BPF_JMP | BPF_EXIT);
+	KUNIT_EXPECT_EQ(test, new->pages, 4);
+	KUNIT_EXPECT_NULL(test, bpf_prog_realloc(new, U32_MAX, GFP_KERNEL));
+	KUNIT_EXPECT_PTR_EQ(test, aux->prog, new);
+	expect_sealed(test, new);
+}
+
+KUNIT_DEFINE_ACTION_WRAPPER(free_test_image, bpf_patch_image_free, struct bpf_patch_image *);
+KUNIT_DEFINE_ACTION_WRAPPER(put_test_prog, bpf_prog_put, struct bpf_prog *);
+
+KUNIT_DEFINE_ACTION_WRAPPER(free_test_queue, bpf_patch_list_release, struct bpf_patch_list *);
+
+/* Queue edits leave the source program intact. */
+static void insn_ro_queue(struct kunit *test)
+{
+	const struct bpf_insn patch[] = {
+		BPF_MOV64_IMM(BPF_REG_0, 1),
+		BPF_ALU64_IMM(BPF_ADD, BPF_REG_0, 2),
+	};
+	struct bpf_insn tail = BPF_ALU64_IMM(BPF_ADD, BPF_REG_0, 3);
+	struct bpf_insn head = BPF_MOV64_IMM(BPF_REG_0, 4);
+	struct bpf_patch_list *pl;
+	const struct bpf_insn *last;
+	struct bpf_insn *insns;
+	struct bpf_prog *prog;
+	int ret;
+
+	alloc_prog(test, 2, true);
+	prog = test->priv;
+	pl = kunit_kzalloc(test, sizeof(*pl), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, pl);
+	ret = kunit_add_action_or_reset(test, free_test_queue, pl);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	last = __bpf_patch_list_add(pl, prog, 0, patch, ARRAY_SIZE(patch));
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, last);
+	last = __bpf_patch_list_add(pl, prog, 0, &tail, 1);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, last);
+	KUNIT_ASSERT_EQ(test, __bpf_patch_list_insert(pl, prog, 0, &head, 1, false), 0);
+	KUNIT_EXPECT_MEMEQ(test, &pl->insns[0], &head, sizeof(head));
+	KUNIT_EXPECT_MEMEQ(test, &pl->insns[1], &patch[0], sizeof(head));
+	KUNIT_EXPECT_MEMEQ(test, &pl->insns[2], &tail, sizeof(tail));
+
+	insns = kunit_kzalloc(test, PAGE_SIZE, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, insns);
+	insns[INSNS_PER_PAGE - 1] = tail;
+	ret = __bpf_patch_list_insert(pl, prog, 0, insns, INSNS_PER_PAGE, true);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_ASSERT_EQ(test, pl->insn_cnt, (u32)INSNS_PER_PAGE + 3);
+	KUNIT_EXPECT_MEMEQ(test, &pl->insns[0], &head, sizeof(head));
+	KUNIT_EXPECT_MEMEQ(test, &pl->insns[3], insns, PAGE_SIZE);
+	KUNIT_EXPECT_EQ(test, prog->insnsi[0].imm, 7);
+	expect_sealed(test, prog);
+}
+
+/* Build a replacement, discard it, then repeat and install it. */
+static void insn_ro_patch_image(struct kunit *test)
+{
+	struct bpf_insn insns[] = {
+		BPF_MOV64_IMM(BPF_REG_0, 3),
+		BPF_ALU64_IMM(BPF_ADD, BPF_REG_0, 4),
+	};
+	struct bpf_insn_patch patch = { .off = 0, .len = ARRAY_SIZE(insns), .self = 1 };
+	struct bpf_patch_list pl = {
+		.patches = &patch, .cnt = 1,
+		.insns = insns, .insn_cnt = ARRAY_SIZE(insns),
+	};
+	struct bpf_patch_image *img;
+	struct bpf_prog *prog;
+	int ret;
+
+	alloc_prog(test, 2, true);
+	prog = test->priv;
+	img = kunit_kzalloc(test, sizeof(*img), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, img);
+	ret = kunit_add_action_or_reset(test, free_test_image, img);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_ASSERT_EQ(test, bpf_patch_list_build(&pl, prog, img), 0);
+	KUNIT_ASSERT_NOT_NULL(test, img->replacement);
+	expect_sealed(test, img->replacement);
+	bpf_patch_image_free(img);
+	KUNIT_ASSERT_PTR_EQ(test, prog->aux->prog, prog);
+	KUNIT_ASSERT_EQ(test, prog->insnsi[0].imm, 7);
+	expect_sealed(test, prog);
+
+	KUNIT_ASSERT_EQ(test, bpf_patch_list_build(&pl, prog, img), 0);
+	prog = bpf_patch_image_install(prog, img, &pl);
+	test->priv = prog;
+	KUNIT_ASSERT_NOT_NULL(test, pl.spare);
+	__bpf_prog_free(pl.spare);
+	KUNIT_EXPECT_PTR_EQ(test, prog->aux->prog, prog);
+	KUNIT_EXPECT_EQ(test, prog->len, 3U);
+	KUNIT_EXPECT_MEMEQ(test, prog->insnsi, insns, sizeof(insns));
+	KUNIT_EXPECT_EQ(test, prog->insnsi[2].code, BPF_JMP | BPF_EXIT);
+	expect_sealed(test, prog);
+}
+
+/* Keep the unblinded image unchanged until the JIT chooses its result. */
+static void insn_ro_blinding(struct kunit *test)
+{
+	struct bpf_insn mov = BPF_MOV64_IMM(BPF_REG_0, 0);
+	struct bpf_prog *orig, *new;
+
+	alloc_prog(test, 2, true);
+	orig = test->priv;
+	orig->blinding_requested = 1;
+
+	/* Multi-insn replacement and fallback to the original. */
+	new = bpf_jit_blind_constants(NULL, orig);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, new);
+	KUNIT_ASSERT_PTR_NE(test, new, orig);
+	KUNIT_EXPECT_TRUE(test, new->blinded);
+	KUNIT_EXPECT_GT(test, new->len, orig->len);
+	KUNIT_EXPECT_EQ(test, orig->insnsi[0].imm, 7);
+	expect_sealed(test, new);
+	expect_sealed(test, orig);
+	bpf_jit_prog_release_other(orig, new);
+	KUNIT_EXPECT_PTR_EQ(test, orig->aux->prog, orig);
+
+	/* A zero MOV becomes one XOR. It still needs its own image. */
+	KUNIT_ASSERT_EQ(test, bpf_prog_replace_insn(orig, 0, mov), 0);
+	new = bpf_jit_blind_constants(NULL, orig);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, new);
+	KUNIT_ASSERT_PTR_NE(test, new, orig);
+	KUNIT_EXPECT_EQ(test, new->len, orig->len);
+	KUNIT_EXPECT_EQ(test, BPF_OP(new->insnsi[0].code), BPF_XOR);
+	KUNIT_EXPECT_MEMEQ(test, orig->insnsi, &mov, sizeof(mov));
+	expect_sealed(test, new);
+	bpf_jit_prog_release_other(orig, new);
+
+	/* With no constants, promotion still transfers ownership once. */
+	mov = BPF_MOV64_REG(BPF_REG_0, BPF_REG_1);
+	KUNIT_ASSERT_EQ(test, bpf_prog_replace_insn(orig, 0, mov), 0);
+	new = bpf_jit_blind_constants(NULL, orig);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, new);
+	KUNIT_ASSERT_PTR_NE(test, new, orig);
+	KUNIT_EXPECT_EQ(test, new->len, orig->len);
+	KUNIT_EXPECT_MEMEQ(test, orig->insnsi, new->insnsi, bpf_prog_insn_size(orig));
+	bpf_jit_prog_release_other(new, orig);
+	test->priv = new;
+	KUNIT_EXPECT_PTR_EQ(test, new->aux->prog, new);
+	expect_sealed(test, new);
+}
+
+/* Use the in-kernel loader to exercise real verification and both JIT passes. */
+static void insn_ro_jit(struct kunit *test)
+{
+	const struct bpf_insn insns[] = {
+		BPF_CALL_REL(1),
+		BPF_EXIT_INSN(),
+		BPF_MOV64_IMM(BPF_REG_0, 7),
+		BPF_EXIT_INSN(),
+	};
+	union bpf_attr attr = {
+		.prog_type = BPF_PROG_TYPE_SYSCALL,
+		.prog_flags = BPF_F_SLEEPABLE,
+		.insn_cnt = ARRAY_SIZE(insns),
+		.insns = (unsigned long)insns,
+		.license = (unsigned long)"GPL",
+	};
+	struct bpf_prog *prog;
+	int fd, ret;
+	u32 i;
+
+	if (!ebpf_jit_enabled())
+		kunit_skip(test, "BPF JIT disabled at boot");
+	fd = kern_sys_bpf(BPF_PROG_LOAD, &attr, sizeof(attr));
+	KUNIT_ASSERT_GE(test, fd, 0);
+	prog = bpf_prog_get(fd);
+	close_fd(fd);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, prog);
+	ret = kunit_add_action_or_reset(test, put_test_prog, prog);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_ASSERT_TRUE(test, prog->jited);
+	KUNIT_EXPECT_TRUE(test, prog->insns_final);
+	expect_sealed(test, prog);
+	KUNIT_ASSERT_EQ(test, prog->aux->func_cnt, 2U);
+	KUNIT_ASSERT_NOT_NULL(test, prog->aux->func[0]->aux->subprog_pack);
+	KUNIT_EXPECT_PTR_EQ(test, prog->aux->func[0]->aux->subprog_pack,
+			    prog->aux->func[1]->aux->subprog_pack);
+	for (i = 0; i < prog->aux->func_cnt; i++) {
+		KUNIT_EXPECT_TRUE(test, prog->aux->func[i]->insns_final);
+		expect_sealed(test, prog->aux->func[i]);
+	}
+}
+
+#endif
+
+static struct kunit_case insn_ro_cases[] = {
+	KUNIT_CASE(insn_ro_reserve_limit),
+	KUNIT_CASE(insn_ro_helper_calls),
+	KUNIT_CASE(insn_ro_probe_metadata),
+#ifdef CONFIG_BPF_PROG_INSN_RO
+	KUNIT_CASE(insn_ro_batch),
+	KUNIT_CASE(insn_ro_reuse),
+	KUNIT_CASE(insn_ro_rewrite),
+	KUNIT_CASE(insn_ro_limits),
+#ifndef CONFIG_BPF_JIT_ALWAYS_ON
+	KUNIT_CASE(insn_ro_interpreter),
+#endif
+	KUNIT_CASE(insn_ro_queue),
+	KUNIT_CASE(insn_ro_cross_page),
+	KUNIT_CASE(insn_ro_resize),
+	KUNIT_CASE(insn_ro_patch_image),
+	KUNIT_CASE(insn_ro_blinding),
+	KUNIT_CASE(insn_ro_jit),
+#endif
+	{}
+};
+
+static struct kunit_suite insn_ro_suite = {
+	.name = "bpf-insn-ro",
+#ifdef CONFIG_BPF_PROG_INSN_RO
+	.exit = free_prog,
+#endif
+	.test_cases = insn_ro_cases,
+};
+
+kunit_test_suite(insn_ro_suite);
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index b56fabd1dadf2a8475f049adb0983b5e2af43c1b..5d42f938339da960953df60b40f90f4153aa6e6a 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -6963,13 +6963,7 @@ BPF_CALL_3(bpf_sys_bpf, int, cmd, union bpf_attr *, attr, u32, attr_size)
 	return __sys_bpf(cmd, KERNEL_BPFPTR(attr), attr_size, KERNEL_BPFPTR(NULL), 0);
 }
 
-/* To shut up -Wmissing-prototypes.
- * This function is used by the kernel light skeleton
- * to load bpf programs when modules are loaded or during kernel boot.
- * See tools/lib/bpf/skel_internal.h
- */
-int kern_sys_bpf(int cmd, union bpf_attr *attr, unsigned int size);
-
+/* Used by the in-kernel light skeleton loader and BPF tests. */
 int kern_sys_bpf(int cmd, union bpf_attr *attr, unsigned int size)
 {
 	struct bpf_prog * __maybe_unused prog;

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
