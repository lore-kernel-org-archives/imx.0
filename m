Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303915;
	b=1yCT3BY5MOnW/4PPShmwXbu2HlwattgU3gRKgvYGHraGN6lqw3hm8iRXC4V4M6ygAnd8
	 F+aDiBt31cM15wZuibLkCL76ToW2566+ro0ErAfelJo0avOD7aafEi7aiWSElsZbe7dxR
	 ZH+aA5WwMbuy70NeSxt7+26z7F5XpSiOfceiRVJet/JW8cd2TKiosjmS9WP+CNNvQUweZ
	 o6o20/0ORDmLZ5OCnGNdq1QVkpOCFrBGYLDL09rL04Z1bsYyqPZ89eeNU+we0NvsWyR73
	 8CSOOYYBaecfjtyYnL7ArskEw+47nTND3QjgU7PWrBfKaLFhZtrpOgXBvFWn/BdIqLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303915;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ujPYV4CIw08KbuqPUOrm+tspS1JBESvOhny66MW1IDY=;
	b=crp8RGFER4h5553Qq64QzFbB6OXJaimBfMgNa0JaEvJPqSPik2fUwOR0ydemM6JuOLU4
	 StXV4oXhHd9XgnZ+BD3IOWT4PxYEg7wBwJpjnyqcNbxTkOpmjyPpGCd5MouY1/VEt8c46
	 +QKOSYWBICtmA4GQwD0EQ6jasX6EGPzBMJTOvVk5w2MGkGqVakkZYLkC0sDS1FfIATynZ
	 xYibIALcnOHzb/iRwRkubIoUMj2PwOxtpZWnGG0QQR0z3E/sgb5dNjeJtTZh2bXMkKsgi
	 f0+LD0njXcNGnQNY3XkaD3dNXM+hYLG0xpTRZTK0VbycVp24M1cAX8mdvNhQIhZWXrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3AVZuoe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 647E4606A322;
	Thu,  3 Dec 2026 13:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3AVZuoe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0167F1F00893;
	Thu,  3 Dec 2026 13:18:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796303915;
	bh=ujPYV4CIw08KbuqPUOrm+tspS1JBESvOhny66MW1IDY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j3AVZuoef5pIkgzTOCfsxcJr9WhtyDArPlHtMtSwfNdPhLhyCtdEZjeW8BAI8zsdh
	 RL7Rt3lVbLn9DsbK2OEluPCS5Ez711y19/38MRvPj4eySXqlaWgaJXKmfsBhPqJwCx
	 SJ0OqAoruKABF91cvpYJcZP/P5OKG2QWV35kuSRdJW4BCAyFJyxgyHf/CvNyqJoT5q
	 H0kYpVSN/P/YWyltQu7w2nxQzWu59UMSj6KjmH4m4UzmL8aYhdFVmuLubbR6drsj0p
	 o2yttCdcaVaQAbe7uzN+bsIxY8tKnswuMkaoKjpDjKcKV9bb9kp2HgpSPKAIB54hg9
	 rVTGYx1+0ImiA==
Message-ID: <sashiko-outbox-247841@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: imx8mm-phyboard-polis-rdk: Keep WLAN
 powered in suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrej Picej" <andrej.picej@norik.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261203130049.2041041-1-andrej.picej@norik.com>
References: <20261203130049.2041041-1-andrej.picej@norik.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 13:18:34 +0000
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: usdhc1 keep-power-in-suspend conflicts with
  reg_nvcc_sd1 off
--

commit a1cd3759ba1984cab2e31a4a69fc9fbe91d3b37c
Author: Andrej Picej <andrej.picej@norik.com>

arm64: dts: imx8mm-phyboard-polis-rdk: Keep WLAN powered in suspend

This commit adds keep-power-in-suspend to the usdhc1 node so the WLAN card
is kept powered across suspend.

> diff --git a/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts =
b/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
> index 6043e7d163069..e3e99485fae3e 100644
> --- a/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
> +++ b/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
> @@ -304,6 +304,7 @@ &usdhc1 {
>  	assigned-clocks =3D <&clk IMX8MM_CLK_USDHC1>;
>  	assigned-clock-rates =3D <200000000>;
>  	bus-width =3D <4>;
> +	keep-power-in-suspend;
>  	mmc-pwrseq =3D <&usdhc1_pwrseq>;
>  	non-removable;
>  	no-1-8-v;

[Severity: Medium]
Does keep-power-in-suspend on usdhc1 conflict with reg_nvcc_sd1 being turned
off during suspend-to-RAM?

imx8mm-phycore-som.dtsi configures reg_nvcc_sd1 (ldo1) with
regulator-off-in-suspend under regulator-state-mem, and this board file does
not override it.  During suspend-to-RAM, regulator_suspend() calls
pf8x00_suspend_disable() and powers down the NVCC_SD1 I/O rail.

Both the usdhc1 SDIO pins (pinctrl_usdhc1) and the usdhc1_pwrseq reset GPIO
(SD1_DATA5 in pinctrl_wlan) sit in the NVCC_SD1 bank.  Dropping NVCC_SD1
either resets the WLAN card, causing -110 on resume when reinitialization is
skipped, or leaves 3.3V SDIO pins driving unpowered SoC pads.

Should reg_nvcc_sd1 be overridden with regulator-on-in-suspend here, or
should usdhc1 set cap-power-off-card so brcmfmac powers the card off via
usdhc1_pwrseq instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203130049.2041=
041-1-andrej.picej@norik.com?part=3D1
