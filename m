Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9CFD606A6A4
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 19:21:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZlQEyreL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=g4Gm1EBt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=jv/HYwNF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uOSHNfn+uyl6FWVurCeWlRJteEXrHMtmxk3ynbEI4mg=; b=ZlQEyreL8niVXVPAIJisAk8R0J
	mOByg0T6UKu37s3epSRn2LpI4KHSyzwlQeX6TdujOZv8j7TqwZS8yzhrJJONpkD417T+OCFg/kGXQ
	GSAtmzzr8YolM2yvKCwByk5QzEq4DBAumkC7FIt+o1k4pOmwohr6+hxFExMZrVkQ19PjrGX/JiSUx
	vP2/2STCGa7tHOyNNMizAQ0z3sOp7p0/acN3H4+8mZbSDmBdNaCrzr+eO5iL7KpwoAYdtuHRDwNGc
	XonHkwX0QbSe9uIhjrqsmjusOUIUBBXjvfxPW6uUDwHlkOMV3z5iWd+9KRo9D91Cdjm1XwWqqLC1Z
	ucAwiyjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCN3-0000000FlGO-1t2i;
	Thu, 03 Dec 2026 19:21:33 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCN1-0000000FlF8-0emP;
	Thu, 03 Dec 2026 19:21:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=KyfLNcBzjQXWBltiOCSaV4jaWvWtnUENkdJlFSM1kUI=; b=g4Gm1EBtZLIaXRHBqjFu12GUjh
	xk96c0LVUvyo6XX5seZQ2znI/FWEtDtpmUOYNCI4Pxzie3mjId3uDHlwdN9GZrDpwJ7B2yhbFdN4D
	tA6EtVGqU/AIxQc4ilv4cdGFjvPaHZTtOlYq2Jy1Ygt6KoONMWpUk3Hw0GMAmJh1WLzOaH1CYV311
	LrJiPetPlT0w5QKIZaU4NNdVhCI6natyBIGDq0vgXjM8Jb08p/mPklVmOqMXT/P4VNi59zB3XeMV2
	5N+WAlXNqp/JrmtDkN2qslcvc3BMtR9b71LFVUTgDwJCQ996tLnHFnAhfQFAaGWFUYfN0Zh5MKqcE
	fh/SN9wQ==;
Received: from outgoing2021.csail.mit.edu ([128.30.2.78])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCMx-0000000DbZt-2wGC;
	Thu, 03 Dec 2026 19:21:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=KyfLNcBzjQXWBltiOCSaV4jaWvWtnUENkdJlFSM1kUI=; t=1796325687; x=1797189687; 
	b=jv/HYwNFp9TKW88yZj4hPT37aMry9yF6cyJy2JjhharaGqq+aNfn1l5Jt4JxJWpfGSU966JiIFr
	+QS+gQGquMZd4BMXQVH1Z3QyiQVFKGtHS8Qg9Dllb4dRy+GLxX2lMEJI+CAqox6O7k+kuvJx7zl86
	cHbua/+BfYxmAUYwc+a/EkytShreajJXtnj8ltY+sc6eEI/jvioytUOoTNhn+ePev2N2KQXjbICoM
	CopD9zGL7zIJ0/Rb8/F3EiEYIWLQKoko2djfu1niODKf1nvPgHtmjbw/ld2kWXcfkEXZWGC0Cfxgo
	PpgeEMulXnn9xd83f/kEjQzjv/I/4P4fCAzA==;
Received: from [49.207.236.52] (helo=[127.0.1.1])
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xZCMl-0028Iw-SZ;
	Thu, 03 Dec 2026 14:21:16 -0500
