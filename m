Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACCDC606A31D
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 10:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iLm4flnq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=UTzXN5Pw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XJaHcFr+qeXagm49LnY6lM1r++8AshOCXC8lthDVr1o=; b=iLm4flnqhfpvQRTVpxZGW8SmNv
	qpxx6Yl/k2/37Jbu3XjYtpjNgGxERD3Uiq5svPehkWzfJq7G5h6VD4R6aYWGIuefmBj4NThii2uNX
	GfZ75T7Zk1gX07KEg1aPa/h/ZxOXg1mFEWK7hmER6YDoYctR4YohHDpPNkPAuL/tPDZR4p5nxR3rQ
	uecpc3T9zlV5yRaWyy8Ay4lBTZTFBkLGGl6n/Jf3poMSMBAlRNrCjNStqSysvc4C42oi/Mtjr4ce2
	47shPV+fo166ansbFPD/cPNrgk12Cgh/PF6BpmioHFmRp+8tipp05HvtnQdqvoqi/CMG1+Yxvt9aO
	wJV53UCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQDT-0000000AGWO-2TBP;
	Tue, 15 Dec 2026 10:57:07 +0000
Received: from outgoing2021.csail.mit.edu ([128.30.2.78])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQDQ-0000000AGVl-0siE;
	Tue, 15 Dec 2026 10:57:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=pI2yx7B7RgdoduBDR2VG+OLJAmeKMvyPMdtidILJHSs=; t=1797332224; x=1798196224; 
	b=UTzXN5PwJgTwSn4EIMaWXi+NWZWNkhf64eMJqp7YP1dRDGMRm1/MhZIzFwy6nTJ3Dc/fRmOPQPB
	bIdVSvGq58rBQQsjKkr92eqSWed6RBUhxcVhP7qSFuJq2296tHtHngaa811ITYxdfmQnGCRRJ2EI0
	JOSMC4oQoRVBcKoG7DnsXBFCb8vktx0UtlSmzLfQYDfF2G5o8dQniny3EuvkuM8LZ+OGjB2jqLFxb
	wkzBKoMpyFr5gwnRXpd6UTddrVE3/qThkzSKNvTICXiSQ/GwBFjwIgNYHtBNvsoI9f0lf1cKaZN4P
	VHXgmaVarv8Xn1KlqinbetawajlRnBbzBHMQ==;
Received: from [167.220.238.95] (helo=csail.mit.edu)
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xdQCr-009DgX-1E;
	Tue, 15 Dec 2026 05:56:29 -0500
Date: Tue, 15 Dec 2026 16:26:03 +0530
From: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
To: Lee Jones <lee@kernel.org>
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
	=?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@rivosinc.com>,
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
Message-ID: <ayEcw7JiXovulerM@csail.mit.edu>
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu>
 <20261208-fix-cpuhp-state-names-v2-10-c358f263e6de@csail.mit.edu>
 <20261208100152.GS12361@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261208100152.GS12361@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_025704_549532_3AC1C5A1 
X-CRM114-Status: GOOD (  27.50  )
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lee,

On Tue, Dec 08, 2026 at 10:01:52AM +0000, Lee Jones wrote:
> I'm not against the patch necessarily, but all of your subject lines are
> whack!  Please use Git and align with the subsystems that you're
> submitting to:
> 
> `git log --oneline -- <subsystem>`
> 

Thank you for the review! Even Sashiko suggested using a subject prefix like
this for this particular patch: "leds: trigger: ledtrig-cpu:". I'll make that
change in the next version.

(However, git log for this particular file does show at least 3 other upstream
commits which used the same prefix that I used originally (leds/trigger/cpu),
but I guess they were probably the odd ones out rather than representations of
the accepted convention for this subsystem).

Thank you!

Regards,
Srivatsa

> On Tue, 08 Dec 2026, Srivatsa S. Bhat (Microsoft) wrote:
> 
> > The CPU LED trigger registers its CPU hotplug callbacks at
> > CPUHP_AP_ONLINE_DYN, but names the state "leds/trigger:starting".
> > This is misleading because the 'starting' suffix denotes the earlier,
> > interrupts-disabled STARTING section, and not the ONLINE section.
> > 
> > Rename it to "leds/trigger:online", following the naming convention
> > documented in Documentation/core-api/cpu_hotplug.rst.
> > 
> > Also, rename the registered CPU hotplug startup and teardown callbacks
> > to match the states that they are associated with.
> > 
> > No functional change intended, except for the update to the name string,
> > which gets reflected in sysfs output and instrumentation.
> > 
> > Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
> > Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
> > ---
> >  drivers/leds/trigger/ledtrig-cpu.c | 8 ++++----
> >  1 file changed, 4 insertions(+), 4 deletions(-)
> > 
> > diff --git a/drivers/leds/trigger/ledtrig-cpu.c b/drivers/leds/trigger/ledtrig-cpu.c
> > index 679323c2ccda..5e3cb6c98843 100644
> > --- a/drivers/leds/trigger/ledtrig-cpu.c
> > +++ b/drivers/leds/trigger/ledtrig-cpu.c
> > @@ -120,13 +120,13 @@ static struct syscore ledtrig_cpu_syscore = {
> >  	.ops = &ledtrig_cpu_syscore_ops,
> >  };
> >  
> > -static int ledtrig_online_cpu(unsigned int cpu)
> > +static int ledtrig_cpu_online(unsigned int cpu)
> >  {
> >  	ledtrig_cpu(CPU_LED_START);
> >  	return 0;
> >  }
> >  
> > -static int ledtrig_prepare_down_cpu(unsigned int cpu)
> > +static int ledtrig_cpu_offline(unsigned int cpu)
> >  {
> >  	ledtrig_cpu(CPU_LED_STOP);
> >  	return 0;
> > @@ -163,8 +163,8 @@ static int __init ledtrig_cpu_init(void)
> >  
> >  	register_syscore(&ledtrig_cpu_syscore);
> >  
> > -	ret = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "leds/trigger:starting",
> > -				ledtrig_online_cpu, ledtrig_prepare_down_cpu);
> > +	ret = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "leds/trigger:online",
> > +				ledtrig_cpu_online, ledtrig_cpu_offline);
> >  	if (ret < 0)
> >  		pr_err("CPU hotplug notifier for ledtrig-cpu could not be registered: %d\n",
> >  		       ret);
> > 
> > -- 
> > 2.43.0
> > 
> 

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
