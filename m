Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798668546;
	b=t3NNDhLL3FYcPgrCdTJPxmwlOHFbOmtxMMrJe5IDlFmWovFbl5djstgQ8WgQPVpZfvBT
	 RcVhePjjtxQ79GkmxegKJO2Qjb6BKz3Cp1hIwRyh86gUNuiBMYTwM4nCx2hUD7tInZ6TC
	 1kd0oXvT3r5PNAr8xvyDqdnr3FwgAKLPY8dsLaDb4kEaV8seWl2BEjvNS3du6uvcRqoH8
	 z61wbAl8IX4LkrvGLgf3/T2MiJLBh+VJQPaSfj3B+buhZVCp9PADHboUzbt1INPpRdPIL
	 6d3yJ5LnnLZrIoa1so+k7iwT2XD4dRVkfSW5Xatb4g8Lvf+5Qpjd6dX9djNBTsZKiHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668546;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=smMG3IwwP1vYsT1NWJAYey8r/3o5MHSorUESu4UBGhE=;
	b=YyEedwR3rnw5KbGjWt21qSahLre1GHDB6ZZS4C8CBnprklg4Nn13sp4Bz94HNyry8FHR
	 7xv2abk5heM62KTlmBTwDxnu2/40MmxlopYha6itq1sqOCy+ozWPEg869ffKquRoZ7UBW
	 FQrZ7dAWWMvZMw36werIBh2a1coMU77xk4YWnz0PpaQur+U2A3LCEUVA1ff3sYUBrOAZw
	 o4YkL69rEM5Ivehj3kmsgnvLvX+1HHgoC33xT/jIoj2/2KlPz6Cv3U/DX/IIiKI9qrGWQ
	 4swFsU3VTnJ/3KqTUZYNNrKq2U9YuQfWgJfiG2wVoyTNVzki766Gl/YMw56iTvWp29w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NF6To3Ff;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2223606A31F;
	Wed, 30 Dec 2026 22:09:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NF6To3Ff
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 498A01F000DA;
	Wed, 30 Dec 2026 22:09:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798668545;
	bh=smMG3IwwP1vYsT1NWJAYey8r/3o5MHSorUESu4UBGhE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NF6To3FfLwNy9RQ8i18MlSVcEB0B3CqVhCrs50vqg/lYPBFyDUKr5RlU+MP/jdQPz
	 hxk6GEj0M3TC3ahXFc3tAUjqTelAX3xshw/gs3pGlUbFtuvBiV7L842Efa7mIeffG+
	 CRHDRurRWT5iTuB28vyCgxie1wuexEA5Yvit+7/4lYPkEBZQSKoqc5iaQmbIYXESzm
	 QecmM6Z0EW+8rZpbbPptbnQ5N/xFL4wyJbQ0sFBFHTpl+UY+EmzzhSXJ1UfWag2VIY
	 q4fqY5X410cD1c5bgRYYR7nLv5tgtHnPl8UGaXoXEqjsM8yFzEwMK+nabUMn/moTqv
	 edbJ4m0AyEAOg==
Message-ID: <sashiko-outbox-293352@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: imx8mn: Split RTC pin control on ifm VHIP4
 EvalBoard v2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Vasut" <marex@nabladev.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261230215920.352695-1-marex@nabladev.com>
References: <20261230215920.352695-1-marex@nabladev.com>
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
Date: Wed, 30 Dec 2026 22:09:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: imx8mn: internal pull-down 0x116 on active-low
  RTC_nIRQ
--

commit 074b410ff62df6cbd28f40fd46ba314fd1c9905d
Author: Marek Vasut <marex@nabladev.com>

arm64: dts: imx8mn: Split RTC pin control on ifm VHIP4 EvalBoard v2

This patch moves the RTC_nIRQ pin control entry out of pinctrl_i2c1_gpio
into a dedicated pinctrl_rtc node and assigns it as the default pinctrl
state on hw_rtc.

> diff --git a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts =
b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts
> index 0fcffd168f6ac..85bfcaa6a54fd 100644
> --- a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts
> +++ b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts
> @@ -81,6 +81,11 @@ can0: can@0 {
>  	};
>  };
> =20
> +&hw_rtc {
> +	pinctrl-names =3D "default";
> +	pinctrl-0 =3D <&pinctrl_rtc>;
> +};
> +
>  &i2c1 {
>  	scl-gpios =3D <&gpio2 6 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
>  	sda-gpios =3D <&gpio2 7 GPIO_ACTIVE_HIGH>;
> @@ -160,8 +165,6 @@ pinctrl_i2c1_gpio: i2c1-gpio-grp {
>  		fsl,pins =3D <
>  			MX8MN_IOMUXC_SD1_DATA4_GPIO2_IO6		0x56
>  			MX8MN_IOMUXC_SD1_DATA5_GPIO2_IO7		0xd6
> -			/* RTC_nIRQ */
> -			MX8MN_IOMUXC_SPDIF_EXT_CLK_GPIO5_IO5		0x116
>  		>;
>  	};
> =20
> @@ -206,6 +209,12 @@ MX8MN_IOMUXC_I2C2_SDA_GPIO5_IO17		0x1d6
>  		>;
>  	};
> =20
> +	pinctrl_rtc: rtc-grp {
> +		fsl,pins =3D <
> +			MX8MN_IOMUXC_SPDIF_EXT_CLK_GPIO5_IO5		0x116
> +		>;
> +	};

[Severity: Medium]
Should MX8MN_IOMUXC_SPDIF_EXT_CLK_GPIO5_IO5 in pinctrl_rtc use a pull-up
or pull-disabled configuration instead of 0x116?

On i.MX8MN, pad setting 0x116 enables the internal pull-down (bit 8 set,
bit 6 clear).  The RV-3028 interrupt pin (RTC_nIRQ) is active-low, and
other active-low interrupt pins on this board such as pinctrl_pmic use
0x1d6 (internal pull-up with Schmitt trigger).

Previously this entry lived in pinctrl_i2c1_gpio, which is only used for
i2c1 bus recovery.  Binding pinctrl_rtc as the default state on hw_rtc now
applies the internal pull-down on every boot, either pulling RTC_nIRQ low
or fighting an external pull-up resistor and causing leakage current.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230215920.3526=
95-1-marex@nabladev.com?part=3D1
