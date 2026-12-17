Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513212;
	b=Pt8t+q9pDoHHDOdCysV8A7uPV5K8irkR9o6XRlXlg+kGt/CZlWCZ9NYNArsn3rxHuL81
	 DFylalGaen/aGhpl1u1Z3ghKRTk6dqsMXIYl3phkyOgPWsqxAU9cABjNkEZfz7bvC05Cb
	 HDseOvFFogh2luoUBQANHKGDEEui/hARWIvjG1O4Gm/DWATQ/6pFrLS4MQH2MsCwLtPN1
	 TP8g7ncnjUGIAEzMnKmFU7skWhiGvvlQ8nb8LNLoRF+QiZlFRxHtuTuvcLkkpKxSkvcgK
	 EgwFGKa94N5snztXZblTzLjbVnnN/H0PBmwAGBWnGrtTUB9vAATG4o8N2WXk2Ew7fDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513212;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5CoQdzWN8tGjX/3AmVRtmpYbHU0RWPVSnrr+JwVlsT4=;
	b=omHPOLVwACUsKcOv+uqbgwV2Nn5B1JPnxdjJhd3fIipXryV9WI5AOxotS/hvNQDcmCLy
	 YmZJ+fFn0YSQyIKnnmZrdj5J4q0z7Z/Qo8FawiEW2A4FOPay7QC9SFsOmcTNOUu+c86ol
	 y0M5BgdZdZd6LEaq8pS+eHOrLvLWP2279i0dpGRlnzBdRer4kc23eaK0ZtrPfo5G9Nnov
	 YcZPerYxRCYBmd/it+v8/V/hdXFRaf5zflDPJZa52tgCKIbVKJyaaZizg3Gtq3mNmEP/f
	 Ssv0r3ivdx1JBr6ritQ3WUxXiZaokvPRr1Oag8krFeXhRzQlqE4EPXC4l4bpiaPckqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hMxB2p8T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53821606A323;
	Thu, 17 Dec 2026 13:13:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hMxB2p8T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C85A51F01564;
	Thu, 17 Dec 2026 13:13:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513212;
	bh=5CoQdzWN8tGjX/3AmVRtmpYbHU0RWPVSnrr+JwVlsT4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hMxB2p8TfBDT7UmTegmKpuC/5qQm4Tc0GsyZtTfJu2ED52dGAVq6JhiuJORvJTq1d
	 SFKLI55/Sn9TwGQgKFIjL/LE1CJyv4zfMM+cKxMXfYHpp2qyoFyc4jaZE8b4FrA6Ot
	 OyZj0SLORx8vjWD/TF7f6qLp6VV8AM2FIapK8AEPt+95L1hFnxoAZEO/k6OF8twHR1
	 KOfkm0iyiBXiPRzWcn/ZClPLSZ2TNvrNL1g+m/Gvd83mK1FT2innnG9o/rYLsNzRhO
	 pY0RmfB4hFh25pccNTgGBUyN+8mkw58/kuXq7wvChmj+oeV4QmFtb3Z33ON90LuPYk
	 sziBA+vGkOofw==
Message-ID: <sashiko-outbox-275309@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 19/19] ARM: dts: imx6ulz: Add Variscite i.MX6ULZ
 board variants
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefano Radaelli" <stefano.radaelli21@gmail.com>, devicetree@vger.kernel.org, imx@lists.linux.dev
Cc: robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <32d03a1bdd8319dea58e4badcd29d9a24ec9ca1e.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
 <32d03a1bdd8319dea58e4badcd29d9a24ec9ca1e.1797508448.git.stefano.r@variscite.com>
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
Date: Thu, 17 Dec 2026 13:13:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ARM: dts: imx6ulz: Symphony boards have no enabled RTC
- [Low] ARM: dts: imx6ulz: unused pinctrl_enet2_gpio and redundant
  disabled overrides
--

commit 601a2c354bdb021da1a8e9fcd88d9cbd1d67a05c
Author: Stefano Radaelli <stefano.r@variscite.com>

ARM: dts: imx6ulz: Add Variscite i.MX6ULZ board variants

This commit adds device tree files and Makefile targets for the Variscite
VAR-SOM-6UL with i.MX6ULZ on Concerto and Symphony boards, along with the
remaining DART-6UL configurations on VAR-6ULCustomBoard.

> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-som-concerto-board.dts=
i b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-som-concerto-board.dtsi
> new file mode 100644
> index 0000000000000..5a11e43027a4e
> --- /dev/null
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-som-concerto-board.dtsi
> @@ -0,0 +1,38 @@

[ ... ]

> +&fec2 {
> +	status =3D "disabled";
> +};
> +
> +&lcdif {
> +	status =3D "disabled";
> +};
> +
> +&iomuxc_snvs {
> +	pinctrl_enet2_gpio: enet2-gpiogrp {
> +		fsl,pins =3D <
> +			MX6ULL_PAD_SNVS_TAMPER5__GPIO5_IO05	0x1b0b0
> +		>;
> +	};

[Severity: Low]
Is pinctrl_enet2_gpio referenced anywhere on i.MX6ULZ Concerto?  Because
i.MX6ULZ has no Ethernet MACs, imx6ul-var-som-enet2.dtsi is never included,
leaving this pin group unused in the compiled DTBs.

Also, the status =3D "disabled" overrides for fec2 and lcdif here, fec2 and
lcdif in imx6ulz-var-som-symphony-board.dtsi, and fec1 in
imx6ulz-var-som.dtsi are redundant, since imx6ul.dtsi already leaves them
disabled and none of the included files enable them before those points.

[ ... ]

> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-som-symphony-board.dts=
i b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-som-symphony-board.dtsi
> new file mode 100644
> index 0000000000000..b20a67dcea7ae
> --- /dev/null
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-som-symphony-board.dtsi
> @@ -0,0 +1,30 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +/*
> + * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
> + */
> +
> +#include "imx6ul-imx6ull-var-som-symphony-board.dtsi"

[Severity: Medium]
Does this leave the i.MX6ULZ Symphony boards without any enabled RTC?

imx6ul-imx6ull-var-som-symphony-board.dtsi disables snvs_rtc because the
Symphony carrier provides an external DS1337 RTC on i2c3, but imx6ulz.dtsi
deletes i2c3.  As a result, all i.MX6ULZ VAR-SOM-6UL Symphony DTBs boot
with neither the external DS1337 nor the on-SoC snvs_rtc enabled.

Should snvs_rtc be re-enabled here, or should disabling snvs_rtc move to
the i.MX6UL and i.MX6ULL Symphony files that actually enable rtc@68 on
i2c3?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797508448.gi=
t.stefano.r@variscite.com?part=3D19
