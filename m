Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 899EA606A327
	for <linux-riscv@archiver.kernel.org>; Sat, 12 Dec 2026 13:22:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UE6J4+9f;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZxzQr7X3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Subject:Cc:To:
	From:Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RJB8NUXlovpdmJF2ZzzLsYgWx+67HEkCrWcdl3RKCA8=; b=UE6J4+9fW/DoL7YvVXDPqzRI/a
	yFItorAXmML1cJaESYKbQH120NBkB5cT3NHppQLU5AqPPrCBfDvfeLAqEy/qdX4tppqaPbr5eF6JW
	IuoxG3Wa8uILAanq/RvT7RCXluo6+LpmvqK3VKuIA6YndSSARuGEgtVc/rJyHT5aknEcqeXRWAFF4
	5ru0GWC7xM/hA/3g9U/EMozrIQ86WIht1ZkkUuX31I6Tk6LvVzDHJ0fBm5QHSIiXcUsBbIMcCVNRA
	hrgAJy/rV5s94KOLWjj7V+KRmOCm0KkSovOt1YXBqfZpE5/tpuQwUeL3SksEcGkveSdfk7zifJkKW
	hrBAJs3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcN3I-0000000367H-3m6o;
	Sat, 12 Dec 2026 13:22:17 +0000
Received: from out-190.mta0.migadu.com ([2001:41d0:1004:224b::be] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcN3E-0000000366p-2pWn
	for linux-riscv@lists.infradead.org;
	Sat, 12 Dec 2026 13:22:15 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=rfUi8PHl4WXwX9xh87gIYiGwTt5EQ4f89DObLa3Z04s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797081729; v=1; x=1797686529;
 b=ZxzQr7X3+qf0heMA9M04bPvAeR34JzZNIW4RpuM85SIrPINgvAUN0EhnGaQbkyENUTH81MDl
 yZpGEw8zZ1Ajuu7M4v3Ta1pD8oYoW8MLKRmwKgUZfD89U8PlTCf7G/xGxjrIHQocMpA9sS4DSYZ
 Ae+NvRAVLMq6T73uPb4DFLO8=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id dc3501a5c57c8756;
	Sat, 12 Dec 2026 13:22:09 +0000
X-Mizu-Trace-ID: dc3501a5c57c8756
X-Migadu-Flow: FLOW_OUT
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Sat, 12 Dec 2026 21:21:41 +0800
Message-Id: <DNISAOOAWIPL.3OGKB7XMHB0LD@linux.dev>
From: "Ze Huang" <huang.ze@linux.dev>
To: "Conor Dooley" <conor.dooley@microchip.com>, "Ze Huang"
 <huang.ze@linux.dev>
Cc: "Linus Walleij" <linusw@kernel.org>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley"
 <conor+dt@kernel.org>, "Ze Huang" <18771902331@163.com>, "Conor Dooley"
 <conor@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt"
 <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre
 Ghiti" <alex@ghiti.fr>, <linux-gpio@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-riscv@lists.infradead.org>
Subject: Re: [PATCH 1/4] dt-bindings: pinctrl: canaan,k230: Describe the APB
 clock
X-Mailer: aerc 0.22.1.r2.gd81c772c
References: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-0-1412e6c93649@linux.dev> <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-1-1412e6c93649@linux.dev> <20261211-party-puma-0287e137b79d@wendy>
In-Reply-To: <20261211-party-puma-0287e137b79d@wendy>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_052212_944901_1D371802 
X-CRM114-Status: GOOD (  11.70  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 11, 2026 at 10:07 PM CST, Conor Dooley wrote:
> On Wed, Dec 09, 2026 at 03:05:35AM +0800, Ze Huang wrote:
>> Describe the clock used to access the IOMUX registers. Leave it
>> optional to allow existing DTBs without a clock specifier.
>
> Sounds required to me, without this the hardware won't work properly?
>

Yes, if we turn off APB clock, pin controller cannot mux pin funtions.

> Can be optional in the driver of course, but here I think it should be
> made required and have a fixes tag.

Will make the clock required in dt-bindings

>
> Cheers,
> Conor.

Thanks,
Ze

>
>> 
>> Signed-off-by: Ze Huang <huang.ze@linux.dev>
>> ---
>>  Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml | 7 +++++++
>>  1 file changed, 7 insertions(+)
>> 
>> diff --git a/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml
>> index 0b462eb6dfe1..e7b7cdd3d872 100644
>> --- a/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml
>> +++ b/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml
>> @@ -21,6 +21,10 @@ properties:
>>    reg:
>>      maxItems: 1
>>  
>> +  clocks:
>> +    description: APB clock for the IOMUX registers.
>> +    maxItems: 1
>> +
>>  patternProperties:
>>    '-pins$':
>>      type: object
>> @@ -108,9 +112,12 @@ additionalProperties: false
>>  
>>  examples:
>>    - |
>> +    #include <dt-bindings/clock/canaan,k230-clk.h>
>> +
>>      pinctrl@91105000 {
>>          compatible = "canaan,k230-pinctrl";
>>          reg = <0x91105000 0x100>;
>> +        clocks = <&sysclk K230_SYSCTL_IOMUX_APB_GATE>;
>>  
>>          uart2-pins {
>>              uart2-pins-cfg {
>> 
>> -- 
>> 2.56.1
>> 



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
