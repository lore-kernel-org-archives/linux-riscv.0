Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4FB0606A322
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 12:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xAWtwDna;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=feyIYD5L;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LyDVOu29
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:From:To:Cc:
	Subject:Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=d1C+0b2e0bMEOQliwiGCXSKet4fv74RsySBfrDq4TyY=; b=xAWtwDnal3qc2ibcx6MHoOHbEF
	g3O1RJLTTRPC80AzG7C6lIkxVj4n05OIoLk3Xw+tgaWIHGPUE2KJJDFMfQULxvf096KzqXskh4MnH
	EeZoRq/4lwX0mLbUkyaxPFSN7yZn5lPURwrbUKZtdfvckMSmmXlJ5QQ/Fk8z2lHkrn6D0SCZmBUk+
	AiTg5QdRPQ2Lz6ywVQsIMtfMxwu0RUE+k5EN4TDbWjEb25XFKN48leolOrzgby+d1fIL1go7pyQsH
	ms/xz0FhWFa9WoLuvi2aNEoTtV4dkfvjBsqKKBmS7Vs9u1GEpp5cuvh/XbCdDwcQIav9jj40fdsiz
	KC9l5aqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaY9c-00000005gId-275r;
	Mon, 07 Dec 2026 12:49:16 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaY9Y-00000005gFs-0aOB
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 12:49:14 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQBiv1408792
	for <linux-riscv@lists.infradead.org>; Mon, 7 Dec 2026 12:49:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0ILVCSKxUoSwnHB2PwSP4jFBF9NzVYU3behjOvi3Uh8=; b=feyIYD5LSgxjqPVJ
	Af645AUQ+ibrOkUPXwN3z9GPB4XsKfbD/G5mxgAq0CABhKOdFjAyUoO531auEOGf
	LVkazPkT0BVsV138ME7YTmqQUdHRM3XiCcD8oSiDn/Ta9Hu+kssbfuWoc4M8TYBd
	WhuVlJzMbOSkVAQVWNGz8G9qBVmXyWJDPaNtdV2HHnzI3fzM4aFzEtuFZA3WrU7O
	NOksBTrpSp1PMVcQT+NImJa0YDinDyX3Rap3fp9G5OSa+KOnKlsSiGhNwaslyutz
	B/99VWAuwbzq7gfuymv7k69blEr/mKLIEyGjaWpGMZC4/4CmB4IjtEMciIV6/wWA
	FZabvQ==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvyksv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 12:49:10 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99076c676cbso642830241.3
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 04:49:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796647750; x=1797252550; darn=lists.infradead.org;
        h=in-reply-to:references:from:to:cc:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0ILVCSKxUoSwnHB2PwSP4jFBF9NzVYU3behjOvi3Uh8=;
        b=LyDVOu299puOSU2YnngK6hMj2n6gt7r5KJ7bgj7gv9wHOH9R/qmjJzRtNQhJ8JkFvr
         4M01T7cAMLdOmuoahkJvJR5vcpYPs6FzLhPi01/a4Gn8a2lXvdhaYNfajpY1y+AyoMsW
         6RZwbpVzsRmbi1KhZ5kexOV4MLIDnan66LZLQXuRQmm53Ax9Q4hjdCjHPl7Lbabcvw8T
         UHPSQutBUIiXiGhptbjcp79hm4+6/dXdsB1hBYGgfZoX09YDdUA2pVO+Eh3qam9jim4P
         FA8SES097GMgYtJXRt2rQFwoLZ6n3g4Ai48pcLNZeKPfbnTxlFYZMf3lUFS6c5JKA6QY
         qXsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647750; x=1797252550;
        h=in-reply-to:references:from:to:cc:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0ILVCSKxUoSwnHB2PwSP4jFBF9NzVYU3behjOvi3Uh8=;
        b=VcgIPaXMUij0wMva66FY08kjyMdTIiBmw54dyJFoHfML9o8mQ49YaAQqAz8Cv67/K3
         71ObiMcTVa8yyYJFxwJwihj5KyrnlhiTN50RD1QBkuaC039iv8/89EYiAxjev1af4Wxn
         ePfjDLtmoq/mu8BCttddX3YNPqdQ3kBqGodOJL2AL1cGx8Uo72KD3LVkqp5XGARuvu63
         HhTciCNltqdzThAMfB16SiyYaw9Y7Oxb8BVDqSAQKwsskfCLQBQ1kpX64aNvvh5qVL5q
         28SoHu2/Mo66p2LvVRdET3hv42y3nEInd+IOU7qUD6EwRDQ3gIesPAkV3lPQ9Wr/Tsx3
         XcCg==
