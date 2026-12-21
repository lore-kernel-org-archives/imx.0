Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871532;
	b=bdV3lWEOy7vCbzU+mlCHw0wM05B4oYQux8n4PR5R3nW3c4EjMneZ6OqQ4TNQ2QXKRZHU
	 N7BErJULTGeRxXlOXPxi2rmOGpz6DEBe2oVAscd6I3woRLAn4pwiD2GtoMtwW6i4q2cK4
	 l5jg/wc8m4N0ddZHMRhfFL/sQ/+RQXoDTbj0rPIcTe+yTrlm6yx1kWQOisRVdCs3kh04j
	 aaQ2AyMnsO/hHJ71Xp81jOGrB4K8RTCvVQFG2lgCM8ErtblpgQUpC32nyZRAjbL5ulpg9
	 tJgWpZUxrQfTxF5yqXV9DqKmIv/wJ3n805RKoRMNNbGpKv6fViZOipLe2mhaIu/qglQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871532;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Y+q1VSUx3xBZnQbwk+KYuxK4HQVc6zvyhHagC/M3u0I=;
	b=M2IjdpradEbS17OVrCpaz6DZ0QMguiZseWMdE+mVRSKWmDo/m3EXtSsN+VYyfIM8V4kj
	 q+nFwVnxi8K2cye1HARgxkYqyVmeXW9b08fF7rHLwcvqeJXmYhHa09IndtRXIiYqqivmf
	 cfG8QXFU5RkljhZkHobqO9XHXnZsCTkRP+qdkgDNUlvEYw468S/7DhiZ8cthrI+yVKROo
	 jQ0RvZsAtZQo1sKxbhNfiEDnRhOpkg/3JaDZYpYpNfgCFb4NW60fqnt1IMzImFjUD12+1
	 dyaIwPz/DaqOg4pS39c2TiA5jWbk1ZMx1XASoKXywEbTMQpv83vKEFhm5+3jD9vYpNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GqUK8LaC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A2A606A31A
	for <imx@lists.linux.dev>; Mon, 21 Dec 2026 16:45:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GqUK8LaC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AA2F1F000DA;
	Mon, 21 Dec 2026 16:45:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871531;
	bh=Y+q1VSUx3xBZnQbwk+KYuxK4HQVc6zvyhHagC/M3u0I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GqUK8LaCNMvSl0deppLnHqeYTwgbAwgQ+2pJpUDdxP5xu8LZK0+jdaUBHTfL6FYYq
	 1MmTkTxzZG2DNgyemoxjb6tctod2GL+WefKkRYQll7JXHz9QYXU/iuh1G21cJK1deK
	 KKQxWAmg2dw9PND5CpkyC1niIKq5oCEcbyaYJiyuD1Y37f00Le+KOZdXsCGVLlKDRv
	 27UeQhjnxA9AEQgH1MBiCvO50FhFNN6YLM7P+qKkQbM4Jak7cv1QLmaRddsIzOgnGd
	 ZJLeoWfzpgLzCfFZiI5ZMwag9kxgp6g37nyhMWXLmt2C6i5MQkAd6uPw1HOeJeqWtT
	 7V48DgsoB8fsA==
Message-ID: <sashiko-outbox-281946@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/1] drm: bridge: samsung-dsim: Add platform-specific
 data for the imx7d soc
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jan Kuliga" <jan.kuliga@camlingroup.com>, dri-devel@lists.freedesktop.org, imx@lists.linux.dev
Cc: Frank.Li@kernel.org
In-Reply-To: <20261221162728.916533-2-jan.kuliga@camlingroup.com>
References: <20261221162728.916533-1-jan.kuliga@camlingroup.com>
 <20261221162728.916533-2-jan.kuliga@camlingroup.com>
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
Date: Mon, 21 Dec 2026 16:45:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/bridge: samsung-dsim: broken imx7d PLL VCO min_freq and
  max_freq bounds
- [Medium] drm/bridge: samsung-dsim: mismatched pll_p_offset and PLL
  limits for imx7d
--

commit 2a77c79d57750557b7bd7f1418ae953719efd681
Author: Jan Kuliga <jan.kuliga@camlingroup.com>

drm: bridge: samsung-dsim: Add platform-specific data for the imx7d soc

This commit adds platform-specific driver data, register values, and OF
match table support for the i.MX7D MIPI DSIM bridge, configuring LCDIF
sync signal polarity inversion to match i.MX8MM.

> diff --git a/drivers/gpu/drm/bridge/samsung-dsim.c b/drivers/gpu/drm/brid=
ge/samsung-dsim.c
> index 480e568dd2c9d..4abc8c3d0fc64 100644
> --- a/drivers/gpu/drm/bridge/samsung-dsim.c
> +++ b/drivers/gpu/drm/bridge/samsung-dsim.c

[ ... ]

> @@ -677,6 +697,36 @@ static const struct samsung_dsim_driver_data imx8mm_=
dsi_driver_data =3D {
>  	.min_freq =3D 1050,
>  };
> =20
> +static const struct samsung_dsim_driver_data imx7d_dsi_driver_data =3D {

[ ... ]

> +	.pll_p_offset =3D 14,
> +	.pll_m_offset =3D 4,
> +	.pll_s_offset =3D 1,
> +	.pll_fin_min =3D 6,
> +	.pll_fin_max =3D 12,
> +	.m_min =3D 25,
> +	.m_max =3D 125,

[Severity: Medium]
Does pll_p_offset =3D 14 match the silicon register layout for these PLL
limits?

All Exynos entries with pll_fin 6..12 MHz and m_max =3D 125 use
pll_p_offset =3D 13 (9-bit M), while imx8mm_dsi_driver_data pairs
pll_p_offset =3D 14 (10-bit M) with pll_fin 2..30 MHz and m 64..1023.  An
off-by-one pll_p_offset in samsung_dsim_set_pll() doubles P and halves Fout.

If i.MX7D instead uses the i.MX8MM 10-bit-M D-PHY as its DT fallback
compatible implies, these limits look like the erroneous MIPI_DPHY_M_PLLPMS
notes fixed for i.MX8M in 54f1a83c7225 ("drm: bridge: samsung-dsim: Fix PMS
Calculator on imx8m[mnp]").

> +	.max_freq =3D 750,
> +	.min_freq =3D 38,

[Severity: High]
Do max_freq =3D 750 and min_freq =3D 38 cause a regression on existing i.MX7
device trees and disable VCO lower-bound enforcement?

samsung_dsim_pll_find_pms() compares min_freq and max_freq against the
pre-post-divider VCO bit clock (_m * fin / _p), not the post-divided DDR
clock.  arch/arm/boot/dts/nxp/imx/imx7s.dtsi sets an 891 MHz burst clock
with a 24 MHz PLL clock, which previously worked via the imx8mm fallback.

Matching fsl,imx7d-mipi-dsim first with max_freq =3D 750 rejects every
candidate for 891 MHz (Fvco >=3D 888 MHz), so samsung_dsim_pll_find_pms()
returns 0 and samsung_dsim_enable_clock() fails with -EFAULT.

In addition, with pll_fin_min =3D 6 and m_min =3D 25, _m * fin / _p is alwa=
ys
at least 150 MHz, so min_freq =3D 38 never triggers.  Low-frequency modes a=
re
then accepted at _s =3D 0 instead of picking a larger post-divider to keep =
the
VCO in its valid operating range.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221162728.9165=
33-1-jan.kuliga@camlingroup.com?part=3D1
