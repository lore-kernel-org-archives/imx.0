Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512384;
	b=vvI9RWAidXIAGSf3AKM9SLRSGBnLXK1MpZqdivZESJ7avNVXKDhtQTCQlX5L6ztI5ED3
	 fTwQdGHLm8lT89Zncp92N7IMvoc8E6lOv8hNQXN/fe+P3Pd9ZP0ef1+omvereFqQ091US
	 T0g9c7vjYBolR1zhfzQdb6To85uu55i7JW/SOwegajXVHulgBj8fIJllT41gwSvbC4UuI
	 ZUEokM+BwQn/RwY/mwo5tBuMWfvEvliV2KcxijAEO5kvhD1KOw9nr7tR3TOgkuAkv9aUf
	 Schf9vic1JrHyT8CgU7zHbpiLnHksCpCUxpkz0LvW088GQwnxZ6G7XnnX+6lza5No7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512384;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uiFbpTxdqRkyvSqI+4minMEbs3MuD9QqYQ5OLDyDWMs=;
	b=lvbjVaZZDPnOpBC9WFJXHq8/OKWLHFymDhYa5caSz0vWi16T31wIMWUoYtqDOoIv2Y9E
	 1Mc9VswlLkZ3qF3CgwDxYqslkGsWj1LYs5qDXryLjUP9xsKlKyFWHcOQ0fPc9NAki2dEw
	 wgZhtDPU0LwM1zG3kMZnEJq2dih2vL5Y1NrDpczMZfuSkuCIbACX0Xtd9IR11/XV0T+p/
	 ZmzYuCivP8eGGmAKZlT5TcEYNqrNIh8pgWwXyORmpXm4LUdzUi72VtqcpDRXWxV1KjiD0
	 +GD9TzTI4N6uVUhINweyaDlG1mW0mCR7bKKLwxLmAEQSV1NS54VA4PFpfn4kOTBsGTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jv+B8JbM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29669606A31D;
	Thu, 17 Dec 2026 12:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jv+B8JbM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 756831F00936;
	Thu, 17 Dec 2026 12:59:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512383;
	bh=uiFbpTxdqRkyvSqI+4minMEbs3MuD9QqYQ5OLDyDWMs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jv+B8JbMfyd2AIa1v5WoLcXEYMEMtPqRhrsLeoDymHY8xwmGLzsm8938+duYtTl7c
	 flzPI6+c2kUzB1O5SNZdlXWBRERVB3VwZdE8pT4Aq4a9Rv9SXLlTThz+JGarJe/8p5
	 hlwiN9KsUk5qMApBoog5hUmeuyTU24qG8lnrp8LTS7xfaRxFII2ed5SfIvWXfdF2bK
	 zREeBVnys/rz+oPkc+yhCO0SqatQDQ+meNhJuACNEaZCS785vV/iVLv4QmCYdh6JKy
	 sdhm7WC2/sCuKEGm/Ztugp0b/RMIBtNQe+/US6WC+xVDsgfe+NnlPjoBGwp17v2vcj
	 LNRiX7BBWedxQ==
Message-ID: <sashiko-outbox-275281@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 12/19] ARM: dts: imx6ul: Enable ADC1 on VAR-SOM-6UL
 and DART-6UL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefano Radaelli" <stefano.radaelli21@gmail.com>, devicetree@vger.kernel.org, imx@lists.linux.dev
Cc: robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <a2891e1a47235e25dbe7331580a5c799e8098df7.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
 <a2891e1a47235e25dbe7331580a5c799e8098df7.1797508448.git.stefano.r@variscite.com>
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
Date: Thu, 17 Dec 2026 12:59:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ARM: dts: imx6ul: duplicate fixed 3.3V regulator
  touch_3v3_regulator
--

commit f4eb85f347fb87c3f836f18020c38c8d31386f36
Author: Stefano Radaelli <stefano.r@variscite.com>

ARM: dts: imx6ul: Enable ADC1 on VAR-SOM-6UL and DART-6UL

This patch adds a fixed 3.3 V touch_3v3_regulator node to the shared
DART-6UL and VAR-SOM-6UL dtsi files and enables adc1 using it as
vref-supply on the i.MX6UL and i.MX6ULL variants.

> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi b/arc=
h/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi
> index 415154c8e19d1..e4c3ffff81767 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi
> @@ -27,6 +27,14 @@ reg_gpio_dvfs: regulator-gpio-dvfs {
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
>  &fec1 {

[Severity: Low]
Can adc1 reuse the existing reg_3p3v regulator instead of adding
touch_3v3_regulator here and in imx6ul-var-som-common.dtsi?

Both shared dtsi files already define reg_3p3v as a fixed 3.3 V always-on
regulator, so touch_3v3_regulator registers a duplicate device on i.MX6UL
and i.MX6ULL boards.

Because imx6ulz-var-dart.dtsi includes this file while imx6ulz.dtsi deletes
&adc1, it also leaves an unused always-on regulator on i.MX6ULZ boards.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797508448.gi=
t.stefano.r@variscite.com?part=3D12
