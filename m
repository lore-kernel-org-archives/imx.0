Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679139;
	b=pb/PxBGiFWg4Q0Th4JKWWSIRGBnAy1HDChGdJt5o7/kEmRJSVxqwfWdGK9Cx4uYujwYG
	 Geo/zRftARRTOEK/LL5arCxQ7s4E/UCNZL2G/f/degs+YRF649VwDvWKfcRjtMyQSZNff
	 qOWniBeeYLoqcOeM6+pNkMUcP6hAp2jXdebzUpUpK31kyRKxPGyR1Cog//MRPYl6Xj5Sy
	 bO3YnBal9LHbPDb/tlga/Rjh4VPTTaL5RJ2f+Cb8KPf7O7piUYIqKYmSo+/+gf4ayo3pU
	 3mv+X89zssuwOu05LToq+edcaZUigpuloaoyOOt3XUpLN+TV9yNed1JgH3flina9+EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679139;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=WmGkjuSqkjPCx3oyytXNL/h44QC1ljypaPjM0m0fAq8=;
	b=YsugZJH82gLm05VUE04461EjgpwaXT2VhLtokF+v6cnMNQTmSpxBFWwppbcGcKxx/bar
	 dnADUutB0dtEY60gILWLytzAOApD4u3BcUcuFAmywfw7WvYShk8l6LBPDqcEc2hx7noZP
	 1WbxeMhQAvI2t3/yA0mnuWW6hq8obwgAz7o/JhqybRfjhjGFOtjt3JnQjaTXtWjufQaPW
	 Yeog5CXAO3xcRBfK4LyJsTGrJV1nM4/pDwihZl1HJfDyUmL73O2e+kDUlN2fwon9I4wKF
	 8HK1q4yv8FEnFz51YCgreah6ZnZldZzMMMK8ihUYsbdfHciKr86rYMga5yJXzahRofA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fjqhGXEb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F2C7606A32F;
	Mon,  7 Dec 2026 21:32:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fjqhGXEb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B686E1F0093B;
	Mon,  7 Dec 2026 21:32:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679139;
	bh=WmGkjuSqkjPCx3oyytXNL/h44QC1ljypaPjM0m0fAq8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fjqhGXEbC8/1zWrWqEKKklwcr4ROb8s21gIBKumHNMK3j/JSiBD5TnCISsj9EnoQa
	 ktw9u9tqhTUDsFNFH1r9QnGpPP8W7gkhGB/i+P6+ebk/wac2y/bDdIpyfowbqoDFp3
	 f/S9VocA91HePdNmjohWrNMbrFbDxxdxeWa1Nnb5w9ZOiMiEb+QLBYaIGSO62DFYoA
	 /UbS0djlxWO0IPeVC9bKlxmQHRIECE/+VfhqDUH//J3uHkQySSrYqLot5/segaOBHv
	 hsdN6EkIq1wOBY6wGR3iKdviFXtRgGezNIUBCSDWYZ2+1DlzH3aQwLQtNGrG5utxVc
	 Re36/M1h1xn3Q==
Message-ID: <sashiko-outbox-255171@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 11/13] ARM: dts: imx6ul: Add Variscite i.MX6UL board
 variants
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefano Radaelli" <stefano.radaelli21@gmail.com>, devicetree@vger.kernel.org, imx@lists.linux.dev
Cc: robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <ce7f3095aa9884cbd2970df3cc8e14c297259515.1796660600.git.stefano.r@variscite.com>
References: <cover.1796660600.git.stefano.r@variscite.com>
 <ce7f3095aa9884cbd2970df3cc8e14c297259515.1796660600.git.stefano.r@variscite.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:32:18 +0000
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
- [High] ARM: dts: imx6ul: inverted TPM reset-gpios polarity on Symphony
  board
--

commit f18e3a619da5217477d79f593d4e3bc79c863b77
Author: Stefano Radaelli <stefano.r@variscite.com>

ARM: dts: imx6ul: Add Variscite i.MX6UL board variants

This commit adds the shared Symphony carrier board dtsi files and
twenty-nine i.MX6UL board configurations for VAR-SOM-6UL and DART-6UL,
along with their Makefile entries.

> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-symphony-board.dtsi=
 b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-symphony-board.dtsi
> new file mode 100644
> index 0000000000000..04868ef8a4259
> --- /dev/null
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-symphony-board.dtsi
> @@ -0,0 +1,96 @@

[ ... ]

> +&i2c3 {

[ ... ]

> +	/* TPM */
> +	st33ktpm2xi2c: tpm@2e {
> +		compatible =3D "st,st33ktpm2xi2c", "tcg,tpm-tis-i2c";
> +		reg =3D <0x2e>;
> +		reset-gpios =3D <&pcal6408 4 GPIO_ACTIVE_HIGH>;
> +	};

[Severity: High]
Should reset-gpios use GPIO_ACTIVE_LOW here instead of GPIO_ACTIVE_HIGH?

When CONFIG_RESET_GPIO is enabled, tpm_tis_i2c_probe() calls
reset_control_deassert(), which drives logical 0 through
reset_gpio_deassert().  With GPIO_ACTIVE_HIGH, PCAL6408 pin 4 is driven
physically low.

Other Symphony DTS files (such as imx8mp-var-som-symphony.dts) configure
PCAL6408 pin 4 as GPIO_ACTIVE_LOW for the ST33KTPM2XI2C reset line.
Driving it low holds the TPM in reset and breaks tpm_tis_i2c_probe() on
the i.MX6UL Symphony boards.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796660600.gi=
t.stefano.r@variscite.com?part=3D11
