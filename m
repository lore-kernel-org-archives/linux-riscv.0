Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31996606A31A
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 12:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BUiA/rsx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P3IN+Xqs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G7NwEfxT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date
	:From:In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mPJKhL0jGMhvFsQisjZDV4/aGzgNvScs38EK97Gmo+k=; b=BUiA/rsxGxH0QFPAhS8cEjC5X8
	ytOTuwPDfxx3ThtUNUatt0K8ZSg0PW7faQRl2Q5VmScCIyRjf6UMWV8NmBDLIsMs1dfnNES8hKse/
	/0l3R6jFenC61kVPLDdbHPhdhfLoip9lhqPE9ULvqumqOJwMiNgvuFIE/pJjkrAfqX3VlFjAFlhP0
	B5ZIMWNY7pumNl5tIhyKj3eR49OOTGxra/NYKr3tvtgzokbUJ5TGEdYINTzkWv30LZMnxWt/+7fxK
	9C+7bc7bfTIvFeclzr65oqbWGhvRdiVhwJuRSo7R8afxdx39XXSTl8t0Shu91r3Z8P26PtMmihwmi
	qVDubgUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLSl-0000000DGFb-1cP9;
	Wed, 23 Dec 2026 12:28:59 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLSS-0000000DG4w-2MXk
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 12:28:58 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNC2xKn1586572
	for <linux-riscv@lists.infradead.org>; Wed, 23 Dec 2026 12:28:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=eB3M6CC4HdDJWIWiVF4gV+ShUBWIHcbV8c4c7yPhYv4=; b=P3
	IN+XqsYWs65gnfhdgZFZhbbzfLUMf2F1AR4+RnlyiCtMiBzUsZzwijkbf+Mqrfw4
	TBP9R8DTd39OfOjQxjBC700d2Q62FSRpG8oDTs82yKVztpAgkcqr31a3LlaDmeRV
	yLIbci6NSOsbKQD8M43NXB/ullsHXM4iPfWdfNnMwKqfkzxYmEkncKh5mwo6OLXH
	xYlwnei49vPN4TnvgILXeqlDu6jKZTYrm7kMcdtsgixDT69azS3zveLhdG1/AcLX
	lGl4hRM3e9xtnJ9I4M1JhYomqbRWORKIjO1XoGfpNgxLd4iNDzhlUO03M3H9weiB
	d1nVlpZdclaWXqwZeayQ==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr8q1s97g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Wed, 23 Dec 2026 12:28:39 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b91aeede32so16141977b3.3
        for <linux-riscv@lists.infradead.org>; Wed, 23 Dec 2026 04:28:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798028919; cv=none;
        d=google.com; s=arc-20260327;
        b=mSB6cb9OrumyaG21dOmMkvCf8vPGedDyOtwGqmSZpWWKiW4w1kxUl1XSSisoSVWH3k
         b/NvCZI3hHnb/KDnXBMoBEmfD+5d3JM0AuK/7uMzDETNPPdMNuNJP/SZYdPqsU77aBoT
         +66VHceB/gXBxMc4DQ0Da7LTbuSJEyjWlbAyRi/ihNDAWvbKhArjYNvZTqi1R1fc3bhF
         NzvMekJcsPeLvR6e5DRbNraFCBbYZwzNWh/lSNtW+9SaJ4m5+ncvoc4Iy0ajF4ECfpku
         rBTskfl/JxOTP7ugksPbBGtvLyxCNqH74OOtDQ92GQr61mGfb6lm+jEgdoZ4tLipc78D
         3FfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=eB3M6CC4HdDJWIWiVF4gV+ShUBWIHcbV8c4c7yPhYv4=;
        fh=h+TSN9UX7WCMF7uidXvFthizU6YSD+yP03FnWaD0foA=;
        b=Nht3EDgR+bvyAVE3jb1dh62OT0nRY14smeMY2Gjr8Xr8vI/j1nEqz+JhGdApZdBdex
         Mg23zGKEM4elSp4LfW857HuockRkqj2nWxkaqddjcWj6HE61RicS2OPsd+nM+mP/iLiS
         AEuN4mVWh2btBKgq/3VFICfLpbRYKkpUPxcxvkGAqnPVmtBNchp29KaQTv4z6sdI56t4
         w3Y+Pa/g0wRXNehS5Q3LoByIzPxVIwTg8pSlqVFZnw1l6Y2B7WxIAS3AniSAT0z/fLZw
         jqB96rghqzJbF6wVH311g6Ip9PMFm+ZyGKgkivJEL3LUiEIuzUtmbzgKHkBprAVBbvY+
         Amrg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798028919; x=1798633719; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eB3M6CC4HdDJWIWiVF4gV+ShUBWIHcbV8c4c7yPhYv4=;
        b=G7NwEfxTfRZQ/leZGdja6KmSs5br+1vuZLvgySH/Yc43BN7Uxk8mcuOdhh8Ghj/K/P
         7j3ycVqDNDRKBw64s6ZSBbVTQoSMxjO9wsRFHfgExW4nrl1MoJxGE1T8rFn1w4Kz1/uE
         r+EdbHgq3aDKRvSfGjpEiNNc8dZKcBZeT+IbC9kkg/mtEQswJEhS6IOOVyn+D+2g3YVd
         R/I2IrznJzbPjYKVi0c1MNrzFksfbyWATLhX2SgGD1j6mLIH9J5UKaUOZzk8rAW0RN/U
         sZBWOXHPHyI/FrHyjrTuFnWV2ae8ta4sNyatL0b231EKkg5dSjigxDvbbcU8Al6J7Sg0
         RADw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028919; x=1798633719;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eB3M6CC4HdDJWIWiVF4gV+ShUBWIHcbV8c4c7yPhYv4=;
        b=Ag9+U4luycK6dXfJCRNyAfVDzxZdhJsd7CIv0vRy05q7BW+rJW2tbEQ7781dzs6VH2
         oiisQnDcrn6/mvhsCeExwTqmWvA0/9xZzDZgPsaSJQsjZ6GhaEmibUj5cu0RIzsOG1ZO
         DJwa9W3XRRYnjy74nLWTySP1g+wH2LF6nyh/v2LKxK629XbrWyDTdQEWtYsvIehP/KqV
         QBHOlrWReX2AHSj6Q0BFY8/uxr59lPM0AlMN/bxZmvD0zihLbfWpV2VaBzxr0rgygie4
         22B42Z5UZ4lPTcH1nEFxzc/d2PYjLqaUaa5r6l+iLpksktOvH7XCimoXdb8kxsusedC5
         vc1Q==
