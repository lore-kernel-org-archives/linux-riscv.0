Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DECCC606A31F
	for <linux-riscv@archiver.kernel.org>; Sun,  6 Dec 2026 05:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iFyvCa/t;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i2EbZh27;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dnR1PHBm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Subject:Cc:To:From:Message-ID:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5YGP6zU4zPgUtgcs6GychxtC1DZqBHQgXyTqnLF/tyo=; b=iFyvCa/tRw32ka2vrR1PyayXBx
	J1ZY0j07OGqYACi3CoKjW8CzlqTfM2fZnlCexUUv3MFti4MPOm73Ob6WzDoFF6p8YH/bp2ZLBEIz/
	E7+Pf4Oavuj1LpQLUxL0LtYHlIDHBrYrf8eZDUHHjVxLjSA/BS5zRR78wjYJXZRdg6VberQpk1nG9
	CRvVur6Kjd8+C+QLqWK9fVEFfmNZC4Tjc+fvS4/2Ss05KB0J2bBhHlnVSC6B5IB1UZuT+ePMqwoLc
	dyjiZkg5wtUeQwKb1+s2V3bH/H7lXGdZo32asO7gsnLC0Pifdt4M/0mdyKr7yBGXUQ8/kgOw8YhxV
	fAX36Z+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa56K-00000003GT2-3rIq;
	Sun, 06 Dec 2026 05:47:56 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa56I-00000003GSc-0lc1
	for linux-riscv@lists.infradead.org;
	Sun, 06 Dec 2026 05:47:55 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B63Q5BH2683983
	for <linux-riscv@lists.infradead.org>; Sun, 6 Dec 2026 05:47:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kZv05sdfVeVHzEA80k28eMLFEdYnY+RsolBXwzfwcrA=; b=i2EbZh27eR/yqgif
	2h5aBTflVMFiwUmXh6HPuWxWan1SX3UktvhaVom7Quga2VqgwDFzse+iCbh4TLXl
	Sx55HVT7m6v0EGYoyJJ3ZyD/Hk3iu+n5I4LdUPrCGA4lg/vjsuey3sKHyWwsWWp1
	S58oxm31Js34I1Mbia1PNdYBb8dabFTdKA3CB/myuT4pE9Uv0D2FfLvohnsEgv8Z
	29iBhLwl/4cSa8ECwzXkPlYnjmiaeZuRoMMLTowoMKV6F6lOksjgccr2et0c800L
	JdB1ByC1EyS+ntniAgqLwWr80L3qbUOa7/u2rPQqzmR5I1zIejZfrgiJ1B5yd6Im
	f3MkCg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbw8awut-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 05:47:53 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd65070d3feso1236549a12.0
        for <linux-riscv@lists.infradead.org>; Sat, 05 Dec 2026 21:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796536073; x=1797140873; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kZv05sdfVeVHzEA80k28eMLFEdYnY+RsolBXwzfwcrA=;
        b=dnR1PHBmal+1IJIntlIw+kG95UrwyR8yMJohXFdo5vJA23DgOiI5gp5aln1avBIfCz
         5fEJoHUijuEyMmGfHwKbdoDNI5zRSFkMBD3lFfI/mVKNN6NurZvHf1W1q5EqoUF1QGH9
         2tYf7Q224JW4gVlfkGmAKj3rlfOgmjXy0JT2OofmaJ9oUDT2OF67QfGrwDPI7kW4ATyj
         w4/mjvzHT4nOmlgXQAIInTtHx70T8BT4D5UoUBXisWe78PjYQSlSemVT10qyUaWN92iE
         qJ+E1KwqqPuFnrDDBexbsvxfJ73Q0hFgK6vAWT7i/O6TuStGRgoNMZx8dY1XoUkicAhG
         uiNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796536073; x=1797140873;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kZv05sdfVeVHzEA80k28eMLFEdYnY+RsolBXwzfwcrA=;
        b=s38Vg4yUXIOYiDkdUhLzKmaqZD8y6XFIeQw3lQ/ViU+tGq7fjPdd09WV8p4fDY7K4W
         mq+oXW2Brn5HJlmeUOgzpnrb5CitnpqPD5xLS+ic4i3bcVOV5kPPohdy6QBwJpW39WJK
         ET455amFPOf8sXiHVlbeeqE28jNlIFgBeUUsDTfQ4AZShV2FzqwPRocFC8YT5V9YE4xM
         1qneiHgJWVu2YUWwd3hUDXvHatheOxSfWQ9LIysYasP+6YRpD8gS0bT8ohnqxTWUg1eQ
         Q0TDde5Yzy3MMwqJuTLxZ5k64ziwuOovKFOgcEfWPe0DXvVyZ9nfh4xjSzThzIg0QGU8
         VpGw==
