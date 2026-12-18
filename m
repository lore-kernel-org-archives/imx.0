Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585781;
	b=nspA/vT1zLpBN6xJOlThpVjc0fyU8piVYGKagZwsbAioXLABjMwkRgC00On0F6b5eDxR
	 clJpTqoTkXEfuh5LeID7iPsUHOqEl2vv8YBmVTYKuKdHeX1StC46XgaieZbD6PwLSY5Vi
	 mBKR2ml9esmbCtuYcgj9x6uUHDql/PRL7phXl7gKzMuly/dMG62ToSPMZQHF0OzikW65P
	 L7qHy1nZORbgpLd7nJaujGy+8VbUYSzLVrCfdaX1Aj9knbMCprLMJb8/FcEQDSt+mrYr7
	 iKREKml2HCEN2TfJJk0K+k2ha/QRVzCXI1Sgt7tHZHQ6sQ9lVect8uapjAj3GCitYXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585781;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Lc4DnhrfgP+oQ2zwzi8YF2NYdxGmMWnc4xHXr1nO6YY=;
	b=HibNfIRuMj+aLCwniDI3xLBfMHj0xK6q8wF5iZmsgtt4Omi4VAaXdCCT0FW4F9Re//0R
	 Reu2v8tQ3sa7ckJgSRoANIlc+QrOgPOgMHTs4RA015CD4rjgbSNNA+LbrAGW9JqWDE3z+
	 grs8eg3xPbZzbgHci2KSn95WLQpVfqNsQe9wYI7mfvjz6bFamybD6BjYdMMgv+M/+7stu
	 A1aMYDDTPUrpp7WcWmm1Q8jPfHNsO6nxbOl/drBcrEBMhsvioa7wJQUPytu+eJ9bz3xqJ
	 i/Q/a2OOAna4q6b7tVavQU8EyFOr2rxpgDFdEuOD/WRKqWWLaXmTNSBrv00hoPQVSxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJCU+lRy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D734606A32D;
	Fri, 18 Dec 2026 09:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJCU+lRy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1F481F000D9;
	Fri, 18 Dec 2026 09:23:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797585781;
	bh=Lc4DnhrfgP+oQ2zwzi8YF2NYdxGmMWnc4xHXr1nO6YY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PJCU+lRyRd5oCgMpgaewfJ67REzxtznIQ5pi6XdrDrRmQDWQYFY/DpcRyjzm4i+md
	 OwL7UIAyW0VFNXavr83u4+Hq7r65ELBm0z/kOugRTYuIOSNwCah4tI6Te9pZz/tR3P
	 2vQO/C3KlWPY9utkoGQsoKxNkjlGIML0qGrVj3zaREXXZbTVzCqvAHNA3w9XacYDaP
	 J8DkT9wE163+tqkiegtisvNTAX1TnBOlwHpUUQTrFvyLH/tfo/MjvaWRM3MmlCY01r
	 O2qsz6ZO7PhCGCW5ypFscd4YwVrH14JRhJVM6xCtBZ7d8hpG1hPHm/Ny3d+pbBnbyC
	 vO7Q5M2Z5GeVg==
Message-ID: <sashiko-outbox-277156@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] arm64: dts: freescale: Add Ronetix
 RNX-iMX93-SMARC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ilko Iliev" <iliev@ronetix.at>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261218090155.931001-3-iliev@ronetix.at>
References: <20261218090155.931001-1-iliev@ronetix.at>
 <20261218090155.931001-3-iliev@ronetix.at>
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
Date: Fri, 18 Dec 2026 09:23:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: imx93-rnx-smarc-carrier: usbotg1 omits
  HNP/SRP/ADP disable props
- [Low] arm64: dts: imx93-rnx-smarc-carrier: missing bootph-some-ram on
  VMMC pinctrl
--

commit 95c6d56268baf533cc1232b9f6bf181225c2b657
Author: Ilko Iliev <iliev@ronetix.at>

arm64: dts: freescale: Add Ronetix RNX-iMX93-SMARC

This commit adds devicetree support for the Ronetix RNX-iMX93-SMARC SoM
and the RNX-SMARC-CARRIER board, enabling the debug UART, eMMC, SD card,
both Ethernet ports, USB, heartbeat LED, and RTC.

> diff --git a/arch/arm64/boot/dts/freescale/imx93-rnx-smarc-carrier.dts b/=
arch/arm64/boot/dts/freescale/imx93-rnx-smarc-carrier.dts
> new file mode 100644
> index 0000000000000..2462871e4ca10
> --- /dev/null
> +++ b/arch/arm64/boot/dts/freescale/imx93-rnx-smarc-carrier.dts
> @@ -0,0 +1,215 @@

[ ... ]

> +&usbotg1 {
> +	dr_mode =3D "otg";
> +	disable-over-current;
> +	vbus-supply =3D <&reg_usbotg1_vbus>;
> +	status =3D "okay";
> +};

[Severity: Medium]
Should usbotg1 set hnp-disable, srp-disable, and adp-disable?

With dr_mode =3D "otg", ci_get_platdata() defaults hnp_support and
srp_support to true unless disabled in DT.  When CONFIG_USB_OTG_FSM is
enabled, ci_otg_is_fsm_mode() returns true, so host_start() skips normal
VBUS regulator control and runs the OTG 2.0 FSM instead of dual-role.

Once TA_WAIT_BCON expires without a B-device attached, the FSM turns
VBUS off and enters OTG_STATE_A_IDLE, so non-SRP USB devices will not
enumerate on hotplug.  Other i.MX93 boards (imx93-11x11-evk-common.dtsi,
imx93-14x14-evk.dts) set all three disable properties to avoid this.

[ ... ]

> +	pinctrl_reg_usdhc2_vmmc: regusdhc2vmmcgrp {
> +		fsl,pins =3D <
> +			MX93_PAD_SD2_RESET_B__GPIO3_IO07	0x31e
> +		>;
> +		bootph-pre-ram;
> +	};

[Severity: Low]
Should pinctrl_reg_usdhc2_vmmc also include bootph-some-ram?

Its consumer reg_usdhc2_vmmc declares both bootph-pre-ram and
bootph-some-ram, as do the other early-boot pinctrl groups in this
patch.  If a bootloader filters the DTB for bootph-some-ram alone, this
phandle is unresolved and pinmux setup for GPIO3_IO07 is skipped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218090155.9310=
01-1-iliev@ronetix.at?part=3D2
