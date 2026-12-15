Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC9C606A32C
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 11:21:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rzCEAl4C;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IZw8b1Y6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3AT9MbYFneCr18gnb2DnxGj+dEKKDEviuUE5VLDXB4k=; b=rzCEAl4CQqT9McqmPRXtk10uYw
	441TxC9AyKQTtwXIhJmS2fK3VWD2I9tskuet8GWPx3izJjV0qD8oEE9QH7Y2zDB/BrCIojBG/5CBv
	V16K1gxSlL7+oMk0GG1Fom0MW20RdTv5/Ck89a2PIuryhIMF6x/FTL5R55J1pZy2ag1A2t24TpGdO
	YjLMp4hgvV+h/7noR9PmEjbaR9W+pCdcrHeBgNr4Ka5Zio1MK/14iQ+Nri/hxI222DKSRnRFuSJ3C
	Y3qSSi127jxtZ6pNkLngy4RcNHrUqbp2VNt6WZGBKdiskYk83n0rOSB2bCZZqWvfsfs9wgDUbWJar
	qSUCZ8Mw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQaV-0000000AJTW-0z8p;
	Tue, 15 Dec 2026 11:20:55 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQaT-0000000AJSY-36Ws;
	Tue, 15 Dec 2026 11:20:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F2947437B2;
	Tue, 15 Dec 2026 11:20:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE2D71F00936;
	Tue, 15 Dec 2026 11:20:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797333652;
	bh=4+RGVEGYwSZXQMEJr5gdorN86uX5mSPK9VzQeP0Gf4c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IZw8b1Y6ZpXnQHog1FhxqBGGbjpDWT/iNyjqJLvry1cLIuz5IuJeCwoABad1LeMd1
	 XskC2SJVPS8rWmddfa7ufJZevtFk9/pLQXDu0wqlNnG/oMhvfbw5OjgHaujcsHeaBd
	 +ruIm1vr9VCiNSIkL83BTt6+R6CVkgkIM+KpjFAqLxL3OFwqBtIdWZu+JW9UCl2Pf+
	 9rYcu6hfhmA7CVWeb05gV7RnbaRUrZGYPP4MsTrJLOsoel0mZpnrSvEyq7oiXigqVC
	 n3Sqy7jC2nI41YiDHPIJa2i9HW9aun5xasBC7y/zzyNLAXL9Xu9Agkk06so5R3AhoV
	 yj0yZTwQIECFg==
Date: Tue, 15 Dec 2026 11:20:37 +0000
From: Lee Jones <lee@kernel.org>
To: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
Cc: Jassi Brar <jassisinghbrar@gmail.com>,
	Michal Simek <michal.simek@amd.com>,
	Saeed Nowshadi <saeed.nowshadi@amd.com>,
	Tanmay Shah <tanmay.shah@amd.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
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
	Sudeep Holla <sudeep.holla@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Christian Loehle <christian.loehle@arm.com>,
	Anup Patel <anup@brainfault.org>, Atish Patra <atishp@rivosinc.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Mike Leach <mike.leach@arm.com>,
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Yeoreum Yun <yeoreum.yun@arm.com>, Radu Rendec <radu@rendec.net>,
	=?iso-8859-1?Q?Bj=F6rn_T=F6pel?= <bjorn@rivosinc.com>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Zqiang <qiang.zhang@windriver.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Guo Ren <guoren@kernel.org>, Mao Han <han_mao@c-sky.com>,
	Mete Durlu <meted@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Palmer Dabbelt <palmer@rivosinc.com>,
	linux-riscv@lists.infradead.org, linux-mips@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org,
	coresight@lists.linaro.org, linux-leds@vger.kernel.org,
	op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org,
	linux-csky@vger.kernel.org, linux-s390@vger.kernel.org,
	Prasanna Kumar T S M <ptsm@linux.microsoft.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>,
	Thara Gopinath <tgopinath@linux.microsoft.com>
Subject: Re: [PATCH v2 10/15] leds/trigger/cpu, hotplug: Update name &
 callbacks to match their hotplug states
Message-ID: <20261215112037.GX4353@kernel.org>
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu>
 <20261208-fix-cpuhp-state-names-v2-10-c358f263e6de@csail.mit.edu>
 <20261208100152.GS12361@kernel.org>
 <ayEcw7JiXovulerM@csail.mit.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ayEcw7JiXovulerM@csail.mit.edu>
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
X-Spam-Status: No, score=-5.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026, Srivatsa S. Bhat wrote:

> Hi Lee,
> 
> On Tue, Dec 08, 2026 at 10:01:52AM +0000, Lee Jones wrote:
> > I'm not against the patch necessarily, but all of your subject lines are
> > whack!  Please use Git and align with the subsystems that you're
> > submitting to:
> > 
> > `git log --oneline -- <subsystem>`
> > 
> 
> Thank you for the review! Even Sashiko suggested using a subject prefix like
> this for this particular patch: "leds: trigger: ledtrig-cpu:". I'll make that
> change in the next version.
> 
> (However, git log for this particular file does show at least 3 other upstream
> commits which used the same prefix that I used originally (leds/trigger/cpu),
> but I guess they were probably the odd ones out rather than representations of
> the accepted convention for this subsystem).

Those are probably old.

Use <subsystem> instead of <file>.

-- 
Lee Jones

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
