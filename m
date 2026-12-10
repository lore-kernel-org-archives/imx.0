Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911009;
	b=YoJndfvgGO9A8PE9ADsDCdbCNRUw+VpHX2e/4JDXiJtZVgGExKn2+djXSwrZTmsFF2Nz
	 q2ddRX+OmVx+7q2uOCB3t2ASUUKcmJJ27RhF+QgG7ZlytubozgFDPpcAY+KxoyqFy/8AN
	 FhzAEmXbhPsl6PfEApJu/TLxG0U0Pkyo5r/IWrZa/CAu7ZfMG9RoZ1pSIeTYup2uObA1w
	 aKFlrLpG4ERyblH2D+sp617OtWekRqPOhbLbuuEZRnMFlJ6hojWhNWsU5XI6b+4vKTaBf
	 1/cSl8sfBAhJil2ONrEhy+8I8Ubsx1PX2VGktU9svtROs/BfSKm8tlFPMAy12ICYzUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911009;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y/Wv55YK/J0Di36B9Zefz8PvMxrjKmaINfttQOyhIQQ=;
	b=Ey0FYR2DkmiMpeNK7yJCamHIFyQPPDpGCoRJqEGVkmpJA0SB+USVNe+yLTUnmZsAHQ/K
	 bg9XmZH2SJnx89wZCTG1/W1hhIf/mJ3mGL1oe6y/mRjuBH8Et912ZaIo1QBk3QSj98Vhi
	 HWzVcub0mz+oxxXmHAVhhZ7uUmO5N2+90Cfgzje96yNRQX/+vqCDt/+DD8kjTALzty6lP
	 NE3KHJNJi4QU8bqFIckRwO7kjgRohh1w27w+FX14IPizi7t9lvac8RoesZi46Qz76Idza
	 1vlc4nAqlmiSR7G4ru6XSAYFJO89+mSCs0UmrgmhaxX+QNopnQb+IlDWRqtD31Ps5cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CwOK05xF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F31606A31A;
	Thu, 10 Dec 2026 13:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CwOK05xF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 682201F00936;
	Thu, 10 Dec 2026 13:56:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911008;
	bh=y/Wv55YK/J0Di36B9Zefz8PvMxrjKmaINfttQOyhIQQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CwOK05xF26O42x4kYaeCnV7uT+Gai2X/GpvYpssGJw7qjz+X28AGZaRehd9+5FBch
	 r4hLAljxgdeg3PRfP8RQfwLexQkaNt5tY0igzAwAnLvqKIDrDEascVkLWeiBs3bhus
	 yrIOsvwZ6OvshYLvUZKjecUWbnk1UV3k7eEYY2yooZX2qE8R8TLpIO+hwDgVdZ0gC8
	 GYz6EfaUOV3q5VEqUizk40EuSUc0w0HPcN0jYD0vrdvc/YaUnma6nalmdjBCiOFK2x
	 wm3Qnvh3EM2yKTZ7icflQZR5Rjbw9nNL37NROSsfDsswzfxjtVKDGELQT8/lp3ycuF
	 BPPE7Tt8OjNJw==
Message-ID: <sashiko-outbox-261207@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] arm64: dts: imx8mm-kontron-bl-lte: Extend GPIO
 descriptions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frieder Schrempf" <frieder@fris.de>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261210-upstreaming-2026-12-dt-fixups-v1-3-48b145dd6975@kontron.com>
References: <20261210-upstreaming-2026-12-dt-fixups-v1-0-48b145dd6975@kontron.com>
 <20261210-upstreaming-2026-12-dt-fixups-v1-3-48b145dd6975@kontron.com>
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
Date: Thu, 10 Dec 2026 13:56:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: imx8mm-kontron-bl-lte: missing pinmux for
  LTE_BOOT and LTE_DTR
--

commit 928c137338e3b2f05863414dcc26bfa939352bda
Author: Eberhard Stoll <eberhard.stoll@kontron.de>

arm64: dts: imx8mm-kontron-bl-lte: Extend GPIO descriptions

This commit adds gpio-line-names entries for LTE_BOOT on gpio3 and
LTE_DTR on gpio4 in the imx8mm-kontron-bl-lte device tree overlay.

> diff --git a/arch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso b/a=
rch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso
> index 324004b0eca3e..b7559c6a173be 100644
> --- a/arch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso
> +++ b/arch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso
> @@ -98,7 +98,7 @@ &gpio3 {
>  	gpio-line-names =3D "", "", "", "",
>  			  "", "", "", "",
>  			  "", "", "VDD_IO_REF", "TPM_PIRQ#",
> -			  "TPM_RESET# ", "", "", "",
> +			  "TPM_RESET# ", "LTE_BOOT", "", "",
>  			  "", "LTE_LED1_B", "LTE_LED1_G", "",
>  			  "";
> =20
> @@ -122,7 +122,7 @@ &gpio4 {
>  	pinctrl-0 =3D <&pinctrl_gpio4>;
>  	gpio-line-names =3D "", "", "LTE_RESET", "",
>  			  "", "", "", "",
> -			  "", "", "", "LTE_PWRKEY",
> +			  "", "", "LTE_DTR", "LTE_PWRKEY",
>  			  "", "", "", "",
>  			  "", "", "", "",
>  			  "LTE_PWR_EN";

[Severity: Medium]
Do LTE_BOOT (GPIO3_IO13) and LTE_DTR (GPIO4_IO10) also need pinctrl entries
in pinctrl_gpio3 and pinctrl_gpio4?

Neither MX8MM_IOMUXC_NAND_DATA07_GPIO3_IO13 nor
MX8MM_IOMUXC_SAI1_TXFS_GPIO4_IO10 is configured in the overlay or base devi=
ce
trees, unlike the other named LTE GPIOs (VDD_IO_REF, LTE_RESET, LTE_PWRKEY,
and LTE_PWR_EN).

Since imx_pmx_ops does not implement gpio_request_enable or request,
requesting these lines does not mux the pads to ALT5 GPIO mode.  Consumers
trying to read or drive LTE_BOOT or LTE_DTR will not affect the physical pi=
ns
unless the bootloader pre-configured them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-upstreamin=
g-2026-12-dt-fixups-v1-0-48b145dd6975@kontron.com?part=3D3