X-Forwarded-Encrypted: i=1; AL+hErGpr1aAQn1wE1l4cr1X+524a9n7gCOGSBo8zIwaSMztP6G0Fn6gGxN0EPnFa6OwuMO3KA3bpgUS8uatVw==@lists.infradead.org
X-Gm-Message-State: APuU4Z9cpbj9g1I3Peerq4MNcp6GHL/kED9yfEm80DyjB2W2LqfUBNLU
	jzmBgaXaEV+NsIQ8M3iv5d0iEzNJSO2PGsf0ElhNl3u2cFKTZjXEj359zU6Z21vmQCLSFXnobbz
	FI5xkVia7j8Dvi5xOPdoeS2+sBZZKKTRQY1shS+bn9AsfE6q5mdIPFSVtxDGlVy/J4qlLeGI=
X-Gm-Gg: AZFdTZf9eqIEJZGZGmTD8UPqulAxm1h90Mexur1cqmt4UkZPKv1atSBH/oAPUitGI2n
	AlKl4Mql/pPZGXSis/fKDpc/Z0R+rmKA2qbXBgjWFlBC+YK0v/gVfm62H8IH6R2dyqlfaJPB6cK
	fkBd2+SQp/AtqxzDw0Y0WgFs0jJP/kE0QDGCPV92uIS+RYSxWxF9oL0/CXex52+UGT3Z43u7Dno
	Ckn2k8VrIQvf/OhayGoBJNhVa6Bz2olQ6b6YGIFT0BfurwxEMkOZg/B2OwE4orb7eRw8ofiX8GE
	FOY6qoy+/nKHyoWJcAeZjlmmq/YAVGrT7NqN3EZFxYcyQyuPK6aln0XIVP/ts86Qhqe3jmn3Z4U
	aOVT4vOqxu6d4bnCJsjWrTB3VPyKoPyj0hOWGIWNF5bkykgCBCTvb2E7YRUXVIpGWFk8AKQXHWu
	ckrsasGbcqAA==
X-Received: by 2002:a05:6a20:a10e:b0:3e0:df21:9df2 with SMTP id adf61e73a8af0-41561339c8amr5508390637.10.1796536072665;
        Sat, 05 Dec 2026 21:47:52 -0800 (PST)
X-Received: by 2002:a05:6a20:a10e:b0:3e0:df21:9df2 with SMTP id adf61e73a8af0-41561339c8amr5508376637.10.1796536071977;
        Sat, 05 Dec 2026 21:47:51 -0800 (PST)
Received: from localhost ([120.244.9.50])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce123564738sm3360578a12.6.2026.12.05.21.47.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:47:51 -0800 (PST)
Date: Sun, 06 Dec 2026 00:47:44 -0500
Message-ID: <dae3d6cf369264b2aff9defe3089cb0b.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Junhui Liu <junhui.liu@pigmoral.tech>, Yixun Lan <dlan@kernel.org>,
        Anup Patel <anup@brainfault.org>
Cc: Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>, devicetree@vger.kernel.org,
        linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC] riscv: dts: spacemit: k3: Disable the ACLINT SSWI node
In-Reply-To: <DNCX31CXPHLC.37WA7PGMYW1Q4@pigmoral.tech>
References: <20261204-k3-dts-sswi-disable-v1-1-a852d915128f@oss.qualcomm.com>
 <DNCX31CXPHLC.37WA7PGMYW1Q4@pigmoral.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAxOSBTYWx0ZWRfX1swEQiRB2dF/
 6cwPT0fD2fm9IZNofT1Stz1qoPNikNSW5Q3QYGJurWGj9nzs9tk+hAdTDxaa8cEAMTXQRU4dHUo
 0PH0yNH2cNHUdPg4JW2asGxrOlQ5Sco=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAxOSBTYWx0ZWRfX4MrdV/WP+TQd
 8twFkd+/3g2CcMR6Fh0LlJCdPwTsODtLBgkJK8aa9tjELvDol8ECG2QbprULFxnS58jyAcqTNGI
 /RMUdaBYmXbTewCbiKAp1VcmkJOnYP067XxPS/jtKwo7CkJEKDRI61vkZAjzViHCe3rJNfMsW8u
 +lGibbcloAechUYkEFpBIE/cwq+l52ednQjralS8CJ3iu8mDJnXQMSZUm8u/RROsxE6RiYC+XyT
 Nj54KRt7xukJB0DBZrh1EYivR7Mw/TjvyTtHJ/j+OdDSJ2adW3KvYDWTTwPEjGs7JSo4uJ42Mzj
 YAfLHzB1xQ09Eh4++K5M+DjRnX2ALb8Z7mqE7/0bnbn2diLV1KJMgtZnMl2NC6Lmj3B3hCO2nzF
 t3SCroD5+EgauDaNlIGWO7TZZighXeXpOwFylbWDX53OEuoDIWT9x4fdmY+CiF/ZSktzg0eL1Rv
 LaXKIh8vOBjDLSOpe5A==