X-Forwarded-Encrypted: i=1; AL+hErFmBGjkMiltS+KOqIAagOCS0PpSydNPIyd++zZ1Fz2DjQ+xHjExMxHSP9feTGYv8+GnhD5Ptt2FaldDmg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHWrzjCYyYBZ8B6oZoXe63qvrs++ZQ9OXM1MgwOHnrh2xSGj9wd
	Mb6Je3Re3LXW/5DuYn+kHuB5EPNyS7OnuXrACpJzaVpyDGTDQT5vj+Jh6Fd9niyv4mfNRutnQhB
	T+eJ6cRJ5/PQpggIqa+znrNIPkaugJtFdaPaUhpqfnx8ERvn6W2vxCxSO7jn5koLOY8E8n8aHdj
	KJK4MkE7JBiRjMVecSZ4OSWLA/p8CMecbcAAMyrZgIJuIG1lEkNqLv0rir
X-Gm-Gg: AZFdTZe2vXDxbpzntjnHmhexuDLKxt0rsGRBGDWRRWqI+ZzFIkAq6kdwOU4OMv/NaNI
	IInh7ob6UvrHiJ5gpyKVNwmlZTbeAQna1PTFz/lxYjgSE12QB9Ea3yJPkrLI5DunYQIodRaP52A
	/yhf+JpqVMnzhJmo1EWczr7x+Zau9qZNfVOurHsUU6M02ZggA/srGrVgV7/8jG7eV9iLiHTQ==
X-Received: by 2002:a05:690e:13c6:b0:680:bde5:cf7f with SMTP id 956f58d0204a3-6820eb887c4mr2200978d50.78.1798028918676;
        Wed, 23 Dec 2026 04:28:38 -0800 (PST)
X-Received: by 2002:a05:690e:13c6:b0:680:bde5:cf7f with SMTP id
 956f58d0204a3-6820eb887c4mr2200963d50.78.1798028918233; Wed, 23 Dec 2026
 04:28:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202015303.5695-1-jianjun.wang@linux.alibaba.com>
