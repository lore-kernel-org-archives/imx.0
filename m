Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002857;
	b=S00OzgKAmbBPPbETkE0g3AmLxOxNNR0UmML/RyLIhVqqb7MPXHnXEbYW4IS3HJUcJHtP
	 G42aLxKrLtqv8K7xV7G/NRRD0hQ6+brcpaJ9cpWiI2PYVcW/P36fwIitdKc+EzCauMbcy
	 iIW4f6YqcZ/cyoCn83N8p1AxvxHJEoi+SIPwlQH4eyHneYHnHrbBJycN/OqcqsO1pupjT
	 NVOTvDvXh9QSredmRsPKB73LkdQ1XtYpXmZMS9dnVU29l0SKRerbomRJ3aMKEj1xNEiNF
	 uVJZA38RUX3V1jAgwdy0l6Jn/C7x3CSZBEbnnROjqqYPalPivTNehLFgmhkUCp0V9kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002857;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1Cc0eou1ABvWpQcVUYPo6n5QSNq8U4R0xRWeiknzCC0=;
	b=5T+PQqKX5P9PIBKyFzSf/Ix47IFuZHnO28BpHQqzn6ySZGal6AAN8W9DKtSEy7NFCuL5
	 9REayomwSOS5tCgV6B5CYmq3c844xZXSBpPngIj1QQtW6bwAAXACKbJO9EQZVs8lGut8E
	 wbJBOIhJpkQRwmz00m3jNnSnoJfrm1nu9RCdN+pkMT9UWJdL0jiedZ0v4Is85qpHBmTBs
	 efvKV3KWGNRMtNxzXu4fYx/OITxcaUFLm7H6HzABQBRmCTK8wsyrVdLWqaRru/dJKvEfa
	 fPtsIWuju80TK8UuZ6EYH2C7lJG3yjdWfcCU8+pk2Vw25U2OlibkbVzbsGWWWel1KMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lP3OAusZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 130AF606A31A;
	Fri, 11 Dec 2026 15:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lP3OAusZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CFFA1F01562;
	Fri, 11 Dec 2026 15:27:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797002856;
	bh=1Cc0eou1ABvWpQcVUYPo6n5QSNq8U4R0xRWeiknzCC0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lP3OAusZB3ICUhULtlq8WYkzXPWuawL+Xn4TWszleFywsw68r36OVcOlen4xgR1uo
	 QDbdrgc1o/ua7wO+vQndyFQCYjczZId8Cdo2uvXdehCN2M2y2YqIwkYQn4GrBjJWMY
	 2MB1+0YSKBPVR7AAGjtWfEx0OLkvoUrOHJckYLLfLBWY1qfsX6o7OEVuHA6iq2s/0o
	 KiHWTqc602E33V0WkH6pn1OSA6SBDmeaUhSVVj4kmp8wJ3PvDKkF6GwuvVn4qRWigt
	 qO3wHq2x1unmSW5NdDsFhqTy4IwA+zjrlyJFE9jOb9/J4cwP88krkcViqt0VdzXOUF
	 oATBFjQ1/63ug==
Message-ID: <sashiko-outbox-263815@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ARM: dts: imx6ul-var-som: Encode Micrel RMII clock
 select as <1>
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabio Estevam" <festevam@gmail.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261211151831.898287-1-festevam@gmail.com>
References: <20261211151831.898287-1-festevam@gmail.com>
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
Date: Fri, 11 Dec 2026 15:27:36 +0000

Thank you for your contribution! Sashiko AI review found no new issues
in this patch, but noticed 1 related pre-existing issue it does not
introduce:
- [Critical] ARM: dts: imx: clock collision on ENET1_TX_CLK due to
  missing assigned-clocks [1]
--

commit a975e1d78357b243296e73c26897ee3980f57e5e
Author: Fabio Estevam <festevam@gmail.com>

ARM: dts: imx6ul-var-som: Encode Micrel RMII clock select as <1>

This commit changes micrel,rmii-reference-clock-select-25-mhz from a bare
boolean property to <1> in the Variscite i.MX6UL ENET1 and ENET2 device
tree includes to match the Micrel binding.

> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi b/arch/a=
rm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
> index 6b1e34347bec7..083a13a191801 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
> @@ -39,6 +39,6 @@ ethphy0: ethernet-phy@1 {
>  		reset-gpios =3D <&gpio5 0 GPIO_ACTIVE_LOW>;
>  		reset-assert-us =3D <100000>;
>  		micrel,led-mode =3D <1>;
> -		micrel,rmii-reference-clock-select-25-mhz;
> +		micrel,rmii-reference-clock-select-25-mhz =3D <1>;
>  	};
>  };

[Severity: Critical]
This problem wasn't introduced by this patch, but doesn't the missing
assigned-clocks override on &clks cause a clock collision on ENET1_TX_CLK
[1]?

In drivers/clk/imx/clk-imx6ul.c, imx6ul_clocks_init() sets
IMX6UL_CLK_ENET1_REF_SEL to IMX6UL_CLK_ENET1_REF_125M, which sets
IMX6UL_GPR1_ENET1_TX_CLK_DIR and configures ENET1_TX_CLK as an output.

Because &clks in arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
does not reparent IMX6UL_CLK_ENET1_REF_SEL to enet1_ref_pad, both the
MAC and the Micrel PHY drive the 50MHz RMII reference clock at once.

This electrical contention corrupts the RMII clock, breaking Ethernet
and risking damage to the output drivers on both chips.  Adding
assigned-clocks and assigned-clock-parents to select enet1_ref_pad
would configure ENET1_TX_CLK as an input.

[1] https://sashiko.dev/#/bug/linux-1865165d-e640-4ab6-998f-b9b2a413a19c

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211151831.8982=
87-1-festevam@gmail.com?part=3D1
