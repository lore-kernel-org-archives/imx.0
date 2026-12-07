Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676050;
	b=sA6SAOpsqtLhzBXFgFbfkn4HynMMd1BKmZmLao3fHgv+9l7kkIUSlK72YdRIpLARBrjh
	 kmRUn1kj32QXAR1AD/CcPhcZJbK4dySI9DB5IMQf+yVIz+anFffjuZNVLkOKxIcdP2NE0
	 5lOhh+KK/OVMdheTiI+IA2z7ZqfhpnTKBZ+z89Eurow5nx/fNeHt8GMFSQILKbFn9AEmd
	 9/eM6HD1ApRK433yuRia9QJLK0SDZaHLIbEOWimat0mFChXEsR2Dt/ihumo+3K+orjZp+
	 2adYYOAwzY3w0O4sJ+kr4Xpzj4Kb6zThNJC/e+OhRZBHe8hA5EIBNbdg1mK65UBQ97w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676050;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=MCxAW8qi2uBjUJdcsSNc9P1wd9KTI0aHPV+Zei1i3Yk=;
	b=qYiA6FO27EZjcpAYvpilOLDf//sgUzc+E5OHwVMjsBazYHy2h7lbeY3ClXID5cXAZzEM
	 n7+fGsel1qbPM38yG2hpkc4piYYo3vFN3E0yQ1sFOEFTgDlYihb249XEVLyyTtglUcCwE
	 CISPYFYH2ugG75z6v9OXGKlUS8dt0XDTmpYsyt2X5nJTW9mHGFk+EfbGA1mFNE+Wu/NEY
	 r4mC0ZnkRCOLV9HrtuGNXSl1cROss3VSbYHWb/kCD/Vk28TUrx9b/BCPOdfHpwxFugoRR
	 FBgFwc9lklEVplyPLcwKPgLPqRcIytB1n/plxFg1xWLRhpeL2UlMh9mPgsVuWoVnq8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tb8FMmdW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F84606A6A9;
	Mon,  7 Dec 2026 20:40:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tb8FMmdW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F32B11F00936;
	Mon,  7 Dec 2026 20:40:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796676050;
	bh=MCxAW8qi2uBjUJdcsSNc9P1wd9KTI0aHPV+Zei1i3Yk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tb8FMmdWnE5MMTi0W7x5LSC/nYWsZPZBcV7g4x7WwC9+RDDLKLKfvO9rKaupYFmGw
	 wwXUQEU9Q0KqbLRxRevXeLSC/0qhh3VaOFUpwdyN+Jx+BnU2clGDoEMIa2PB6zZrzW
	 Zn2joaKepN5lBEvNe4caPVzqCTbRj07lb8MO85dNvcolO9jvvjMoUCMg5EGiKhdop0
	 BwXl1Iw6xD+RYnFd5bznmJLBPwpFeEwyeXXfvgfg3cr7MlC2+avJpvRalFMXwhZvUA
	 shE69foCU5mz9sDMEux+YzNRyC3QwXSUpEtomBQlL/kRyydkWSe8NxEhjZIk5oWQiO
	 oeSrLQN/gHU9Q==
Message-ID: <sashiko-outbox-255049@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 07/13] ARM: dts: imx6ull: Extend Variscite support
 and add a DART-6UL board
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefano Radaelli" <stefano.radaelli21@gmail.com>, devicetree@vger.kernel.org, imx@lists.linux.dev
Cc: robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <5458b5451db33f14f6e790a216bddc974af6a9bb.1796660600.git.stefano.r@variscite.com>
References: <cover.1796660600.git.stefano.r@variscite.com>
 <5458b5451db33f14f6e790a216bddc974af6a9bb.1796660600.git.stefano.r@variscite.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:40:49 +0000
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
- [Low] ARM: dts: imx6ull: bundles iomuxc_snvs fix without splitting or
  Fixes tags
--

commit 8477f4c37775bb4b8b57ef5a23d3169b63a53d9b
Author: Stefano Radaelli <stefano.r@variscite.com>

ARM: dts: imx6ull: Extend Variscite support and add a DART-6UL board

This commit adds i.MX6ULL DART-6UL and Concerto carrier dtsi files,
registers the eMMC VAR-6ULCustomBoard DTS, supplies the ADC reference on
VAR-SOM, and moves existing VAR-SOM SNVS pin groups under iomuxc_snvs.

[ ... ]

> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi b/arch/arm/bo=
ot/dts/nxp/imx/imx6ull-var-som.dtsi
> index f120b1dca75ce..ac41ffd353f6a 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
[ ... ]
> @@ -14,7 +15,12 @@ / {
>  	compatible =3D "variscite,var-som-imx6ull", "fsl,imx6ull";
>  };
> =20
> -&iomuxc {
> +&adc1 {
> +	vref-supply =3D <&touch_3v3_regulator>;
> +	status =3D "okay";
> +};
> +
> +&iomuxc_snvs {
>  	pinctrl_brcm_bt: brcm-bt-grp {
>  		fsl,pins =3D <
>  			MX6ULL_PAD_SNVS_TAMPER4__GPIO5_IO04	0x1b0b0	/* BT_REG_ON (BT_EN) */

[Severity: Low]
Should moving pinctrl_brcm_bt, pinctrl_brcm_wifi, and pinctrl_enet1_gpio
from &iomuxc to &iomuxc_snvs be split into its own bug-fix patch?

Those groups use MX6ULL_PAD_SNVS_TAMPER* offsets relative to iomuxc_snvs,
so under &iomuxc they wrote to the wrong registers instead of configuring
GPIO5_IO00/02/04/06 for ENET1 reset, Wi-Fi, and Bluetooth on existing
imx6ull-var-som-concerto-full.dtb.

Splitting this out with a changelog explaining the broken pinmuxing would
let stable trees backport the fix without pulling in unrelated new board
files, with:

  Fixes: 235c070343eb ("ARM: dts: imx6ul-var-som: add proper Wifi and Bluet=
ooth support")
  Fixes: 38296261b071 ("ARM: dts: imx6ul-var-som: add support for EC config=
uration option (ENET1)")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796660600.gi=
t.stefano.r@variscite.com?part=3D7