In-Reply-To: <20261202015303.5695-1-jianjun.wang@linux.alibaba.com>
From: Sunil V L <sunilvl@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 17:58:26 +0530
X-Gm-Features: Aa3M54p45EBv7JSAH3Cg0K0rLPmmgDSSOFSm3KkQIsWnC3Lb_AUSQvVbE-AiAtY
Message-ID: <CAB19ukF42FOo1kPQFKb+cSqnxvs-rejGBhx0foWrHW-nVnKHPw@mail.gmail.com>
Subject: Re: [PATCH] ACPI: RISC-V: Set up DMA ranges from _DMA
To: Jianjun Wang <jianjun.wang@linux.alibaba.com>
Cc: Sunil V L <sunilvl@ventanamicro.com>,
        "Rafael J . Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
        Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
        linux-acpi@vger.kernel.org, linux-riscv@lists.infradead.org,
        linux-kernel@vger.kernel.org, yanhui.wjj@alibaba-inc.com
X-Proofpoint-ORIG-GUID: mEIrJkL0qfVZOiKyYTuPAO0FIgz85Q6U
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0NyBTYWx0ZWRfXwue+s4lSn7t7
 BAB/GRv20j90G14VuRY0AoeKRawdW1e0WrVv/mmnFa2MgQfK3nweJZv0x0dbLaLt/C4/zXjT115
 RMEIiQMc5O+F7UyPrXIuhQo6hi1J4Ow=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0NyBTYWx0ZWRfX3+PsP7m08DeT
 FFLjWKtdcuqn8upAGNCVwLHu0c9ST8Y7+usQ2lb/xh89vyPJTnxG8QIIVTzzfmE3b/YtKhaY0Lo
 8kULQXYHOh6wHMDL5B7YqM32jtSa4XHMeTWvzAn8mbBcNKx39UABTU4dob5kEeOkRBEhz+jV4nk
 RJv8Q/EFY6mDHUKhY45+VUJhb9QU/ETtdf6D0NKDzSh3d/axpu6DDsyi+icsks4ywvyU6tqng0r
 BmZzlYUIDONQ/3hxxLb6i5X1gGT7xcSLrLQLvKssYgaiJFKH3g1iLd3omy2sTHxgkj/ialI0b4a
 HLPuC4npOArOqg1PDUIyv0vbMSVB+reBpFaC2aH+yYkKUQYg5Q2ZnXlL8QECltx120jgmp4Axsm
 F7Sj7rFvKR74pQ2ggA2OJL3Djgowx81lfgPsPHpRQs03+GDlUep4gmjHXmj0SLRCKAfeV13wF88
 xti9Z1/OWSshMjBHFKw==
