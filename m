Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB0D8606A6A3
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 02:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nBzLtFq4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LMezUOLZh2rIeD+HdkjXCVbE48BK44xTDtsfum76ZDw=; b=nBzLtFq4H+Q7I4ueLG8V4Y5CuQ
	rh+tIR3S8GnNeQ2ocZKC75NB89fHa2f6+mp6WbAmcIn2n+T5v3F4/p5i2RpNP5OQROhrPw1Sde3dr
	LBUokITc2WvTqskvRCpqtb1ieaJp/U7+qMRCVa6qZbIuVhcWnqZQNIu9KUIP2zxIqdxWfUjAVi7Z4
	SksU09U43LgjOvDkMYJCjqUPeEA7h7uwe+jd+yY44ZdJTWky7y5fMZDhq+oi7hUTMt9LO4QkFkU3H
	6c2+/YhguNYiwjj9QCk2QZOP5tsRM+t/yhdJrUuGsVX9xk5IL1TR0/PnneTmTfJ5jQj0cW5jpnzBm
	wf3YjMHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYa4h-00000009xXY-37sq;
	Wed, 02 Dec 2026 02:28:03 +0000
Received: from dggmsgout12.his.huawei.com ([124.71.93.112])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYa4c-00000009xVG-0V8Z
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 02:28:01 +0000
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jfM9Q1QRpz20Bp
	for <linux-riscv@lists.infradead.org>; Wed,  2 Dec 2026 10:27:38 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.252])
	by mail.maildlp.com (Postfix) with ESMTP id 9E4674056D
	for <linux-riscv@lists.infradead.org>; Wed,  2 Dec 2026 10:27:53 +0800 (CST)
Received: from ultra.huawei.com (unknown [10.90.53.71])
	by APP3 (Coremail) with UTF8SMTPA id _Ch0CgCHjP8ngg9rQwEQGg--.2592S6;
	Wed, 02 Dec 2026 10:27:53 +0800 (CST)
From: Pu Lehui <pulehui@huaweicloud.com>
To: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	bpf@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Puranjay Mohan <puranjay@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Pu Lehui <pulehui@huawei.com>,
	Pu Lehui <pulehui@huaweicloud.com>
Subject: [PATCH bpf-next v2 4/4] riscv, bpf: Remove arch_bpf_trampoline_skip
Date: Wed,  2 Dec 2026 02:32:37 +0000
Message-Id: <20261202023237.3775024-5-pulehui@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202023237.3775024-1-pulehui@huaweicloud.com>
References: <20261202023237.3775024-1-pulehui@huaweicloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _Ch0CgCHjP8ngg9rQwEQGg--.2592S6
X-Coremail-Antispam: 1UD129KBjvJXoW7Zw4Uur48GFy8Jr1fZrWkJFb_yoW8KrWkpF
	sxCrsxArWDXr48XFn2qa18Xr15t3yvgF17JrWvkay0yay2vr98tFWvkwn0vr9YkFW8Cr1a
	vFZ09asxZw1DZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmq14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_JF0E3s1l82xGYI
	kIc2x26xkF7I0E14v26ryj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2
	z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr1j6F
	4UJwA2z4x0Y4vEx4A2jsIE14v26F4UJVW0owA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE
	3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2I
	x0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8
	JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I648v4I1lFIxGxcIEc7CjxVA2Y2
	ka0xkIwI1lc7CjxVAaw2AFwI0_GFv_Wryl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Y
	z7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zV
	AF1VAY17CE14v26r4a6rW5MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4l
	IxAIcVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r
	1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIY
	CTnIWIevJa73UjIFyTuYvjTRNdb1DUUUU
X-CM-SenderInfo: psxovxtxl6x35dzhxuhorxvhhfrp/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_182758_499284_F33D79C7 
X-CRM114-Status: GOOD (  10.92  )
X-Spam-Score: -2.6 (--)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Pu Lehui <pulehui@huawei.com>

Now that the preceding commit extends bpf_arch_text_poke() to cover the
functionality of arch_bpf_trampoline_skip(), the RV64-specific
implementation is redundant. Remove it in favor of the generic weak
implementation which calls bpf_arch_text_poke().

Also align the skip nop in invoke_bpf_prog() to 4 bytes with c.nop when
RVC is enabled, as bpf_arch_text_poke() requires 4-byte alignment for
atomic single-instruction patching.

Signed-off-by: Pu Lehui <pulehui@huawei.com>
---
 arch/riscv/net/bpf_jit_comp64.c | 25 +++++--------------------
 1 file changed, 5 insertions(+), 20 deletions(-)

diff --git a/arch/riscv/net/bpf_jit_comp64.c b/arch/riscv/net/bpf_jit_comp64.c
index ac655db5239f..7d15617aee1b 100644
--- a/arch/riscv/net/bpf_jit_comp64.c
+++ b/arch/riscv/net/bpf_jit_comp64.c
@@ -10,7 +10,6 @@
 #include <linux/filter.h>
 #include <linux/memory.h>
 #include <linux/smp.h>
-#include <linux/stop_machine.h>
 #include <asm/text-patching.h>
 #include <asm/cfi.h>
 #include <asm/percpu.h>
@@ -918,24 +917,6 @@ static int gen_poke_insn(void *target, void *ip, void *plt_slot, u32 *insn,
 	return 0;
 }
 
-int arch_bpf_trampoline_skip(void *nop, void *target)
-{
-	u32 old_insn = rv_nop();
-	u32 new_insn = rv_jal(RV_REG_ZERO, (target - nop) >> 1);
-	int ret;
-
-	if (memcmp(nop, &old_insn, sizeof(old_insn)))
-		return -EFAULT;
-
-	cpus_read_lock();
-	mutex_lock(&text_mutex);
-	ret = patch_text(nop, &new_insn, sizeof(new_insn));
-	mutex_unlock(&text_mutex);
-	cpus_read_unlock();
-
-	return ret;
-}
-
 int bpf_arch_text_poke(void *ip, enum bpf_text_poke_type old_t,
 		       enum bpf_text_poke_type new_t, void *old_addr,
 		       void *new_addr)
@@ -1083,8 +1064,12 @@ static int invoke_bpf_prog(struct bpf_tramp_image *im, struct bpf_tramp_node *no
 	int ret, branch_off;
 	struct bpf_prog *p = node->link->prog;
 	int cookie_off = offsetof(struct bpf_tramp_run_ctx, bpf_cookie);
-	void *skip = ctx->ro_insns + ctx->ninsns;
+	void *skip;
 
+	/* make sure skip address is 4-byte aligned */
+	if (rvc_enabled() && (ninsns_rvoff(ctx->ninsns) & 2))
+		emitc(rvc_nop(), ctx);
+	skip = ctx->ro_insns + ctx->ninsns;
 	/* nop, patched to a jal over this prog when it is detached */
 	emit(rv_nop(), ctx);
 
-- 
2.34.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
