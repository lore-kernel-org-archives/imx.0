Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512571;
	b=inkxk+37cjwSa17oh1Rq9LEEwPisJLB2PD+WesMYqNit0b1OwdXIyVH71lv4H4vySwvs
	 0M+POsiaDs3lpT85I0BJh8Oq9SxaJW5OEMNDAKpkAshslPq9lKCMVb7HbEUy37K0wZDum
	 Z8IXaRNu6dUrEiwKPh7J15YLEvTKkHgv+6IF8vtX+m08BUuDnSZyrAeXSA4DcLOxwD7e6
	 koqOlzfoJAgS5//sHRMjZwJUy+o1TM1pDxLizH7+qjyc4f5Rp3GMUpPnUwNoWvI4LMALJ
	 c9C/ck4oC/qBsfd6KISw5WHcZ0e91E7CGWpL556uqUmh+juY92vqe0p6mKvlSlmEZtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512571;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8H6099ivvS4aeYFMkXqQFa4su8ajBCAgef3QcOG7v74=;
	b=ieszcTgO+56r5asWzZCMyp/wCdAAFaON07Sur+xVrRoMsS5bCbWTEQ2xRivYSF7RUzB4
	 +kwK6k3NPbmCg+NS0bia27Emogx/ZUQx9W+9xRa05Strp6H8830ZoCEk0cKC7SwBIhpoT
	 YO4/C1NH6E2u/y73wsEuSvgXR0ICk3QCnPfl0BH2hjpzB+lb9npQhB7kY2jcE/JzOMo3N
	 xwDbzjyaH3k8VVMDiDDGZo0+HVXnYniSeJKgtmRWXc+TLP7FgH04R5q7PmkAPta3sfP2Y
	 jybV+x38VBqkVLd7Zul7HBTo1GAEYg/AcbiABaj3NBMFYAeEbr+UiTyNyKDjaSfRwSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H/+YOot4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4749606A31D;
	Thu, 17 Dec 2026 13:02:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H/+YOot4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 241611F00936;
	Thu, 17 Dec 2026 13:02:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512571;
	bh=8H6099ivvS4aeYFMkXqQFa4su8ajBCAgef3QcOG7v74=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H/+YOot4l4zOk8qQOzA7xHtKPUmOLk6zThksEU6DgpDSxOjlYQ3tS37Cev6lLyHac
	 9jK4Mu3qEgQI3V+xt3H0/jpNUhA18fHW7f/QwDhQG3yiV/bKzmT/LmWVXxE7Ty5gP3
	 n92A/aac84I4xbHYdPG2iA65osiVVzQt9Vlm8ak9035B5r7K6TORw8BrSLWQ70kpXU
	 xonW25jMyCUJHem6AYNKlbrf3siAUjtQo/P/txrIDdul1TZF1ydLDy9Jeuedcr7q6B
	 qc76Ztf3FLfFIr5o+k1krDy+0bsSHtKskLmENkRwiukBJd6sDE5ISO+Me8R5oE078x
	 ntv8YUGCidgEg==
Message-ID: <sashiko-outbox-275288@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 09/19] ARM: dts: imx6ull: Add DART-6UL on
 VAR-6ULCustomBoard
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefano Radaelli" <stefano.radaelli21@gmail.com>, devicetree@vger.kernel.org, imx@lists.linux.dev
Cc: robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <54269fe4e4daee1cae1de6471e2b727bd4d92570.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
 <54269fe4e4daee1cae1de6471e2b727bd4d92570.1797508448.git.stefano.r@variscite.com>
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
Date: Thu, 17 Dec 2026 13:02:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ARM: dts: imx6ull: pinctrl_enet1_gpio attached to fec1
  instead of fec2
--

commit 3b0a50d41ba3f9f9dea80f078cb9ff7d660c90ac
Author: Stefano Radaelli <stefano.r@variscite.com>

ARM: dts: imx6ull: Add DART-6UL on VAR-6ULCustomBoard

This commit adds i.MX6ULL device tree support for the Variscite DART-6UL
with eMMC and microSD on the VAR-6ULCustomBoard, configuring the Ethernet
PHY reset and RTC interrupt pins through iomuxc_snvs.

> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi b/arch/arm/b=
oot/dts/nxp/imx/imx6ull-var-dart.dtsi
> new file mode 100644
> index 0000000000000..369d5d4529135
> --- /dev/null
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
> @@ -0,0 +1,19 @@

[ ... ]

> +#include "imx6ul-imx6ull-var-dart.dtsi"
> +
> +&iomuxc_snvs {
> +	pinctrl_enet1_gpio: enet1-gpio-grp {
> +		fsl,pins =3D <
> +			MX6ULL_PAD_SNVS_TAMPER0__GPIO5_IO00	0x1b0b0
> +		>;
> +	};
> +};

[Severity: Medium]
Will pinctrl_enet1_gpio be applied before fec2 resets ethphy0?

In imx6ul-imx6ull-var-dart-6ulcustomboard.dtsi, ethphy0 (with reset-gpios
on gpio5 0) is on fec2's shared MDIO bus, while pinctrl_enet1_gpio stays
on fec1.

Because fec2 is under aips1 and fec1 is under aips2 in imx6ul.dtsi, fec2
probes first and toggles gpio5 0 during of_mdiobus_register() ->
mdiobus_register_device() -> mdio_device_reset() before fec1 probes.

imx_pmx_ops does not implement gpio_request_enable, so requesting gpio5 0
does not mux or configure SNVS_TAMPER0.  If the bootloader or reset
defaults leave SNVS_TAMPER0 in another state, the ethphy0 reset pulse
will not drive the pin as configured.

Moving pinctrl_enet1_gpio from fec1 to fec2 in
imx6ul-imx6ull-var-dart-6ulcustomboard.dtsi would ensure iomuxc_snvs
configures the pin before fec2 registers the MDIO bus.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797508448.gi=
t.stefano.r@variscite.com?part=3D9
