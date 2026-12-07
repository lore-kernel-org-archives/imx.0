Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672688;
	b=N6Ohd9sTvZQxM0guS07mOCrN9nW/CP4IuskYVncWUvgGNOdNurcOWXTOYkMwoQMewd7b
	 TVleMnaOQngnEmLkf+FQgDq9gvZN8o1evzMBhdDEB9CPzmDJ0Zj0rT6w9Zra/R5QNmDAV
	 9nSV9BEF988jIT3QAuwaUonzrkAq7bY7Prnt0Og+PoiGKRezInoZ+269dODbQDpadwxy/
	 Fxqe4oxdbihst8O2/Bu2wl8mYEdtoCs2xCnePIpOwLg+3ce2F2NIr01Up6wRdZEwshLEN
	 gLYMqsTpDlUsjj9wft6to2UkUfHbQ7zR3+l07UMwz/CGNxtmvpnGHds6fzC7fT8CKjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672688;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Sa7K+2YszACpYv7NjPksSyOpM+RrxeGpdf5ectMjWhc=;
	b=RrmrFOj9n/SWAGxhDt0pXSgfD0r+pi+bVbCxXYHxFU5lfphsa1/cYiiocTZB4SEcFy1q
	 RZHWz0BzfkqtZP2xHGg5Tu6YZxq0ih82kAYI4TP3NG5knSrYjMsLiQxi5j3pMK9WCIXk+
	 9LwdDTk3y+6Btc4pSMatpY28mQXnc3Kz/bbUHlWCtssVRYobc54CKMRKN3P3lSjmAF2GB
	 E2PTrGqLS1jnchasakkHkYEkD4dG8PwybTLzSgCdaAR3P4tiVjT4KJkmG1y++NWEE/UZ4
	 0CenoHUAOvvrGMPh+Axn5h+rmog1mK4LBcVtXbHVVcj53Iak6qYi6xIGRb1jNxEf18w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IxJqRWA0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B4D4606A31C;
	Mon,  7 Dec 2026 19:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IxJqRWA0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DEB81F0093B;
	Mon,  7 Dec 2026 19:44:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672688;
	bh=Sa7K+2YszACpYv7NjPksSyOpM+RrxeGpdf5ectMjWhc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IxJqRWA06HF63W3RYY40/uT4EGeC4csvn2tDeLWBQqhtCHPtYIQ7xL6aCJjnnSLjO
	 J36KVwnmKEiTRftmPXq7LnFJBNGL6KQ7OefLpzKy7qVFB7lWOV7e7q0/uTRrQ04pNu
	 xzgfufGN8XodJe0CqrDzJbyk1Pt/GKLLW+nvtG+A+2MG/u1EJoSzR00oEn7L8gfNXG
	 i9A26C1J1tbbNeyTB7oeJ82+Ut8m3zlAA+GRGsmf4x4WuiEntGzycnoTsZQSKkff4/
	 jPtGs9B3qTgkXRKrJE/iKZgPsd4KTHnfplzYYtLo3j1r/wB5ysWEzxjB7mWxnsIDQz
	 SvoGYpntJYf0A==
Message-ID: <sashiko-outbox-254926@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 04/13] ARM: dts: imx6ul: Add Variscite WM8904 and
 WM8731 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefano Radaelli" <stefano.radaelli21@gmail.com>, devicetree@vger.kernel.org, imx@lists.linux.dev
Cc: robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <80fc54d2baabd7acdc26a7a8d4d7bc7d2781a616.1796660600.git.stefano.r@variscite.com>
References: <cover.1796660600.git.stefano.r@variscite.com>
 <80fc54d2baabd7acdc26a7a8d4d7bc7d2781a616.1796660600.git.stefano.r@variscite.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:44:47 +0000
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ARM: dts: imx6ul: WM8731 routing creates MICIN/Mic Bias DAPM
  cycle
- [Low] ARM: dts: imx6ul: undocumented touch regulator and redundant
  cpu0 supplies
--

commit e57c2a6bf2b7100ba3bf56a7b4bc2df1624dcca0
Author: Stefano Radaelli <stefano.r@variscite.com>

ARM: dts: imx6ul: Add Variscite WM8904 and WM8731 support

This commit configures the VAR-SOM I2C2 codec bus with GPIO recovery,
adds WM8904 and WM8731 audio codec descriptions (including DART
microphone routing), and switches the four Concerto boards to the WM8904
include.

> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-wm8731.dtsi b/a=
rch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-wm8731.dtsi
> new file mode 100644
> index 0000000000000..ed9af0a39714c
> --- /dev/null
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-wm8731.dtsi
> @@ -0,0 +1,50 @@

[ ... ]

> +		simple-audio-card,routing =3D
> +			"Headphone Jack", "RHPOUT",
> +			"Headphone Jack", "LHPOUT",
> +			"LLINEIN", "Line Jack",
> +			"RLINEIN", "Line Jack",
> +			"MICIN", "Mic Bias",
> +			"Mic Bias", "Mic Jack";

[Severity: Medium]
Does this routing create a DAPM cycle between MICIN and Mic Bias?

sound/soc/codecs/wm8731.c already defines the static route
{"Mic Bias", NULL, "MICIN"} in wm8731_intercon[].  Adding
"MICIN", "Mic Bias" here completes a cycle between the two widgets.

When dapm_is_connected_ep() walks the cycle, path->walking returns 1 in
both directions, keeping MICIN and Mic Bias powered at idle and during
suspend.  Because MICIN stays powered, dapm_power_widgets() pins the
codec to SND_SOC_BIAS_ON.

As a result, Mic Bias and wm8731->mclk stay enabled while idle, and
snd_soc_suspend() skips suspending the codec.  Replacing the last two
routes with "MICIN", "Mic Jack" breaks the cycle while still powering
Mic Bias through wm8731_intercon[] during capture.

[ ... ]

> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi b/arch/=
arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
> index 5600eeaa5854d..9aab7c402f2cc 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi

[ ... ]

> @@ -37,6 +38,14 @@ reg_gpio_dvfs: reg-gpio-dvfs {
>  		states =3D <1300000 0x1
>  			  1400000 0x0>;
>  	};
> +
> +	touch_3v3_regulator: regulator-touch-3v3 {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "touch_3v3_supply";
> +		regulator-min-microvolt =3D <3300000>;
> +		regulator-max-microvolt =3D <3300000>;
> +		regulator-always-on;
> +	};
>  };
> =20
>  &clks {
> @@ -44,6 +53,21 @@ &clks {
>  	assigned-clock-rates =3D <786432000>;
>  };
> =20
> +&cpu0 {
> +	arm-supply =3D <&reg_arm>;
> +	soc-supply =3D <&reg_soc>;
> +};

[Severity: Low]
Are touch_3v3_regulator and the &cpu0 supplies meant to be part of this
audio codec patch?

Neither addition is mentioned in the commit message (only in the
post-separator changelog), and touch_3v3_regulator has no consumer until
later patches in the series wire it to adc1.

The &cpu0 arm-supply and soc-supply properties also duplicate the
defaults already inherited from imx6ul.dtsi.  Dropping &cpu0 and either
documenting touch_3v3_regulator or moving it to the patch that adds its
adc1 consumer would keep this commit self-contained.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796660600.gi=
t.stefano.r@variscite.com?part=3D4
