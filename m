Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679795;
	b=1oS4g+YroKecSNi5+Z4FV5xZxHyLJG6pIy8m5xKVXe0wtobdCthYEpoAUKJN2S4lx6fo
	 TbZMSbGwt0v+JipUtTAbC8tlUTbmKsENj3hzFLLPx14F5GGrK4sZz7//8+/mf7RazPXX/
	 fpzKHKrhWpwhE2mTn7PawkDE/EQl7hWrVm4tvOLK3osJs9V9cW/K69qGS5gnvb4tLFqSm
	 xl7Deq+SkBO/TTw0BLKjveFWgw4EUJJROdN+IERb+iY7X+GcwpLfU8EHr9X/lI6bLxyZg
	 K7lV9M9Mpni/uxJrMgc9epe3ZkxXfgQUVY/lVKI6m6LU0AJ6LJEOSRC7Uzv0goAKsGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679795;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=A4h7cdzsaFjilV2GUESDAo+qM8f2O1LNrJ7JpRb0ciI=;
	b=N/ne9oaEim2FqVI9jmzX2U6TK9wlcM2keNHZrufpBu0o6BthIlbCmAUxX/RU2Q3rHwyv
	 7gU9Ag07iGsslKO/B4rh3g/8xPRxPJgkX8K1yz9d1/ElD1KFSKOEd+fbMfLnd3oDb5G4n
	 bZ6EFkoROp5wZcsabuvm9fTdoK4lkK8Ez/V+y7zMgbOwwTeIkqcgMzakp01bEtFLCpczf
	 a5kfMcXi/aybUyE76fDGVyY4ofHyDNcZu6lixUpnoJr1M9mSVwHgR9Exvre+I3qlZOeMc
	 yd/xcz5GehWYr39NJI2YSALBF4GD2pdkG0C8gsrQD8JqOPLBHNhzheqJjqFAl3ln7Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XuIxDShM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2ABF606A32F;
	Mon,  7 Dec 2026 21:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XuIxDShM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E85C1F00936;
	Mon,  7 Dec 2026 21:43:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679794;
	bh=A4h7cdzsaFjilV2GUESDAo+qM8f2O1LNrJ7JpRb0ciI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XuIxDShM/fWGd1t0eoW8e/lbdlF+UBo1xXdibwPJGjRxpeZoe1qdNCYgs/k34AUWY
	 fN5Zb+vEpG5CbW6Z0F4Hc8g9i0qffQpYbs8Vu0iTOl4oPh1LNb7ZvAA/GrlIzTZopc
	 UMTOmIalRE8lbwqkJZ/WJZtKK1CwkOcVIYQTeeKf0wCYOpliZbgDYhoJQxRNRABa0+
	 VEiTbWm1KIj6W4qdVWtLB2tnmrQoeoJnI8u3ibV0aEndz4bOIvgIsLI30KKgfwi3jc
	 7XVSv/jbV/P4wux8o5rKJ5Evv2Gj+Y6RJHEHK5AXunH7P4gBFmM6Kqu7M+9bDKQEuR
	 VZzu3u0WnGzig==
Message-ID: <sashiko-outbox-255198@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 12/13] ARM: dts: imx6ull: Add Variscite i.MX6ULL
 board variants
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefano Radaelli" <stefano.radaelli21@gmail.com>, devicetree@vger.kernel.org, imx@lists.linux.dev
Cc: robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <5e08dfa3fd48a9d85ff8030cab2d6b67325b113a.1796660600.git.stefano.r@variscite.com>
References: <cover.1796660600.git.stefano.r@variscite.com>
 <5e08dfa3fd48a9d85ff8030cab2d6b67325b113a.1796660600.git.stefano.r@variscite.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:43:13 +0000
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
- [High] ARM: dts: imx6ull: inverted TPM reset-gpios polarity on
  Symphony carrier
- [Low] ARM: dts: imx6ull: duplicate Symphony peripheral nodes across
  6UL/6ULL dtsi
--

commit 3c8d0d1005af5a57dd3436e1a76b191abb28ffe1
Author: Stefano Radaelli <stefano.r@variscite.com>

ARM: dts: imx6ull: Add Variscite i.MX6ULL board variants

This commit adds the i.MX6ULL Symphony carrier board dtsi and twenty-nine
board dts configurations for VAR-SOM-6UL and DART-6UL, along with their
Makefile targets.

> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-symphony-board.dts=
i b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-symphony-board.dtsi
> new file mode 100644
> index 0000000000000..6e6f0c3e71402
> --- /dev/null
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-symphony-board.dtsi
> @@ -0,0 +1,96 @@

[ ... ]

> +&ecspi4 {
> +	#address-cells =3D <1>;
> +	#size-cells =3D <0>;
> +	pinctrl-names =3D "default";
> +	pinctrl-0 =3D <&pinctrl_ecspi4 &pinctrl_ecspi4_cs>;
> +	cs-gpios =3D <&gpio2 15 GPIO_ACTIVE_LOW>;
> +	status =3D "okay";
> +};

[Severity: Low]
Can &ecspi4, &i2c3 (with its child devices), &i2c4, and &uart7 be factored
into a shared i.MX6UL/i.MX6ULL Symphony dtsi instead of duplicating them
from imx6ul-var-som-symphony-board.dtsi?

The only difference between the two files is the pinctrl_extcon node under
&iomuxc_snvs versus &iomuxc.  Keeping these four nodes in a shared 6UL/6ULL
include (separate from the 6ULZ-compatible base file, since imx6ulz.dtsi
deletes them) would avoid maintaining two identical copies of the carrier
peripherals.

[ ... ]

> +	/* TPM */
> +	st33ktpm2xi2c: tpm@2e {
> +		compatible =3D "st,st33ktpm2xi2c", "tcg,tpm-tis-i2c";
> +		reg =3D <0x2e>;
> +		reset-gpios =3D <&pcal6408 4 GPIO_ACTIVE_HIGH>;
> +	};

[Severity: High]
Should reset-gpios for st33ktpm2xi2c use GPIO_ACTIVE_LOW instead of
GPIO_ACTIVE_HIGH?

During probe, tpm_tis_i2c_probe() calls reset_control_deassert(), which sets
the GPIO logical value to 0 in reset_gpio_deassert().  With GPIO_ACTIVE_HIG=
H,
that drives PCAL6408 pin 4 physically low and holds the active-low TPM reset
asserted, breaking TPM I2C probe on all i.MX6ULL Symphony boards.

Other in-tree Variscite Symphony boards such as imx93-var-som-symphony.dts
declare PCAL6408 pin 4 as GPIO_ACTIVE_LOW for this TPM, and
imx91-var-som-symphony.dts drives it output-high to release reset.  The
sibling imx6ul-var-som-symphony-board.dtsi has the same inverted polarity.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796660600.gi=
t.stefano.r@variscite.com?part=3D12