From: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Date: Fri, 04 Dec 2026 00:46:46 +0530
Subject: [PATCH 14/14] cpuidle/s390, cpu/hotplug: Update teardown callback
 to match its hotplug state
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-fix-cpuhp-state-names-v1-14-32e62361ce1d@csail.mit.edu>
References: <20261204-fix-cpuhp-state-names-v1-0-32e62361ce1d@csail.mit.edu>
In-Reply-To: <20261204-fix-cpuhp-state-names-v1-0-32e62361ce1d@csail.mit.edu>
To: Jassi Brar <jassisinghbrar@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, 
 Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>, 
 Tejas Patel <tejas.patel@xilinx.com>, Rajan Vaja <rajan.vaja@xilinx.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Abhyuday Godhasara <abhyuday.godhasara@xilinx.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, 
 Anup Patel <apatel@ventanamicro.com>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Caleb James DeLisle <cjd@cjdns.fr>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Herve Codina <herve.codina@bootlin.com>, 
 Chris Packham <chris.packham@alliedtelesis.co.nz>, 
 Markus Stockhausen <markus.stockhausen@gmx.de>, 
 Sander Vanheule <sander@svanheule.net>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Sudeep Holla <sudeep.holla@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Christian Loehle <christian.loehle@arm.com>, 
 Anup Patel <anup@brainfault.org>, Atish Patra <atishp@rivosinc.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
 James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Yeoreum Yun <yeoreum.yun@arm.com>, Radu Rendec <radu@rendec.net>, 
 =?utf-8?q?Bj=C3=B6rn_T=C3=B6pel?= <bjorn@rivosinc.com>, 
 Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Jens Wiklander <jenswi@kernel.org>, 
 Sumit Garg <sumit.garg@kernel.org>, 
 Etienne Carriere <etienne.carriere@linaro.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Zqiang <qiang.zhang@windriver.com>, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, Guo Ren <guoren@kernel.org>, 
 Mao Han <han_mao@c-sky.com>, Mete Durlu <meted@linux.ibm.com>, 
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
 Alexander Gordeev <agordeev@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Sven Schnelle <svens@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, 
 linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, 
 coresight@lists.linaro.org, linux-leds@vger.kernel.org, 
 op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org, 
 linux-csky@vger.kernel.org, linux-s390@vger.kernel.org, 
 "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>, 
 Prasanna Kumar T S M <ptsm@linux.microsoft.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, 
 Thara Gopinath <tgopinath@linux.microsoft.com>
X-Mailer: b4 0.13.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_192127_908867_2B68FC9E 
X-CRM114-Status: GOOD (  14.22  )
X-Spam-Score: -0.0 (/)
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The s390 cpuidle teardown callback is registered at CPUHP_AP_ONLINE_DYN,
which belongs to the ONLINE section. However, its dead suffix suggests
that it runs in the PREPARE section on a control CPU, rather than in the
ONLINE section on the hotplugged CPU.

Rename s390_cpuidle_cpu_dead() to s390_cpuidle_cpu_offline() to match
the section where it runs.

No functional change intended.

Fixes: 01c162e27a05 ("s390/idle: Introduce cpuidle for s390")
Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
---
 drivers/cpuidle/cpuidle-s390.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/cpuidle/cpuidle-s390.c b/drivers/cpuidle/cpuidle-s390.c
index 1d02a77ebce0..c07a42a7362d 100644
--- a/drivers/cpuidle/cpuidle-s390.c
+++ b/drivers/cpuidle/cpuidle-s390.c
@@ -55,7 +55,7 @@ static int s390_cpuidle_cpu_online(unsigned int cpu)
 	return rc;
 }
 
-static int s390_cpuidle_cpu_dead(unsigned int cpu)
+static int s390_cpuidle_cpu_offline(unsigned int cpu)
 {
 	struct cpuidle_device *dev = &per_cpu(cpuidle_dev, cpu);
 
@@ -104,7 +104,7 @@ static int __init s390_cpuidle_init(void)
 	rc = cpuhp_setup_state_nocalls(CPUHP_AP_ONLINE_DYN,
 				       "cpuidle/s390:online",
 				       s390_cpuidle_cpu_online,
-				       s390_cpuidle_cpu_dead);
+				       s390_cpuidle_cpu_offline);
 	if (rc < 0) {
 		cpuidle_unregister(&s390_cpuidle_driver);
 		pr_err("Failed to allocate hotplug state: cpuidle/s390:online\n");

-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