X-Authority-Analysis: v=2.4 cv=eZ6o7LEH c=1 sm=1 tr=0 ts=6b2bbe77 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=SRrdq9N9AAAA:8 a=EUspDBNiAAAA:8
 a=OBHa_zr32svia9q3AhcA:9 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-GUID: mEIrJkL0qfVZOiKyYTuPAO0FIgz85Q6U
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230047
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042840_832862_1C0F6F05 
X-CRM114-Status: GOOD (  21.02  )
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
Reply-To: sunilvl@oss.qualcomm.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMiwgMjAyNiBhdCA3OjIz4oCvQU0gSmlhbmp1biBXYW5nCjxqaWFuanVuLndh
bmdAbGludXguYWxpYmFiYS5jb20+IHdyb3RlOgo+Cj4gUklTQy1WIHVzZXMgdGhlIGVtcHR5IGFj
cGlfYXJjaF9kbWFfc2V0dXAoKSBzdHViIGFuZCBkb2VzIG5vdCBpbnN0YWxsCj4gRE1BIHJhbmdl
IG1hcHMgZnJvbSBfRE1BLiBPbiBzeXN0ZW1zIHdoZXJlIGEgaG9zdCBicmlkZ2UgdHJhbnNsYXRl
cwo+IERNQSBhZGRyZXNzZXMsIGRtYS1kaXJlY3QgdGhlcmVmb3JlIGxhY2tzIHRoZSB0cmFuc2xh
dGlvbiBiZXR3ZWVuCj4gQ1BVIHBoeXNpY2FsIGFkZHJlc3NlcyBhbmQgZGV2aWNlLXZpc2libGUg
RE1BIGFkZHJlc3Nlcy4KPgo+IEltcGxlbWVudCB0aGUgUklTQy1WIGhvb2sgdXNpbmcgYWNwaV9k
bWFfZ2V0X3JhbmdlKCkuIEluc3RhbGwgdGhlCj4gcmV0dXJuZWQgbWFwLCBzZXQgYnVzX2RtYV9s
aW1pdCB0byB0aGUgaGlnaGVzdCBETUEgYWRkcmVzcyBjb3ZlcmVkCj4gYnkgdGhlIHdpbmRvd3Ms
IGFuZCBjb25zdHJhaW4gdGhlIGV4aXN0aW5nIHN0cmVhbWluZyBhbmQgY29oZXJlbnQKPiBETUEg
bWFza3Mgd2l0aG91dCB3aWRlbmluZyB0aGVtLgo+Cj4gUHJlc2VydmUgYW4gZXhpc3RpbmcgbWFw
IGFjcm9zcyByZXBlYXRlZCBETUEgY29uZmlndXJhdGlvbiBjYWxscy4KPiBMZWF2ZSB0aGUgYWRk
cmVzc2luZyBjb25maWd1cmF0aW9uIHVuY2hhbmdlZCB3aGVuIG5vIG1hcCBpcyByZXR1cm5lZC4K
Pgo+IFNpZ25lZC1vZmYtYnk6IEppYW5qdW4gV2FuZyA8amlhbmp1bi53YW5nQGxpbnV4LmFsaWJh
YmEuY29tPgo+IC0tLQo+ICBkcml2ZXJzL2FjcGkvcmlzY3YvTWFrZWZpbGUgfCAgMiArLQo+ICBk
cml2ZXJzL2FjcGkvcmlzY3YvZG1hLmMgICAgfCAzMiArKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKwo+ICBpbmNsdWRlL2xpbnV4L2FjcGkuaCAgICAgICAgfCAgMiArLQo+ICAzIGZpbGVz
IGNoYW5nZWQsIDM0IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCj4gIGNyZWF0ZSBtb2Rl
IDEwMDY0NCBkcml2ZXJzL2FjcGkvcmlzY3YvZG1hLmMKPgo+IGRpZmYgLS1naXQgYS9kcml2ZXJz
L2FjcGkvcmlzY3YvTWFrZWZpbGUgYi9kcml2ZXJzL2FjcGkvcmlzY3YvTWFrZWZpbGUKPiBpbmRl
eCAxMjg0YTA3NmZhODguLjc3OWQ2NTRiYjBlZSAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL2FjcGkv
cmlzY3YvTWFrZWZpbGUKPiArKysgYi9kcml2ZXJzL2FjcGkvcmlzY3YvTWFrZWZpbGUKPiBAQCAt
MSw1ICsxLDUgQEAKPiAgIyBTUERYLUxpY2Vuc2UtSWRlbnRpZmllcjogR1BMLTIuMC1vbmx5Cj4g
LW9iai15ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICs9IHJoY3QubyBpbml0Lm8g
aXJxLm8KPiArb2JqLXkgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgKz0gcmhjdC5v
IGluaXQubyBpcnEubyBkbWEubwo+ICBvYmotJChDT05GSUdfQUNQSV9QUk9DRVNTT1JfSURMRSkg
ICAgICArPSBjcHVpZGxlLm8KPiAgb2JqLSQoQ09ORklHX0FDUElfQ1BQQ19MSUIpICAgICAgICAg
ICAgKz0gY3BwYy5vCj4gIG9iai0kKENPTkZJR19BQ1BJX1JJTVQpICAgICAgICAgICAgICAgICAg
ICAgICAgKz0gcmltdC5vCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvYWNwaS9yaXNjdi9kbWEuYyBi
L2RyaXZlcnMvYWNwaS9yaXNjdi9kbWEuYwo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0Cj4gaW5kZXgg
MDAwMDAwMDAwMDAwLi43Y2FhYzZmNTZmZTQKPiAtLS0gL2Rldi9udWxsCj4gKysrIGIvZHJpdmVy
cy9hY3BpL3Jpc2N2L2RtYS5jCj4gQEAgLTAsMCArMSwzMiBAQAo+ICsvLyBTUERYLUxpY2Vuc2Ut
SWRlbnRpZmllcjogR1BMLTIuMC1vbmx5Cj4gKyNpbmNsdWRlIDxsaW51eC9hY3BpLmg+Cj4gKyNp
bmNsdWRlIDxsaW51eC9kZXZpY2UuaD4KPiArI2luY2x1ZGUgPGxpbnV4L2RtYS1kaXJlY3QuaD4K
PiArCj4gK3ZvaWQgYWNwaV9hcmNoX2RtYV9zZXR1cChzdHJ1Y3QgZGV2aWNlICpkZXYpCj4gK3sK
PiArICAgICAgIGNvbnN0IHN0cnVjdCBidXNfZG1hX3JlZ2lvbiAqbWFwID0gTlVMTDsKPiArICAg
ICAgIHU2NCBlbmQsIG1hc2s7Cj4gKyAgICAgICBpbnQgcmV0Owo+ICsKPiArICAgICAgIGlmIChk
ZXYtPmRtYV9yYW5nZV9tYXApIHsKPiArICAgICAgICAgICAgICAgZGV2X2RiZyhkZXYsICJkbWFf
cmFuZ2VfbWFwIGFscmVhZHkgc2V0XG4iKTsKPiArICAgICAgICAgICAgICAgcmV0dXJuOwo+ICsg
ICAgICAgfQo+ICsKPiArICAgICAgIHJldCA9IGFjcGlfZG1hX2dldF9yYW5nZShkZXYsICZtYXAp
Owo+ICsgICAgICAgaWYgKHJldCB8fCAhbWFwKQo+ICsgICAgICAgICAgICAgICByZXR1cm47Cj4g
Kwo+ICsgICAgICAgaWYgKCFkZXYtPmRtYV9tYXNrKSB7Cj4gKyAgICAgICAgICAgICAgIGRldl93
YXJuKGRldiwgIkRNQSBtYXNrIG5vdCBzZXRcbiIpOwo+ICsgICAgICAgICAgICAgICBkZXYtPmRt
YV9tYXNrID0gJmRldi0+Y29oZXJlbnRfZG1hX21hc2s7Cj4gKyAgICAgICB9Cj4gKwo+ICsgICAg
ICAgZW5kID0gZG1hX3JhbmdlX21hcF9tYXgobWFwKTsKPiArICAgICAgIG1hc2sgPSBETUFfQklU
X01BU0soaWxvZzIoZW5kKSArIDEpOwo+ICsgICAgICAgZGV2LT5idXNfZG1hX2xpbWl0ID0gZW5k
Owo+ICsgICAgICAgZGV2LT5kbWFfcmFuZ2VfbWFwID0gbWFwOwo+ICsgICAgICAgZGV2LT5jb2hl
cmVudF9kbWFfbWFzayA9IG1pbihkZXYtPmNvaGVyZW50X2RtYV9tYXNrLCBtYXNrKTsKPiArICAg
ICAgICpkZXYtPmRtYV9tYXNrID0gbWluKCpkZXYtPmRtYV9tYXNrLCBtYXNrKTsKPiArfQo+IGRp
ZmYgLS1naXQgYS9pbmNsdWRlL2xpbnV4L2FjcGkuaCBiL2luY2x1ZGUvbGludXgvYWNwaS5oCj4g
aW5kZXggOWQzZjAzOWViZDk0Li5lY2NhNjRmMmNkZDQgMTAwNjQ0Cj4gLS0tIGEvaW5jbHVkZS9s
aW51eC9hY3BpLmgKPiArKysgYi9pbmNsdWRlL2xpbnV4L2FjcGkuaAo+IEBAIC0yNjYsNyArMjY2
LDcgQEAgYWNwaV9udW1hX3Byb2Nlc3Nvcl9hZmZpbml0eV9pbml0KHN0cnVjdCBhY3BpX3NyYXRf
Y3B1X2FmZmluaXR5ICpwYSkgeyB9Cj4KPiAgdm9pZCBhY3BpX251bWFfeDJhcGljX2FmZmluaXR5
X2luaXQoc3RydWN0IGFjcGlfc3JhdF94MmFwaWNfY3B1X2FmZmluaXR5ICpwYSk7Cj4KPiAtI2lm
IGRlZmluZWQoQ09ORklHX0FSTTY0KSB8fCBkZWZpbmVkKENPTkZJR19MT09OR0FSQ0gpCj4gKyNp
ZiBkZWZpbmVkKENPTkZJR19BUk02NCkgfHwgZGVmaW5lZChDT05GSUdfTE9PTkdBUkNIKSB8fCBk
ZWZpbmVkKENPTkZJR19SSVNDVikKPiAgdm9pZCBhY3BpX2FyY2hfZG1hX3NldHVwKHN0cnVjdCBk
ZXZpY2UgKmRldik7Cj4gICNlbHNlCj4gIHN0YXRpYyBpbmxpbmUgdm9pZCBhY3BpX2FyY2hfZG1h
X3NldHVwKHN0cnVjdCBkZXZpY2UgKmRldikgeyB9Cj4KTEdUTS4gVGhhbmtzIQoKUmV2aWV3ZWQt
Ynk6IFN1bmlsIFYgTCA8c3VuaWx2bEBvc3MucXVhbGNvbW0uY29tPgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0
CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5v
cmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
