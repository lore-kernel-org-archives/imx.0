Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673788;
	b=L8bMkz5QZkyUX67SkiaNzCDfkBHn9CUIvffLWevPPcfJ2nduFo2nhUivQyPVLS8cS9zq
	 Qj3DZQOB0m/IBSrZCKt140+d/KW6qkI+BHC05rRXC2xF9B2GvA7WWShazzXudD6yG75z/
	 245cRn6O7KuXQ1Z4IDoLYlOX6sudXaro+plF46NHwSIDTJqcEaPd79o1AVvuqt7pPTwbw
	 OJw5kz06XFiX7DSO7FEeOPo6pGkKMcYg2/urrWuEEqrBOXmQMIQhZ+K3j4WYCDuavUDQ9
	 l4SoF6EZt+jqLgHvWVVswtOjS4l0tlSQcMQKXieK6QaKcKNXLx8KnMfOhchGtFfkD2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673788;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=+C/GjCewLVRiJXywIf/AN98yELs4OB+J4PJbjJIPm50=;
	b=X8QsMoMrRLx2iYH+/6N4KOYrJLAxNlM4cRmtqtaHrGWDBtrdq44A4QN1vbLv6+vXUaL7
	 xZVnrdHBTkGERTstTUZ6Ybt19jKIAA2o+V/Pxq1rkBEFd/KaA5PvVD6eLlmni1CMpQZn9
	 Ya8zKCzULjINaYzInoxyVVUO9NRszfxgTVd2mZerHPzw9rN59yHVi66sMJ+fKD9JZw4Qi
	 LlLLPDv+ImQCVBAchtVpKnIYZJFbg9il8tihERUj28NPzvghHzBChuNTtdMBrCNd7mU0W
	 j+ynK4HQt+7uH8uxBzonhzMZ/lCWUD3mgvgEqF8vGQx/3A9c3mxpHRmYV+SzWutuQJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TBxJNPGZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 378BA606A31C;
	Mon,  7 Dec 2026 20:03:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TBxJNPGZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5AE61F00936;
	Mon,  7 Dec 2026 20:03:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796673788;
	bh=+C/GjCewLVRiJXywIf/AN98yELs4OB+J4PJbjJIPm50=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TBxJNPGZ3oHCmJuYdgOstdGDeQPte3ICgal2bDZH7HNizlwGSKWQq7a2wNrtWnz8H
	 nUeOepEAonZSxm0PFE/X9jlAccJojiXm1He8sHKYJi2BNGn04hQ8WURa6M2H9LDK9m
	 FG6R1jYukyo5krBa/KHefTzpekN/D42rggG9BlAf4B1x6CfGbL8G8NS/n1m9XP/vWp
	 KDss2luh1OmuDyWpQ6/AyfPwXsgc3XCnQzibXzESch9IhSiK8kQquTsZ518HWAH4ol
	 J7uaYdv17/FCMTHCpYisoQXqiYWYinU3kWPHGZ03e50V191qzhNTXUWxfoGtLYBPvp
	 duEO0ZsCyoAxw==
Message-ID: <sashiko-outbox-254964@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 05/13] ARM: dts: imx6ul: Add Variscite storage and
 wireless options
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefano Radaelli" <stefano.radaelli21@gmail.com>, devicetree@vger.kernel.org, imx@lists.linux.dev
Cc: robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <27196af3d257b13f19d85c4b84dc14005f65bf20.1796660600.git.stefano.r@variscite.com>
References: <cover.1796660600.git.stefano.r@variscite.com>
 <27196af3d257b13f19d85c4b84dc14005f65bf20.1796660600.git.stefano.r@variscite.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:03:03 +0000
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
- [Medium] ARM: dts: imx6ul: missing vmmc-supply for reg_sd1_vmmc on
  usdhc1
- [Medium] ARM: dts: imx6ul: iw61x wifi dtsi disables tsc without pin
  conflict
--

commit fe75514f979c0c9e18db18c40d701ff043e448ef
Author: Stefano Radaelli <stefano.r@variscite.com>

ARM: dts: imx6ul: Add Variscite storage and wireless options

This commit extracts eMMC support from imx6ul-var-som-common.dtsi into
imx6ul-imx6ull-var-emmc.dtsi, adds shared NAND and IW61x Wi-Fi/Bluetooth
DTSI files, adds a fixed 3.3 V regulator to imx6ul-var-som-sd.dtsi, and
renames the Broadcom Wi-Fi DTSI.

[ ... ]

> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-wifi-iw61x.dtsi=
 b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-wifi-iw61x.dtsi
> new file mode 100644
> index 0000000000000..d2f116bc8d70f
> --- /dev/null
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-wifi-iw61x.dtsi

[ ... ]

> +&tsc {
> +	status =3D "disabled";
> +};

[Severity: Medium]
Why does imx6ul-imx6ull-var-wifi-iw61x.dtsi disable tsc?

In imx6ul-var-som-wifi-brcm.dtsi, tsc is disabled because pinctrl_32k_clk
muxes GPIO1_IO03 for the 32 kHz clock, conflicting with tsc xnur-gpios.
This file does not reference pinctrl_32k_clk or any GPIO1_IO01..04 pad.

If IW61x does not share a touchscreen pin, this needlessly disables
touchscreen support on DART-6UL IW61x boards; if it does, the conflicting
pinctrl or a comment explaining the conflict is missing.

[ ... ]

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

[Severity: Medium]
Should &usdhc1 in this file reference reg_sd1_vmmc via vmmc-supply?

Nothing in imx6ul-var-som-sd.dtsi or the board files that include it binds
reg_sd1_vmmc to &usdhc1, unlike the Broadcom and IW61x Wi-Fi DTSIs.  As a
result, reg_sd1_vmmc has no consumers and usdhc1 on SD-card boards still
lacks a vmmc-supply regulator.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796660600.gi=
t.stefano.r@variscite.com?part=3D5
