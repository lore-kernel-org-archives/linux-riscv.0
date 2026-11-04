Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33451606A334
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 20:46:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hy62Ook2;
	dkim=permerror header.d=gmail.com header.i=@gmail.com header.a=rsa-sha1 header.s=20260707 header.b=M9t6+xop
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Zm3ySKqxvlAHUl5zgWVJqwsoP+k46KxuFokfb9Yww7E=; b=hy62Ook2nQdEw7DLe5J+OcdWRQ
	vUp7E9+knk+EKbgBWHY5tqnXuYFJEZNU3AbnqU+zWqtvjL23qPzksx4XAJc7QZZksh8GdhH1c7Ze8
	fOrhoFPgv3N9LoU9tkrRvD2jvqo1BNbNPv9oqYPfA8uoqaftljcAbDifZ7TGu+S4wsVR//tnOVY3u
	HGd8FSCVw34HOLKbHqq9lccn9LmB+9Bww3bRG2P+KEHY7QTd28M0bbe+rP2AAwRwjeUcigGuVbJBY
	BV4TvTc6hbUOP0RWhpvsmqlmd8pgxPVlBTcH363eNM7a+BqSqrCK1VFtyYhVrR6RkzeBhQxSKkknt
	v8YmLo0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUjn-00000009OhP-0LmH;
	Tue, 01 Dec 2026 20:46:07 +0000
