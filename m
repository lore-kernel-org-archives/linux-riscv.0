Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2F4A606A684
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 02:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S3NHAgeg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=TKF4C311
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xKjkYSHw1WoBroXFif+i/wREv4G9gbq/QsQvTXIdCxY=; b=S3NHAgegRomFMP8REA/rznhvFl
	7JqDQgsNP2vuc136u4VB04533jqrl0ZewdgZv2+zMYMQ3DROM6mIiV4M1yNZHKGTRIwMu3gbvNrh8
	vamgp8g2dHIfxvgn4fmIbcqpK9i+5RK/5wjTJVZJooRNB13GL9GMM575EVGk/y7w9FruO0f+OhqEW
	TJR3W9momgabPmKDLwXW/9SJ/99Tj4/PRGpsSACNZRmBNmEhMjc9sLsd77tT25o+gUsuRHmfy2VdO
	qJ8vAqMXVUlYUBfFmJ3U/K7bD6mTDSzwTOwDVsr15I5oTQvjq7nRatOcmm6gfxI7RWLOBKwDHPRPH
	aMdREzZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi0lC-00000001Tlj-3L6p;
	Mon, 28 Dec 2026 02:46:54 +0000
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi0lA-00000001Tkk-20dO
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 02:46:53 +0000
Received: by mail-pl1-x633.google.com with SMTP id d9443c01a7336-2f71d900664so41803095ad.0
        for <linux-riscv@lists.infradead.org>; Sun, 27 Dec 2026 18:46:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798426009; x=1799030809; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2UcxhUx/HI6XVgbgB5poa5XYHZFsmEyulcycGyJWpNY=;
        b=TKF4C3116KtL6wOBKO9ut0+O3u+5qI3dUoBdHgWbGkgO+uhoQ15K2r8RzxdSLWHePO
         aywQ1AD3irEZM21nWgZ8zrNaErqPXxGbI4ll5MXLIimwe7GnxYVv/2YJokRbMS2leND5
         HsbOIsmDQocTTHCVoKKPRF8MgeKcDyNB+QIRzPxc0CT5UqmA3pk4xMo3/isEsPOcy7BD
         vVEUpwPJwFJj3OECK7EcfFp/xHhH4fXTAxe0IEAg5o9ybnlFZmDwUjgxCI6FjpK5nd+R
         FTozoCospTDhcTG+p6NdPsMwfxQx34zvJqc7ZdCCGZ+0iZGNb9Zp+WleESlank0FmIa0
         XGhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798426009; x=1799030809;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2UcxhUx/HI6XVgbgB5poa5XYHZFsmEyulcycGyJWpNY=;
        b=AITyd1biYMCB1XfM/JYd6LnEqcjp0noi1Yy/7dMsmXTVH5ptfTHPkvi2uwBFkVgQZq
         0qJZME7PGdkT/Wy2d5zyTApKE2piV7eyUcrFumZ2BBUQNsTscaVdLvZhL9/zkJ0UWkqD
         LbizbzjUMuQKVsxkOniBW2686vIN0IXI5o2fhASOcCSxNfqVjCesMGMQA5cIqe9UjGWK
         UgmfTGcjbeb7XwP1wmXbpqPD5apqDI/uoKk26MfcaZPmxasv9ncRFAps/y8+FS2zy9pZ
         B0DwlUlRXj1lBmvwukNDouSg11+9Drk2b66fSxh7fMRUdGLz3AnM4T0dvfuRhiVvvy5y
         JQLQ==
X-Forwarded-Encrypted: i=1; AL+hErEC9jkau2apIzcKSVvo57SsSjuwe2IXzwIc+tkUfg1Z1wxCMhgpyZak2T8sZN4ZCJ5MfIRGXk4zGvL1TA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHGbeZ+2cJFtMSBsRKfwya8vOBJCRbBJscC38GK6FZT+BMaunzl
	1gUxRlS+BWT1GLeQYq5xcWVHhbNgxLXHRypdhh5fkjWyfSOdvCKkQAKjwAFCS6NiW+M=