X-Forwarded-Encrypted: i=1; AL+hErEWh42pxWfYdPavHgSSYoAe+/ZNaQdoN42+3JuYVlInh4wzi/Vm8Tpb/w8tCpu0BrtqYtqxWR8AkfcKXQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGKnlAc/T5qVtqQkJ2bEh03dJGO+CdX6jof8evpVRuz5hCpFqZt
	mOGRNLwAucGtbOja1PUC8Y74Y1O37p7Ky7oypVSJCyszjpZiurkq2Ng1I5c7DJjhx4tHatd9INH
	8rITznKWOc19oq0Fv7GYB+YLyuacNcsfOJ0wFC5hrs94QyryKQV/Jcm6PYu7Qi1haBWa8RWg=
X-Gm-Gg: AZFdTZfGKrE6ztVpZw3Q5kwkoRCUJbqwDWPrAVZTQ2oladsS6zPNWXeclHNU3jbgCe+
	dVlLHvuqC6nRHySvf0uAUh6cDxdXiXi9/CEfJqwm6aBhTzOuL63nIk6ArRipH8dXZvpses6vvOS
	K1A5t1aPmlUMg50CP8V7qY+jioMaUrgHm/g7wf2uMCZNnAcQJI3Dh0apzAV8HXzKhccYxxmMVRh
	QEq2qkz/xdGqpeOI+8s5wo5fNJfhJr276V0E/1NGb2HbrN+nVUNgGl2WItm4Uplk8dHRPDcsNJO
	IFf9XC+5u+Zma2B+QOdgAYIPzdPvpDVgdgdMvW2zBMAVnQd19q5N6sYoYFX2pSMoABAjcxhIWQy
	eqBUJeChiAhiqfBJKxJ6NSLKpI2W73d9lKc4XG/NtZa+PjubkLlJzta7pRIxXT9xnmWQ1v2xFRr
	daJfGLMVGbCyI=
X-Received: by 2002:a05:6102:2c0b:b0:7c1:8aa5:36d6 with SMTP id ada2fe7eead31-7daec764953mr8310605137.11.1796647749940;
        Mon, 07 Dec 2026 04:49:09 -0800 (PST)
X-Received: by 2002:a05:6102:2c0b:b0:7c1:8aa5:36d6 with SMTP id ada2fe7eead31-7daec764953mr8310567137.11.1796647749202;
        Mon, 07 Dec 2026 04:49:09 -0800 (PST)
