Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734448;
	b=r6HCnvBH6NHBM0hM7AEZSqLKa3eSPK2zsoK/QTgY4zTsyPGMRl3GtoBjVo0Q1XHY0Pqh
	 xbSBlogrUmfYwqsLq/7lCR/xg3d5Z2dZFnEZj0SHiPMIKODuSJghfFlpoeOrseFd4Fb1r
	 PrcqShaVVp7sDQFRsy5ytDp6iSt5vYCHM96a+qZfupMlm2xrMawYlwlTn1mMeL0N8pGhS
	 YDO8mt6p7t8OtipH4K4CWdibO3T3ToKzI/A034TywzgOBca3/i/RKj2sF4grQJ6lqPEtG
	 rhdDvD4n2tDkeXQ2ocPXb7Yv0j3Af9Px3Mu3LsfgmuyRdM8e3Pa2We4NLbu27VZuudg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734448;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Hi3cBVNpAa7UAb9V+vRB1WmmK/75Hdx5CqrbigFnLoY=;
	b=DXcaUdIzoa3OD50hmVVyeEEeL49J8KBcgRBn6FzCx23U4RxIGJtYcZp8Xz8BuNeqp5bt
	 PGrf2fWfNEbxA0le6F0pLJHMxVseYSGiCW2cjIMJ/MhIVO+HAjon1mZFGY3sr7UV53f/9
	 JgNY6PoVHqREKWu3L9FqHwKGrZeaPSaV1vSHGCv5dyC6ppgK2wqlGhR6zyHN3ukX3KZKV
	 ZAvfryQ3oKmc18hNcZdFANYSyQeyLCyRICDIFwsz146GH0bSsWqhDlx6XbasNiOqKI8hb
	 hyYLf89NMjZYLiCJyjCvu+n++IBnikSYKqUA1laxdD7huCV+Qzuz6f5tC0jGdq+6I+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+0cZgv5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A65606A31D;
	Tue,  8 Dec 2026 12:54:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+0cZgv5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0698E1F0092B;
	Tue,  8 Dec 2026 12:54:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734448;
	bh=Hi3cBVNpAa7UAb9V+vRB1WmmK/75Hdx5CqrbigFnLoY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i+0cZgv54Ekt6U31yXNySHxAFqRxKm3bV3oUF2sVmCBT0y0+mh/SbrqlJodju66nX
	 rpCcq0pVXYuvM97JftRoszbVXSXV86SQDoIPCIXvtF2xQeQYmej9H53a03I+Tl68Gz
	 FPn15wbLOF4AbHY9SuDIHk2tnet7SLyTtp1eY9fXF4o9Q6T7VbrAtyuokxd8fHUfTu
	 +OAZ6eDeuS7gwJB7yVGH6p3+F6xPppNJgmg0QkljkZM3rfgB72BQU14VVZ2dut4SSs
	 KuVPJ0KaR1yFVQy1X6Yg/OPalL5huliM0StGEL8GZ3enESYglgP0ETt3DMkJym1DpH
	 jdqZW5l45zt9g==
Message-ID: <sashiko-outbox-256539@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] arm64: dts: imx8mm-phyboard-polis-rdk: Keep WLAN
 powered in suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrej Picej" <andrej.picej@norik.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261208123514.1960035-1-andrej.picej@norik.com>
References: <20261208123514.1960035-1-andrej.picej@norik.com>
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
Date: Tue, 08 Dec 2026 12:54:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: imx8mm-phyboard-polis: reg_nvcc_sd1 omits suspend
  voltage
- [Low] arm64: dts: imx8mm-phyboard-polis-rdk: missing Fixes trailer for
  bug fix
--

commit ad64602efc476aed4819fd2ff1d78d4725fb506d
Author: Andrej Picej <andrej.picej@norik.com>

> arm64: dts: imx8mm-phyboard-polis-rdk: Keep WLAN powered in suspend
>
> Without cap-power-off-card, brcmfmac keeps the WLAN card powered during
> suspend and requests MMC_PM_KEEP_POWER. usdhc1 does not advertise it, so
> mmc_sdio_suspend() warns and the card stops responding (-110).
>
> Add keep-power-in-suspend to usdhc1. As the card stays powered, also keep
> NVCC_SD1, the I/O supply of the usdhc1 pins and WL_REG_ON, on in suspend.
>
> Signed-off-by: Andrej Picej <andrej.picej@norik.com>

[Severity: Low]
This fixes a suspend/resume bug on usdhc1.  Should it include:

  Fixes: ae6847f26ac9 ("arm64: dts: freescale: Add phyBOARD-Polis-i.MX8MM s=
upport")

> diff --git a/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts =
b/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
> index 6043e7d163069..c010585862a72 100644
> --- a/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
> +++ b/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
> @@ -218,6 +218,13 @@ &pcie_phy {
>  	status =3D "okay";
>  };
> =20
> +&reg_nvcc_sd1 {
> +	regulator-state-mem {
> +		/delete-property/ regulator-off-in-suspend;
> +		regulator-on-in-suspend;
> +	};
> +};

[Severity: Medium]
Does this leave LDO1_STBY_VOLT on the PF8121A PMIC unprogrammed?

reg_nvcc_sd1 is ldo1 on the PF8121A, which uses a separate LDO_STBY_VOLT
register for its standby voltage.  Without regulator-suspend-min-microvolt,
of_get_regulation_constraints() leaves suspend_state->uV at 0, so
__suspend_set_state() skips pf8x00_set_suspend_voltage().

If the PMIC OTP or bootloader default in LDO1_STBY_VOLT is not 3.3V,
NVCC_SD1 will switch to the wrong voltage in suspend while the WLAN card
stays powered at 3.3V, risking an I/O voltage mismatch on the usdhc1 pins
or dropping WL_REG_ON.

Adding regulator-suspend-min-microvolt =3D <3300000> and
regulator-suspend-max-microvolt =3D <3300000>, matching the other regulators
kept on in suspend in imx8mm-phycore-som.dtsi, would ensure LDO1_STBY_VOLT
is programmed to 3.3V.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208123514.1960=
035-1-andrej.picej@norik.com?part=3D1