X-Gm-Gg: AZFdTZceN8j0MnhlsSLPh6CLdglI1B6uOQdyXbuJffCSFU0XI4XLAP6pjZqYgP1zJJV
	kLBMt4ygsnaPbx/NOWJ9O2/P+lc+fegIywZNmYIlV1pLnBgl7q+MhIntTfY/BZxKaDkSv4CFmeM
	8KJW6fk1Em45JARHUV5xMnCbKoORRVgSQeWIk29XCCDx4j6bkF+YWKF+gs9mae0ZV7Kt6Vj70WY
	MzZpKt1AE02zfkuMbS5OpVe6Qo6+m9CVZFedCRgiT2KkRN7vmzt/a8IKuTJRlVFJlF6eyIkFecM
	oCeLjPr3wexqHPfdbuy+vstetGWwFKEljxQBXtniXQG/tAcWiHFCNOkKLy9CWXoTKQHRrJe3XMC
	Xndzq2Ms6QhFH4UgCnMRbsfqgciP5VadZ7h41fkMJMItaL7g9ELTOlf7WRwE2Cn43IdbWUXWqVS
	GBDB9lNN05iltTK5fYiLokTwm1NYmh1VX0OEscqEtlJbV1pF6MbDkYdDxq3I82JCyl1M16Cj2pv
	wHbUdBP+IDFAE4SBh6DLTs1TRWwuiQKM3nOK83mEw2WhVm2qiUK7uPGpX6SGlWZPs7GtNgKUZIJ
	vPv52coHxExTBSirR2hlmTX6L68OVNnrMYlm+1ayj+Zxt8o/WXGpLad+uZLYgJQ7iZIFYgFjwi1
	khF4OAM6USO8gjQ==
X-Received: by 2002:a17:902:c40c:b0:2f7:7250:3762 with SMTP id d9443c01a7336-2f772503e2emr151596715ad.34.1798426009023;
        Sun, 27 Dec 2026 18:46:49 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7882f4b09sm99686275ad.33.2026.12.27.18.46.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 18:46:48 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu
Cc: alex@ghiti.fr,
	anup@brainfault.org,
	atish.patra@linux.dev,
	oleg@redhat.com,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [PATCH 0/5] riscv: fpu: Reduce FP save and restore overhead
Date: Mon, 28 Dec 2026 10:46:28 +0800
Message-Id: <20261228024633.96310-1-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_184652_529684_4F53BC71 
X-CRM114-Status: UNSURE (   7.17  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changes
-------

An FP task can leave its state in the registers when it switches to
idle or another task with FS off. Reuse the state if the task returns
to the same CPU and still owns the registers.

Keep FS enabled across the save and restore when a context switch
needs both, cutting FS writes from four to two. Keeping FS enabled
from kernel_fpu_begin() to kernel_fpu_end() cuts writes from six to
two with dirty user FP state and from four to two with clean state.

Performance
-----------

For 4 KiB random direct reads (psync, depth 1), register reuse reduced
FP restores on switches from idle to the fio worker from about 782 to
1 per 1,000 completed reads.

On an RV64 system, the five optimization patches reduced fio task
CPU time per read by 1.21%. A futex ping-pong test where both tasks
modify FP state before each handoff took 2.02% less time. Both metrics
improved in all six pairs, and the percentages are paired medians.
Elapsed time in perf bench sched pipe was essentially unchanged.

Deferred restore
----------------

Deferral can skip a restore if the task switches out again before
reaching userspace. In a separate perf bench sched pipe comparison
(300,000 loops), deferral performed about as many restores per switch
and cut runqueue lock hold time by about 26 ns per switch. Elapsed time
rose by a paired median of 1.11%. The extra amoor.d and amoand.d used to
set and clear the pending bit may account for part of the increase.
The series therefore keeps the remaining restores in the switch path.

Yunhui Cui (5):
  riscv: fpu: Split FP state save and restore into macros
  riscv: fpu: Avoid extra FS writes in kernel_fpu_begin/end()
  riscv: fpu: Avoid extra FS writes in __switch_to_fpu()
  riscv: fpu: Record and invalidate the FP register owner
  riscv: fpu: Skip FP restore when the task still owns the registers

 9 files changed, 188 insertions(+), 22 deletions(-)


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