X-Proofpoint-GUID: oHUQMUKkoC-hBIMzwmkil56gPABeI3jl
X-Authority-Analysis: v=2.4 cv=b7cncdGx c=1 sm=1 tr=0 ts=6b14f709 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=38Z97H8LnFdPCfNg/9Oelg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=WQPD-fmGAaO2CvKkoM0A:9 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: oHUQMUKkoC-hBIMzwmkil56gPABeI3jl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 malwarescore=0 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060019
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_214754_255546_8DC31E96 
X-CRM114-Status: GOOD (  26.66  )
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Junhui,

On Sat, 05 Dec 2026 23:50:48 +0800, Junhui Liu wrote:
> On Fri Dec 4, 2026 at 5:26 PM CST, Guodong Xu wrote:
>> The K3 has two devices that can deliver IPIs for an S-mode kernel, the
>> IMSIC and the ACLINT SSWI [1], and the kernel uses one of them. The
>> IMSIC node comes first in the device tree, so the IMSIC registers first
>> and provides the IPIs.
>>
>> With the SSWI driver built in (CONFIG_ACLINT_SSWI=y), the SSWI probe
>> then fails on each boot. On a K3 Pico-ITX board:
>>
>> [    0.000000] riscv-imsic: interrupt-controller@e0400000: providing IPIs using interrupt 1
>> [    0.000000] irq_aclint_sswi: interrupt-controller@f181c000: register 8 CPUs
>> [    0.000000] irq_aclint_sswi: unable to create muxed IPIs
>> [    0.000000] OF: of_irq_init: Failed to init /soc/interrupt-controller@f181c000 ((____ptrval____)), parent (____ptrval____)
>
> The initialization failure above seems to be due to both drivers trying to
> register as the IPI provider. I don't think this justifies disabling SSWI.
> If the error messages need addressing, that should be handled on the
> driver side.

Thanks for the review, and for finding the firmware cause.

The error lines are only the symptom. The question is which device
Linux should use for IPIs on K3.

The IMSIC wins only because its node comes first in k3.dtsi: both
nodes have cpu0_intc as their first parent, and of_irq_init() then
takes them in tree order. With the two nodes swapped (same properties,
only the order changed), the SSWI registers first, the IMSIC fails to
initialize, and GPIO, I2C and the UART get no interrupt on my CoM260.

ACLINT SSWI was never ratified, and the IMSIC is the IPI device that
AIA defines, with IPI virtualization. On a SoC that has an IMSIC, I
think Linux should use it, and the DT should say so rather than leave
it to node order.

> [ ... ]
>
> I reproduced your issue with vendor firmware v4.0.6 (built on 2026-08-19).
>
> Looking at the vendor code, the ACLINT was also incorrectly described as a
> CLINT in the firmware's device tree. This caused OpenSBI to mark the SSWI
> register range as M-mode-only, preventing S-mode from accessing it.
>
> The vendor code removed this incorrect CLINT node on 2026-08-28. I tested
> vendor firmware v4.0.7 (built on 2026-09-07), and SSWI worked correctly.
>
> Could you please retest with vendor firmware v4.0.7 or later?

With v4.0.8 and irqchip.riscv_imsic_noipi the SSWI provides the IPIs
on my CoM260 and all 8 CPUs come up:

  irq_aclint_sswi: providing IPIs using ACLINT SSWI
  smp: Brought up 1 node, 8 CPUs

> [ ... ]
>
>> @@ -1495,6 +1495,7 @@ aclint_sswi: interrupt-controller@f181c000 {
>>  					      <&cpu2_intc 1>, <&cpu3_intc 1>,
>>  					      <&cpu4_intc 1>, <&cpu5_intc 1>,
>>  					      <&cpu6_intc 1>, <&cpu7_intc 1>;
>> +			status = "disabled";
>>  		};
>>  	};
>>  };
>
> So, it seems this patch is not needed.

I still think it is needed, for the reason above. Relying on the order
in which the nodes appear in the DT is not a good design.

Anup, Yixun: what do you think?

Guodong

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
