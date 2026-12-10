Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911386;
	b=RkBh5YOSf2lw7CFLZZW669FMyJEe6BZfnwVrdhKKJdazOWulRGNhxbMiAEsMhSSSFwE7
	 +JUuLWqatrVD9ytkuHUHnNgOEtI/0SJ9atQK8XXjN66c91Vd11VaIqYZgtiZlcxcZTh6D
	 9mzvx9Vc4zWovgCNTN+y1oGfUtOTBMC9Hu+y/Dhzbf3tGlXOlKXu+CpBV2iwubpjpQvtJ
	 40u5vPRmud87Tp8EmYdsp9fTOw3+JD5ia2S+NUMO1JMRc/xTapBCl5h/FjnzMK0FBf007
	 Lu6TSZy9h/2scWnBckkA6saT1ZFTad9tn4Q5dd7FbHKmqV+iC/aMUcpOqfbkhUvNOkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911386;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BAzeDvV5qpA8QZEeSLnazo2yBgLoyyA7rFLnLv/HaOY=;
	b=HoqjWcuh+Wjp6n8ee/gIal+OIDc5k1ngtzZywxtwfB838t7hXlafoWNMts+nkzHaPTOL
	 svUIANieffub2tzS1+BjMeOO98HI6Z57DU46Rrl0I4lhFqMlmo+3YelsLKPwCloFy81gU
	 pp3Xv0Ytibx+ApWOy2ZVeuC0bZS6o6pYIgSQYQnlpM0DDw+h7PBH41ZmrUqk7gWEu3n0J
	 Ag/n/14IwZEbZxIqBfsbDhTUKEA86UfIIhLrHneKu8tR2DHqGPiBZPDyOE+lj4phxv+Hb
	 0p8Qugft4lS5DzU5YzcxMMyygSCHYRZJdHTVTiCu+KL9DXGfyy9CuVgTnD03lz5p9MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bIWT6I4W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE280606A325;
	Thu, 10 Dec 2026 14:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bIWT6I4W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 456721F00A1E;
	Thu, 10 Dec 2026 14:03:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911386;
	bh=BAzeDvV5qpA8QZEeSLnazo2yBgLoyyA7rFLnLv/HaOY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bIWT6I4WAGj2yOwazidW+J+sQro8flymOpWdPY1pciughm3Vi77iOF94KjMYJh974
	 ldCQ5Naokuo6fpzeHjWs2fcZH8kaVeyHaZ0CL0K3eZ9ffnAuVnF9EJ1PLaJ4yqR8hX
	 ZCQZgW5wlGSswbpz5T0axKSJ9nOIdacc/aaM+vtGeB74DRUA6YlbFjqjWxLc2qN56j
	 36xY9Ebso0sG0xgXbA8Nljt9AxKD8c8DAs2CQtqMGJx+kgOg7vOqJbQeNoRhM7bE20
	 grUBj6zklUYhEd0YFtiak79wtjg7Zl7r9mzJnfWKwp2QlsudA+Uu2uDF6jPSePZ/FC
	 F+OTHD4rK6qDQ==
Message-ID: <sashiko-outbox-261223@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] arm64: dts: imx8mp-kontron: Run eMMC at 200 MHz in
 HS400 mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frieder Schrempf" <frieder@fris.de>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261210-upstreaming-2026-12-dt-fixups-v1-5-48b145dd6975@kontron.com>
References: <20261210-upstreaming-2026-12-dt-fixups-v1-0-48b145dd6975@kontron.com>
 <20261210-upstreaming-2026-12-dt-fixups-v1-5-48b145dd6975@kontron.com>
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
Date: Thu, 10 Dec 2026 14:03:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: imx8mp-kontron: missing assigned-clock-parents
  for usdhc1
--

commit 604a4ea3b72f17191f1eb3a7f24533b890dadacf
Author: Frieder Schrempf <frieder.schrempf@kontron.de>

arm64: dts: imx8mp-kontron: Run eMMC at 200 MHz in HS400 mode

This commit assigns a 400 MHz rate to IMX8MP_CLK_USDHC1 on the Kontron
OSM-S i.MX8MP module so the eMMC can run at 200 MHz in HS400 mode.

> diff --git a/arch/arm64/boot/dts/freescale/imx8mp-kontron-osm-s.dtsi b/ar=
ch/arm64/boot/dts/freescale/imx8mp-kontron-osm-s.dtsi
> index ea69c639b30b8..20aac81467557 100644
> --- a/arch/arm64/boot/dts/freescale/imx8mp-kontron-osm-s.dtsi
> +++ b/arch/arm64/boot/dts/freescale/imx8mp-kontron-osm-s.dtsi
> @@ -392,6 +392,8 @@ &usb3_1 { /* OSM-S USB_B */
>  };
> =20
>  &usdhc1 { /* eMMC */
> +	assigned-clocks =3D <&clk IMX8MP_CLK_USDHC1>;
> +	assigned-clock-rates =3D <400000000>;

[Severity: Medium]
Does &usdhc1 also need assigned-clock-parents =3D <&clk IMX8MP_SYS_PLL1_400=
M>?

IMX8MP_CLK_USDHC1 is registered via imx8m_clk_hw_composite(), which sets
CLK_SET_RATE_NO_REPARENT, so clk_set_rate() will not reparent it.

If the bootloader leaves the mux on a parent that cannot provide 400 MHz
(such as the osc_24m reset default when booting from SD),
divider_determine_rate() silently clamps to the current parent rate and
returns 0, leaving the eMMC running well below 200 MHz.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-upstreamin=
g-2026-12-dt-fixups-v1-0-48b145dd6975@kontron.com?part=3D5