Received: from mail-yw1-x1134.google.com ([2607:f8b0:4864:20::1134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xOS0A-00000004HEe-3nTK
	for linux-riscv@lists.infradead.org;
	Wed, 04 Nov 2026 03:49:32 +0000
Received: by mail-yw1-x1134.google.com with SMTP id 00721157ae682-8ab43af5e97so1972317b3.1
        for <linux-riscv@lists.infradead.org>; Tue, 03 Nov 2026 19:49:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1793764169; cv=none;
        d=google.com; s=arc-20260327;
        b=kmJtg47x1tnoW+ivttLVX9Q3QKp+W7L6wSpm8kGXv6Zy7iNmhcUJ1BfIRvhoNP8t8V
         YwDdZSI6tg0gIWkU5ICYyAgyulz6+YGyXO6AnMakjh6qMFCafnH2VPg5TXluNWe6GF1l
         AqYAIM47Al5fEv9Tu83/cPNbhYcZdlM0H3e2RtHTWCjoedrfHGJ51O9dhXHRIG+m0c9n
         t5iuhlGC+TmquFZpdErg69Ernv/tLnTqrIsckv9DSKqStJ5zOuc4zczHwXPmCKFJLwbj
         Kj8LqIqIKjUW5axH6lU7weY81eLzMQhYVNAjBK/Wm219iB7stbz9W8SvZ/h7q0ytZhJo
         MHAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=9kk3sRi1aculBZU66F60BKhOUZviUp1oqsdUxzqAQDU=;
        fh=Dn7n9FjLgoe18Qvr38318Xam4m+auzcRiX8HUGxpofg=;
        b=Qr1h2J6qQdpze9H9wFJazeBu32+O3pi5NnERG0Ra0RhM1Pgjh2XhQkvyW3Jp9nkDR+
         3ibCJRQFljPwOTfjgwEpBEVaqWw3UQhQeS6xyZ+tr6sn69TaOm0FIb0I7QLa2R3cIa92
         Zy5J6WIKeQlGMYnspf8EoP+pLgZs4aVWz1lvlsx0OFoq2RnjeIkzsnThgPBvILTJ0AUv
         sVr98xpL2zdYgGKbhs6N+NQf1yPFtE+CmRkXHRMfCYtZUi/vBfOdP1s65LB5TgdkmX3P
         mxYsSjaBqAx2MxUgw1bl6FcTHj1cMFfjraD6jF+u9+O5I0ES4YbDSV1sFqlGb+Zooq0c
         c4Og==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1793764169; x=1794368969; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9kk3sRi1aculBZU66F60BKhOUZviUp1oqsdUxzqAQDU=;
        b=M9t6+xopCziLuohbY6mlB084TdpAPHRIM33UXXnXhDV3db+f4Yfz0hInNlFG0OKhqx
         cScr11nferL/8gRMyqGsbMjVjmR7UTjw9ZCTSk6w+LfNCVcD6oCuMeKNaJTrbLGD1rVi
         cKtlLSusCv0kVthXae7rOLjY+U2ICn0hSCuQWBy7n3iF9B7FI5/9ONcICUby/QdeYJuv
         7EWNTTRn0L3bFtbd8ZbyMJSF8T6oQNCtUeBU4YBt1Xt2EYa/upgw+Qor7p73Eq7tEGLa
         wCtInZwRkvuRpvOCoc/l1JfhYhvhIKcxrYZX57HiwJDkzPdbCVtJi21MSMG4GywsSzp2
         Msww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1793764169; x=1794368969;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9kk3sRi1aculBZU66F60BKhOUZviUp1oqsdUxzqAQDU=;
        b=Qaxu3GlMukDPUkvth1ztvsGKu/dBtvLn09nAPzVtjB6V50aP0a/PaSP4fhPpvTQLra
         e65UyAE9w5MEO3DCpgwV2UcmFuDyXRX2qthbWiv6AvA9BPiX3J9cw7fnbNBxbjAf/Oer
         njH7MXwQHb9PbzeUrWhQBTCabXgnMGwuWMVGXcb/HAIrpN29gwXgqjhkL71rBwQ/WmtA
         qMvuTgq7VdtmuP9pytBbzOP2PwasuqQLUiuauo5zcdMeANScAQfvOO4BGrlqh4BvMrp2
         9taCHLKB5aR5NkW0VjQuXxhfjOAfVFu2+Klj1rZpTC5srpE57VTOeFupMjVdbanEWfFp
         uneg==
X-Forwarded-Encrypted: i=1; AKwUvBwGHI4nO23dUADKCQmin7AuU7mO33GjHRkkBn3DZ1H57mBcrqIPZLhQEayowHqvM+0EZk9VrnpjO5CS3A==@lists.infradead.org
X-Gm-Message-State: APuU4Z+cEl4p5NkpkH7KNnC6FlSbjQGE9B1kdu295BQAfMZQhkKiUoV2
	Zkj/NQyvx61dz7Qc2p3YnJtY/5d3c/jjUcW0tHf1ozXbuHNJjP6OxHxvndFbjhBkxcrS8PRRkmp
	GG0Ijh6uj2QkSNr5xcD66xA8/9gHgV20=
X-Gm-Gg: AYBFou3sjRsdBdV/UY8WOWjxhcjtZmhp38ZAK9h8Q91jX8Z425fcoZclxW3nVHPrqEn
	JY9LYOhm4IhN5Phx6dvofbf1rO5QE0m98dBFQgbQ/CKSsYtb3Fq+Gx/P6cWypWKBQc92nYC/1kG
	c0J4o5CjWNTumweL3tz4UBn5EeD4JdrF7sPZbviCJMc5q0h89ieIH8H62MJnEzmXHYy5JYDKM9+
	A3Hlvtn/66msfzqUm+167TlT24KhhNHHGQqiC5LOyBTno1Nkub8fWXLdz24vp5llx/q0rwy9kFU
	E6fw93URL/IOVoAwE55WfYic1p/HsTCLFwTLWPZjXCKyuuBGip6XJ6UFyRpUCjdbbLtcAJpLEfH
	iciF+XIKQDJCzKw/gOJKcJaUuwQr4A+ijOoXDAg==
X-Received: by 2002:a05:690c:f90:b0:8ab:3b98:5a30 with SMTP id
 00721157ae682-8b1c68babdfmr128642167b3.33.1793764168725; Tue, 03 Nov 2026
 19:49:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Marc Taylor <marctaylor700@gmail.com>
Date: Tue, 3 Nov 2026 20:48:52 -0700
X-Gm-Features: AclHuK_kx1iiAU8XRRGnC7TaKzisocPDFXhmTTmqtetI1Obl0uzsvk2UQA3gpMg
Message-ID: <CAKNLDZPXzah6h_rj3YmZtf+WvAbFRNVxr2XGnRnuUpfMH-PB0A@mail.gmail.com>
Subject: Re: [RFC PATCH 1/1] reset: add support the GPIO provider with #gpio-cells=3
To: bigunclemax@gmail.com
Cc: p.zabel@pengutronix.de, brgl@kernel.org, krzk@kernel.org, 
	linusw@kernel.org, andre.przywara@arm.com, martin.botka@somainline.org, 
	dlan@kernel.org, linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev
Content-Type: multipart/mixed; boundary="00000000000016b0ca065f6b4451"
X-Bad-Reply: 'Re:' in Subject but no References or In-Reply-To headers
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261103_194930_975347_93F9AD5F 
X-CRM114-Status: GOOD (  22.55  )
X-Spam-Score: -1.9 (-)
X-Mailman-Approved-At: Tue, 01 Dec 2026 12:45:58 -0800
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000016b0ca065f6b4451
Content-Type: text/plain; charset="UTF-8"

Hi Maksim,

(Re: <20260423230338.442497-2-bigunclemax@gmail.com>. I'm not
subscribed, so this may not thread; sorry. Adding linux-sunxi.)

I hit the same bug on an Allwinner H700 board (Anbernic RG35XX Plus,
sun50i-h700-anbernic-rg35xx-plus.dts: RTL8821CS SDIO Wi-Fi behind
mmc-pwrseq-simple with reset-gpios = <&pio 6 18 GPIO_ACTIVE_LOW>) on
v7.2.15, and the code is unchanged in v7.4-rc1. With CONFIG_RESET_GPIO
enabled (arm64 defconfig has it =m):

pwrseq_simple pwrseq: error -ENOENT: reset control not ready
pwrseq_simple pwrseq: probe with driver pwrseq_simple failed with error -2

mmc@4021000 never probes, so there is no wlan0. With RESET_GPIO
disabled, pwrseq_simple falls back to plain GPIOs and Wi-Fi works.

Two notes on the RFC:

1. It no longer applies after the reset-gpio rework that landed in
v7.1/v7.2 (fwnode_reference_args, __reset_add_reset_gpio_device()
taking a fwnode, fwnode_reset_n_cells).

2. I think the 3-cell software node reference resolves to the wrong
line. gpiolib-swnode reads the reference with nargs = 2 and uses
args[0] as the chip offset and args[1] as the flags. With
<bank pin flags> stored in the swnode, PG18 would come out as
offset 6 (PA6) with flags 18. If the CB1 works with it, I suspect
the real reset line is simply left deasserted. (Code reading only;
I didn't run the RFC itself, since it doesn't apply here.)

Attached (and below) is a port to v7.2.15 that asks the provider's
of_xlate() for the chip offset, so the swnode stays <offset flags>, and
skips the reset-cells check for the GPIO fallback (reset-gpio says its
cell count "is not really used"). On the RG35XX Plus with
CONFIG_RESET_GPIO=y:

sunxi-mmc 4021000.mmc: allocated mmc-pwrseq
mmc2: new high speed SDIO card at address 0001
rtw88_8821cs mmc2:0001:1: Firmware version 24.11.0, H2C version 12

/sys/bus/auxiliary/devices/reset.gpio.0 exists, debugfs shows gpio-210
(PG18 = 6 * 32 + 18) requested as "reset", out hi ACTIVE LOW, and Wi-Fi
associates and gets a DHCP lease.

This isn't a formal submission. I'm happy to test a v2 of yours, or to
turn this into a proper patch if that's preferred. Philipp's earlier
suggestion (pwrseq_simple falling back to devm_gpiod_get_array() on
-ENOENT) would also fix this board.

For the approach below, on Anbernic RG35XX Plus (H700):
Tested-by: Marc Taylor <marctaylor700@gmail.com>

--- a/drivers/reset/core.c
+++ b/drivers/reset/core.c
@@ -1019,12 +1019,13 @@
int ret, prop = 0;

/*
- * Currently only #gpio-cells=2 is supported with the meaning of:
- * args[0]: GPIO number
- * args[1]: GPIO flags
- * TODO: Handle other cases.
+ * Supported specifiers:
+ * #gpio-cells = 2: <offset flags>
+ * #gpio-cells = 3: provider-specific (e.g. Allwinner <bank pin flags>),
+ * translated to a chip offset by the chip's of_xlate
+ * The flags are always the last cell.
*/
- if (args->nargs != 2)
+ if (args->nargs != 2 && args->nargs != 3)
return -ENOENT;

/*
@@ -1034,8 +1035,7 @@
*/
lockdep_assert_not_held(&reset_list_mutex);

- offset = args->args[0];
- flags = args->args[1];
+ flags = args->args[args->nargs - 1];

/*
* Later we map GPIO flags between OF and Linux, however not all
@@ -1046,8 +1046,7 @@
* flags.
*/
if (flags > GPIO_ACTIVE_LOW) {
- pr_err("reset-gpio code does not support GPIO flags %u for GPIO %u\n",
- flags, offset);
+ pr_err("reset-gpio code does not support GPIO flags %u\n", flags);
return -EINVAL;
}

@@ -1055,6 +1054,33 @@
gpio_device_find_by_fwnode(args->fwnode);
if (!gdev)
return -EPROBE_DEFER;
+
+ if (args->nargs == 2) {
+ offset = args->args[0];
+ } else {
+ /*
+ * The software node built below is resolved by gpiolib-swnode,
+ * which only understands <offset flags>. Let the provider turn
+ * its own multi-cell specifier into a chip offset.
+ */
+ struct gpio_chip *gc = gpio_device_get_chip(gdev);
+ struct of_phandle_args spec = { };
+ u32 of_flags;
+ int i;
+
+ if (!gc || !gc->of_xlate || !is_of_node(args->fwnode))
+ return -ENOENT;
+
+ https://www.google.com/url?q=http://spec.np&source=gmail&ust=1793850302384000&sa=E
= to_of_node(args->fwnode);
+ spec.args_count = args->nargs;
+ for (i = 0; i < args->nargs; i++)
+ spec.args[i] = args->args[i];
+
+ ret = gc->of_xlate(gc, &spec, &of_flags);
+ if (ret < 0)
+ return ret;
+ offset = ret;
+ }

guard(mutex)(&reset_gpio_lookup_mutex);

@@ -1193,7 +1219,11 @@
goto out_put;
}

- if (WARN_ON(args.nargs != rcdev->fwnode_reset_n_cells)) {
+ /*
+ * For the reset-gpio fallback args is the GPIO specifier, whose cell
+ * count is the GPIO provider's, not the reset controller's.
+ */
+ if (!gpio_fallback && WARN_ON(args.nargs != rcdev->fwnode_reset_n_cells)) {
rstc = ERR_PTR(-EINVAL);
goto out_put;
}

Thanks,
Marc Taylor

--00000000000016b0ca065f6b4451
Content-Type: text/x-patch; charset="US-ASCII"; name="reset-gpio-3cell-v7.2.15.patch"
Content-Disposition: attachment; filename="reset-gpio-3cell-v7.2.15.patch"
Content-Transfer-Encoding: base64
Content-ID: <>
X-Attachment-Id: 

LS0tIGEvZHJpdmVycy9yZXNldC9jb3JlLmMKKysrIGIvZHJpdmVycy9yZXNldC9jb3JlLmMKQEAg
LTEwMTksMTIgKzEwMTksMTMgQEAKIAlpbnQgcmV0LCBwcm9wID0gMDsKIAogCS8qCi0JICogQ3Vy
cmVudGx5IG9ubHkgI2dwaW8tY2VsbHM9MiBpcyBzdXBwb3J0ZWQgd2l0aCB0aGUgbWVhbmluZyBv
ZjoKLQkgKiBhcmdzWzBdOiBHUElPIG51bWJlcgotCSAqIGFyZ3NbMV06IEdQSU8gZmxhZ3MKLQkg
KiBUT0RPOiBIYW5kbGUgb3RoZXIgY2FzZXMuCisJICogU3VwcG9ydGVkIHNwZWNpZmllcnM6CisJ
ICogICAjZ3Bpby1jZWxscyA9IDI6IDxvZmZzZXQgZmxhZ3M+CisJICogICAjZ3Bpby1jZWxscyA9
IDM6IHByb3ZpZGVyLXNwZWNpZmljIChlLmcuIEFsbHdpbm5lciA8YmFuayBwaW4gZmxhZ3M+KSwK
KwkgKiAgICAgICAgICAgICAgICAgICAgdHJhbnNsYXRlZCB0byBhIGNoaXAgb2Zmc2V0IGJ5IHRo
ZSBjaGlwJ3Mgb2ZfeGxhdGUKKwkgKiBUaGUgZmxhZ3MgYXJlIGFsd2F5cyB0aGUgbGFzdCBjZWxs
LgogCSAqLwotCWlmIChhcmdzLT5uYXJncyAhPSAyKQorCWlmIChhcmdzLT5uYXJncyAhPSAyICYm
IGFyZ3MtPm5hcmdzICE9IDMpCiAJCXJldHVybiAtRU5PRU5UOwogCiAJLyoKQEAgLTEwMzQsOCAr
MTAzNSw3IEBACiAJICovCiAJbG9ja2RlcF9hc3NlcnRfbm90X2hlbGQoJnJlc2V0X2xpc3RfbXV0
ZXgpOwogCi0Jb2Zmc2V0ID0gYXJncy0+YXJnc1swXTsKLQlmbGFncyA9IGFyZ3MtPmFyZ3NbMV07
CisJZmxhZ3MgPSBhcmdzLT5hcmdzW2FyZ3MtPm5hcmdzIC0gMV07CiAKIAkvKgogCSAqIExhdGVy
IHdlIG1hcCBHUElPIGZsYWdzIGJldHdlZW4gT0YgYW5kIExpbnV4LCBob3dldmVyIG5vdCBhbGwK
QEAgLTEwNDYsOCArMTA0Niw3IEBACiAJICogZmxhZ3MuCiAJICovCiAJaWYgKGZsYWdzID4gR1BJ
T19BQ1RJVkVfTE9XKSB7Ci0JCXByX2VycigicmVzZXQtZ3BpbyBjb2RlIGRvZXMgbm90IHN1cHBv
cnQgR1BJTyBmbGFncyAldSBmb3IgR1BJTyAldVxuIiwKLQkJICAgICAgIGZsYWdzLCBvZmZzZXQp
OworCQlwcl9lcnIoInJlc2V0LWdwaW8gY29kZSBkb2VzIG5vdCBzdXBwb3J0IEdQSU8gZmxhZ3Mg
JXVcbiIsIGZsYWdzKTsKIAkJcmV0dXJuIC1FSU5WQUw7CiAJfQogCkBAIC0xMDU1LDYgKzEwNTQs
MzMgQEAKIAkJCWdwaW9fZGV2aWNlX2ZpbmRfYnlfZndub2RlKGFyZ3MtPmZ3bm9kZSk7CiAJaWYg
KCFnZGV2KQogCQlyZXR1cm4gLUVQUk9CRV9ERUZFUjsKKworCWlmIChhcmdzLT5uYXJncyA9PSAy
KSB7CisJCW9mZnNldCA9IGFyZ3MtPmFyZ3NbMF07CisJfSBlbHNlIHsKKwkJLyoKKwkJICogVGhl
IHNvZnR3YXJlIG5vZGUgYnVpbHQgYmVsb3cgaXMgcmVzb2x2ZWQgYnkgZ3Bpb2xpYi1zd25vZGUs
CisJCSAqIHdoaWNoIG9ubHkgdW5kZXJzdGFuZHMgPG9mZnNldCBmbGFncz4uIExldCB0aGUgcHJv
dmlkZXIgdHVybgorCQkgKiBpdHMgb3duIG11bHRpLWNlbGwgc3BlY2lmaWVyIGludG8gYSBjaGlw
IG9mZnNldC4KKwkJICovCisJCXN0cnVjdCBncGlvX2NoaXAgKmdjID0gZ3Bpb19kZXZpY2VfZ2V0
X2NoaXAoZ2Rldik7CisJCXN0cnVjdCBvZl9waGFuZGxlX2FyZ3Mgc3BlYyA9IHsgfTsKKwkJdTMy
IG9mX2ZsYWdzOworCQlpbnQgaTsKKworCQlpZiAoIWdjIHx8ICFnYy0+b2ZfeGxhdGUgfHwgIWlz
X29mX25vZGUoYXJncy0+Zndub2RlKSkKKwkJCXJldHVybiAtRU5PRU5UOworCisJCXNwZWMubnAg
PSB0b19vZl9ub2RlKGFyZ3MtPmZ3bm9kZSk7CisJCXNwZWMuYXJnc19jb3VudCA9IGFyZ3MtPm5h
cmdzOworCQlmb3IgKGkgPSAwOyBpIDwgYXJncy0+bmFyZ3M7IGkrKykKKwkJCXNwZWMuYXJnc1tp
XSA9IGFyZ3MtPmFyZ3NbaV07CisKKwkJcmV0ID0gZ2MtPm9mX3hsYXRlKGdjLCAmc3BlYywgJm9m
X2ZsYWdzKTsKKwkJaWYgKHJldCA8IDApCisJCQlyZXR1cm4gcmV0OworCQlvZmZzZXQgPSByZXQ7
CisJfQogCiAJZ3VhcmQobXV0ZXgpKCZyZXNldF9ncGlvX2xvb2t1cF9tdXRleCk7CiAKQEAgLTEx
OTMsNyArMTIxOSwxMSBAQAogCQlnb3RvIG91dF9wdXQ7CiAJfQogCi0JaWYgKFdBUk5fT04oYXJn
cy5uYXJncyAhPSByY2Rldi0+Zndub2RlX3Jlc2V0X25fY2VsbHMpKSB7CisJLyoKKwkgKiBGb3Ig
dGhlIHJlc2V0LWdwaW8gZmFsbGJhY2sgYXJncyBpcyB0aGUgR1BJTyBzcGVjaWZpZXIsIHdob3Nl
IGNlbGwKKwkgKiBjb3VudCBpcyB0aGUgR1BJTyBwcm92aWRlcidzLCBub3QgdGhlIHJlc2V0IGNv
bnRyb2xsZXIncy4KKwkgKi8KKwlpZiAoIWdwaW9fZmFsbGJhY2sgJiYgV0FSTl9PTihhcmdzLm5h
cmdzICE9IHJjZGV2LT5md25vZGVfcmVzZXRfbl9jZWxscykpIHsKIAkJcnN0YyA9IEVSUl9QVFIo
LUVJTlZBTCk7CiAJCWdvdG8gb3V0X3B1dDsKIAl9Cg==
--00000000000016b0ca065f6b4451
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--00000000000016b0ca065f6b4451--