Received: from localhost (ip-86-49-245-11.bb.vodafone.cz. [86.49.245.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b54sm22006898f8f.17.2026.12.07.04.49.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:49:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Mon, 07 Dec 2026 13:49:07 +0100
Message-Id: <DNEIH0RMRI09.1YC69TENK29C4@oss.qualcomm.com>
Subject: Re: [PATCH] riscv: cfi: parse riscv_nousercfi before
 riscv_fill_hwcap()
Cc: "Jonathan Corbet" <corbet@lwn.net>,
        "Shuah Khan"
 <skhan@linuxfoundation.org>,
        "Randy Dunlap" <rdunlap@infradead.org>,
        "Palmer Dabbelt" <palmer@dabbelt.com>,
        "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>,
        <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <linux-riscv@lists.infradead.org>, "Conor
 Dooley" <conor@kernel.org>,
        "Charlie Jenkins"
 <thecharlesjenkins@gmail.com>,
        "Andy Chiu" <tchiu@tenstorrent.com>, <kvm-riscv@lists.infradead.org>,
        <kernel@oss.qualcomm.com>,
        "linux-riscv"
 <linux-riscv-bounces@lists.infradead.org>
To: "Guodong Xu" <guodong.xu@oss.qualcomm.com>,
        "Anup Patel"
 <anup@brainfault.org>, "Paul Walmsley" <pjw@kernel.org>,
        "Deepak Gupta"
 <debug@rivosinc.com>,
        "Heinrich Schuchardt"
 <heinrich.schuchardt@canonical.com>
From: =?utf-8?q?Radim_Kr=C4=8Dm=C3=A1=C5=99?=
 <radim.krcmar@oss.qualcomm.com>
References: <20261108-nousercfi-early-param-v1-1-ea22d3a60683@oss.qualcomm.com> <DMYLY5JOE18Z.2CQQGB4INJ4RH@oss.qualcomm.com> <b7d84209803965f9c300ac14f501da48.guodong.xu@oss.qualcomm.com>
In-Reply-To: <b7d84209803965f9c300ac14f501da48.guodong.xu@oss.qualcomm.com>
X-Proofpoint-GUID: ayoPWUu54nvYwiqKqlRyzOQSOcXpD2-n
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfXzbIMusFg5nwu
 2K4x96fHehRW81p4lqkzAc7GR5TOIDfiiW5/WrtyyzjhgixKlEqV8JgaZRP5EumN07Ut3pnIXWW
 DqaU4kUA/xnQHwh+hD5PEsC1R8Z7aB35+Efod3zYPEiFgoxe3DCpuYBYUfrAWcYa6Tz0Z9LYhy/
 48bRdruSHpBEhIDv13AzYJn5LblbQ2teVrxqH/0cTJOAOn9+ieKQe180fkCcNm4uZWFmdg0l2Y8
 2TVBdYIhvYY9ffogFGPI7qCCOMGNSdS6+xEp9efU1aYC4FL5y0xu77bX1OvdIghpSuJxmPZtuN7
 EZPw9CaMB6PRDXyaNTyufjIy/yEopWyCFDWjnMQG/d/a96JYyyBIxAjGtZGFvGYN/taq2iZC5Fq
 gEOM+Qz7Os5YCNWhIDA/LaMYk3G7xYzPU4j1/VdBlk4R50qO77A6pgF39QUxKNgaG0T8R49o6dR
 bffd+tezVfzJutzlJew==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b16ab46 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=4CXLxsOAgPM/krjtHEZQyA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=NT-gCQsORwejCQQjPxMA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-ORIG-GUID: ayoPWUu54nvYwiqKqlRyzOQSOcXpD2-n
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX+7EL5ApcOMvc
 cA9frqb1Qsry06NGfBzAsLzudW/4nudXGosOlB9VxVlqgi4uJuzZr56B1JADcWykhNj89LKECo9
 mWkP1+ct28jz+asCBq6+A6/CZToyrrY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_044912_299355_04909771 
X-CRM114-Status: GOOD (  38.49  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

2026-12-05T07:07:24-05:00, Guodong Xu <guodong.xu@oss.qualcomm.com>:
> On Wed, 18 Nov 2026 21:09:53 +0100, Radim Krcmar wrote:
>> 2026-11-08T04:42:01-05:00, Guodong Xu <guodong.xu@oss.qualcomm.com>:
>> > ISA bitmaps don't honour riscv_nousercfi because the ISA bitmaps are
>> > composed during setup_arch(), while riscv_nousercfi is a __setup()
>> > parameter, and those are parsed from start_kernel() after setup_arch()
>> > has returned.
>> >
>> > As a consequence, the riscv_nousercfi test in riscv_cfilp_validate() and
>> > riscv_cfiss_validate() always sees zero, and Zicfilp and Zicfiss stay in
>> > the ISA bitmaps even when user CFI is disabled on the kernel command
>> > line.
>>
>> (I thought that was the intention.)
>>
>> riscv_nousercfi definintely should disable the hwprobe reporting of
>> those features (my series did that), and prevent their enablement in
>> user-mode.
>
> Thanks for the review, Radim. Yes, that's what I expect too. And it
> is also what kernel-parameters.txt says the option does ("Disable
> user CFI ABI to userspace even if cpu extension are available"), I
> mean the user-mode part.
>
>> Why disable Zicfilp and Zicfiss in the ISA bitmaps by setting nousercfi,
>> though?  Aren't the validate functions just misusing riscv_nousercfi
>> instead of defining a clear detection mechanism?
>
> Then the kernel part, as you pointed out, the real issue seems to be the
> misuse of a user-mode facing variable in the kernel facing ISA bitmaps.
> So my next question is whether a new variable is needed (I tend to say
> yes) to record what hardware and SBI firmware support.
>
> In the current code riscv_nousercfi has "firmware refused shadow stack"
> (in head.S) merged with "kernel cmdline asked for user CFI off". I think
> this is a confusing design.
>
> It also leads to a bug actually. When the FWFT SHADOW_STACK call fails on
> a secondary hart, head.S stores the bcfi value to riscv_nousercfi (by
> then, the kernel cmdline parsing is already finished) and overwrites
> whatever the command line had set:
>
> 	beqz a0, 1f
> 	la a1, riscv_nousercfi
> 	li a0, CMDLINE_DISABLE_RISCV_USERCFI_BCFI
> 	REG_S a0, (a1)		/* a plain store, not an OR */
>
> With riscv_nousercfi=all or riscv_nousercfi=fcfi the fcfi bit is
> lost, so landing pads stay available to user space although the
> user asked to disable them. I see this under QEMU with 4 harts and
> an OpenSBI that refuses FWFT SHADOW_STACK: the boot log says
> "landing pad status : disabled", but prctl(PR_GET_CFI) and
> prctl(PR_SET_CFI) with PR_CFI_ENABLE both succeed.
>
> Two more things about the current code.
>
> 1) head.S, on the boot hart and on secondary harts, only asks for and
> checks bcfi (SBI_FWFT_SHADOW_STACK). It does not do the same for
> fcfi (SBI_FWFT_LANDING_PAD). I can't tell if that is by design or an
> omission, so I only point it out and would like to hear opinions.

Landing pads in U can be used independently of their state in S.

(Shadow stack in U requires shadow stack in S, which is why we bothered
 to turn it on without making further use of it in S.)

> 2) The riscv_nousercfi test in riscv_cfilp_validate():
>
> 	if (!IS_ENABLED(CONFIG_RISCV_USER_CFI) ||
> 	    (riscv_nousercfi & CMDLINE_DISABLE_RISCV_USERCFI_FCFI))
> 		return -EINVAL;
>
> is dead code, based on the reason I mentioned in my v1 commit
> message: the command line is parsed after the validation has run,
> and nothing else sets the fcfi bit.

Yes.  This one was confusing me too.

It will be a fun ISA bitmap design once we fail FWFT for kernel, but
still want to keep landing pads for userspace.

>> I think the ISA bitmaps should consider whether Linux has the
>> extensions, which with standard SBI means a successfuly executed FWFT
>> set/get.
>>
>> Linux can then use the ISA bitmap to decide whether to use CFI for
>> kernel code, allow it in KVM guests, report it as available hardware
>> feature, or allow it in user mode.
>>
>> nousercfi seems like it should only restrict use of CFI in user mode.
>>
>> Thanks.
>
> In v2 I plan to add a separate flag for the result of the FWFT call in
> head.S (such as 'riscv_fwft_shstk_failed', the name is open), checked in
> riscv_cfiss_validate(), and to keep riscv_nousercfi for user mode
> only. It also fixes the secondary hart overwrite bug above.
>
> With that, the ISA bitmap validation does not read riscv_nousercfi
> any more, so KVM does not depend on riscv_nousercfi in any way.
>
> Radim, Anup, Paul, Deepak, what do you think?

Sounds good to me.

Thanks.

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
