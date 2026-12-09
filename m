Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850817;
	b=ODufAOcuRQ737AL71lZPERa4yChbxQ3KtRfHeYHmRQGLDmEDMAxFVwPgBHIW9pBQKPQ+
	 VRJJ7+0/8gBUdKSZeLEY97Fif6LjDfoWu8x7j6YJfwhJ8nOTuofC0fdnCEqRnnYmpWXM8
	 P5dmE6Hzo3Tg8quxIJksgPE1w5mm3XSneFI/SZVA2UXK5b13VB71TfdVPU/4xz1ZvqjPQ
	 N6ol5Vi+FxL7KXbySQkorRkilO32CmFqrnpERhdyL14rKb02tSWzWxtxqCXY8P23eJLkK
	 a8OCvM8e9SI8VCf0bZmUmoSiuKzv34AT7JEunqpmNtShQmUcEsFG2BEGrx1OfaW++Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850817;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2Vvsjv8XD1fuwnYAXVo8wNCQ12/9kR5g1yQbIbFLaNo=;
	b=3utdV+OIs6JepQ5/6bqOPS+dNM01ihK0kuHTBncn29cf285VvExJeipn0P9NbAYrDCU1
	 wkXZfem2K2y5WTNeDT/GbJ0edZToOnnxYa1lwnsbI66Cjh5UZ5SC7OID5dEtoeH/r5lKt
	 G5smaFmnbDZ6EG+leKMWCL0S6P4azKIFIR0vRhu+oLJmU5in6h1VN8CE+0Dr5AnMvgNd1
	 EAwWVdZvWXzlM818UvvIWXEzO9L7RCDhy1BoWWOq8dWoSsFv2N7jWhSFGSuWQJSveeHAr
	 LnQ9rC5T2EslD6ct7t9fGgIeJL5DcGAxFMA7nEL9Zyy1C5fEurxr+bA0kxx3yoRVhsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AW+PoFYc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCAC4606A31D;
	Wed,  9 Dec 2026 21:13:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AW+PoFYc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22A071F0092B;
	Wed,  9 Dec 2026 21:13:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850817;
	bh=2Vvsjv8XD1fuwnYAXVo8wNCQ12/9kR5g1yQbIbFLaNo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AW+PoFYcGZEy5LYN9KiYfO5y/n/Np5CK/JWw+6g+35o/UX9dzNBgDd1wOclY7Q9XX
	 cxlX50cAa7/UD1sfeI5UUVcXEA0uwUZ1lF1UKWWfIMKFlyzK2IWPIU4LG+xN4qGZFI
	 mEuckyiJCuOW2lOKSukOnq2D1wIxAajjOdbR+BDKpDFXpxRo6+cTPt9r4g0C/s3Quo
	 oPWMaAy3TSjDMnnx/Cwd7aY4z7FO+BxUD+KnATqSp3DZVUcMb7KcjSZBA83x/pQnA0
	 I3g0+5Es6bi4Bp2uhmePVEi53e05nwR9Yfji7lbgxtwjsEA71xYaQFMx+A4Hy6S7rC
	 jrOT2Fk+0ev3A==
Message-ID: <sashiko-outbox-259701@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/5] ARM: dts: imx: kobo-clarahd: Use 32K clock for
 the timer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Kemnade" <andreas@kemnade.info>
Cc: imx@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261209-imx6-idlestop-v3-5-802ae284208c@kemnade.info>
References: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
 <20261209-imx6-idlestop-v3-5-802ae284208c@kemnade.info>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 21:13:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ARM: dts: imx: removing per clock on gpt1 breaks DTB
  compatibility
- [Medium] ARM: dts: imx: 32k gpt1 clock breaks delay timer in
  mxc_clocksource_init()
--

commit 49c66f1a817c7f924053c0cd565f5fa8f47c82b8
Author: Andreas Kemnade <andreas@kemnade.info>

ARM: dts: imx: kobo-clarahd: Use 32K clock for the timer

This commit overrides the gpt1 timer node in the Kobo Clara HD device tree
to replace the "per" clock with the 32K CKIL clock.

> diff --git a/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clarahd.dts b/arch/ar=
m/boot/dts/nxp/imx/imx6sll-kobo-clarahd.dts
> index 1000ee8b807aa..8baa58f914b85 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clarahd.dts
> +++ b/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clarahd.dts
> @@ -46,6 +46,12 @@ &gpio_keys {
>  	pinctrl-0 =3D <&pinctrl_gpio_keys>;
>  };
> =20
> +&gpt1 {
> +	clock-names =3D "ipg", "32k";
> +	clocks =3D <&clks IMX6SLL_CLK_GPT_BUS>,
> +		 <&clks IMX6SLL_CLK_CKIL>;
> +};

[Severity: High]
Does dropping the "per" clock from &gpt1 break DTB backwards compatibility
with older kernels?

On i.MX6SLL, gpt1 is the only system timer, and kernels before commit
"timer-imx-gpt: Allow 32K clock to be used as a clock source" only look up
"osc_per" and "per" in mxc_timer_init_dt().  Without "per",
_mxc_timer_init() fails with -ENOENT, leaving the board without a timer.

Both IMX6SLL_CLK_GPT_SERIAL and IMX6SLL_CLK_CKIL are wired on every
i.MX6SLL board, so omitting "per" in a board DTS encodes a driver policy
by dropping a wired clock.  Describing all wired clocks in imx6sll.dtsi
while keeping "per" (as imx6qdl.dtsi does with "osc_per") preserves ABI.

[Severity: Medium]
Does switching &gpt1 to the 32768 Hz CKIL clock break the ARM delay timer
and demote udelay() to loop delays?

Under CONFIG_ARM, mxc_clocksource_init() unconditionally passes the GPT
counter to register_current_timer_delay(), which rejects timers coarser
than 1000 ns (30517 ns here).  That logs an error on every boot and leaves
lpj_fine unset, falling back to calibrate_delay_converge() at boot.

At runtime, udelay() stays on loop delays while imx6q-cpufreq scales cpu0
across 198-996 MHz.  On CONFIG_SMP=3Dn, adjust_jiffies() only rescales
loops_per_jiffy on CPUFREQ_POSTCHANGE, so an IRQ or preempting task calling
udelay() after imx6q_set_target() raises the clock can delay 5x too short.

At minimum, mxc_clocksource_init() should skip
register_current_timer_delay() when the rate is below 1 MHz (or clksrc is
GPT_SRC_32K) to avoid the per-boot error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-imx6-idles=
top-v3-0-802ae284208c@kemnade.info?part=3D5
