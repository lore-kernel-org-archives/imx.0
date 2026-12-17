Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512262;
	b=uQIDolhhP/Lz1okmO+tZdhAFvf6XRj0ZQOHq19L4s2+8dxmLUX5LVEASPQfFNMFcHYhC
	 l0rj57AD3dx9uO+79yVAxlUpAi2+FVH2dF66nojFwnhnLann7BwARJzKl8+ur8V48k0vd
	 TgXCHJ/UNrH/lgu4FpYj/6rHOSgCepdQ+Nn0H2PPwKTo3lh1AYtq7tctinDot2kUpQsJt
	 +ltHL5tnKcW98X7yog0+kvMBheIxr12BoAQq558xPOhsf8kBY8q4JcyfcEq3sra1XL8np
	 4KHLwjsvLrNhjP7qJCNDGVlVvWnSm/Sj57KMWYhOOfgOus8tmDjGAypk7TrgJdtGQqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512262;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=unBBv+cgX9ZwKIF/gQBahvVuaGGqCm9uazLpq6djDZU=;
	b=4x8oqLrvpYv46IlVozthApykRD4htKkbqgDIKCpmWQJQzoj9VSGQIeY8BHZMXPZSA3QJ
	 0KPB7a3vGh+NegEUQvoa0vO7b5I9Gad3eGVir5atytWvuQVr/ApPKF0uOi4JNAnQBxiVv
	 thEDN9xBqjV3tpCN3eh+GPETtODXeH5VPnmiQDnW32rtfUompcQQ0rPmO6hCtsicXTG26
	 v3txupurF+unH2whseI3/I137sN/qWCtGAmQ9McRR8Yxkiu8faqfD09TH5cq1uat/bnaD
	 yfgpIwhFZzWARpomL6qQZBkp0N6sYwG6BiZLcLgjOYbN2PQhnxncbp/X/5Qwo1QPY6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OAFxGVax;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92311606A31D;
	Thu, 17 Dec 2026 12:57:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OAFxGVax
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A03081F01568;
	Thu, 17 Dec 2026 12:57:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512262;
	bh=unBBv+cgX9ZwKIF/gQBahvVuaGGqCm9uazLpq6djDZU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OAFxGVaxc2EXbowZrk5ihkCeyX5XtxM38XpPSHEHAaGu0p2/2G6qv0pde0jKcdaij
	 Ggc1gTJDQ4emxvPUtwzJ+9QcXSZJPlcjRpU4gpbkn130n5Ztgsn2DJxQyB0zbH8K2i
	 WsT/GL0VvCZ8H2z1B/zcFKjkS8SLpF1TAp2FimXhBmcBhB1ZtPufmIXVxCJIYQIpTd
	 w17GnOSQDrrS9txF64hgpL0FrezY3SKJqHBeET7UzCiL90a898F24EcD4U1Tl/6KvW
	 QdAmg6k3kBWi5faXsxGn87xZA9qtqfz06OgFTfkpJGSFci0cqPaB0uY/bjt3ErpxIL
	 6Y9G/gqcI+C0w==
Message-ID: <sashiko-outbox-275279@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 07/19] ARM: dts: imx6ul: Make eMMC optional on
 VAR-SOM-6UL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefano Radaelli" <stefano.radaelli21@gmail.com>, devicetree@vger.kernel.org, imx@lists.linux.dev
Cc: robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <8916273d1b401b12aeaa7c9fb1753589bd18bf36.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
 <8916273d1b401b12aeaa7c9fb1753589bd18bf36.1797508448.git.stefano.r@variscite.com>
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
Date: Thu, 17 Dec 2026 12:57:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ARM: dts: imx6ul: reg_sd1_vmmc not linked to usdhc1 via
  vmmc-supply
--

commit d8fa60056867dd053dfa86b80d349d54cf65b148
Author: Stefano Radaelli <stefano.r@variscite.com>

ARM: dts: imx6ul: Make eMMC optional on VAR-SOM-6UL

This commit moves USDHC2 and its pinctrl groups from
imx6ul-var-som-common.dtsi into a new imx6ul-imx6ull-var-emmc.dtsi included
by the four Concerto boards, and adds a fixed 3.3 V regulator node to
imx6ul-var-som-sd.dtsi.

> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-sd.dtsi b/arch/arm/=
boot/dts/nxp/imx/imx6ul-var-som-sd.dtsi
> index 0e6d9b945eb4a..bef0a60abfa94 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-sd.dtsi
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-sd.dtsi
> @@ -4,8 +4,18 @@
>   *
>   * Copyright 2019-2024 Variscite Ltd.
>   * Copyright 2026 Dimonoff
> + * Copyright (C) 2026 Variscite Ltd.
>   */
> =20
> +/ {
> +	reg_sd1_vmmc: regulator-sd1-vmmc {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "VSD_3V3";
> +		regulator-min-microvolt =3D <3300000>;
> +		regulator-max-microvolt =3D <3300000>;
> +	};
> +};
> +
>  &iomuxc {
>  	pinctrl_usdhc1_gpio: usdhc1-gpiogrp {
>  		fsl,pins =3D <

[Severity: Medium]
Should &usdhc1 in imx6ul-var-som-sd.dtsi reference reg_sd1_vmmc via
vmmc-supply?

Nothing in the devicetree references reg_sd1_vmmc on the microSD boards, so
mmc_regulator_get_supply() never acquires it or derives mmc->ocr_avail from
it, leaving VSD_3V3 as an unused regulator device.  For comparison,
imx6ul-var-som-wifi.dtsi wires vmmc-supply =3D <&reg_sd1_vmmc>; on &usdhc1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797508448.gi=
t.stefano.r@variscite.com?part=3D7
