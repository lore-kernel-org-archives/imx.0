Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512571;
	b=hHRd90/iUEGig+7Uu9qjgBPLAe6ngcpd8ZZZDDMCUexitLEaEi4jrMSnGmow2QsrZBwl
	 tsK4wypOaMceGtjg8z8fl22n/GClZnOSgyYftsWRFUoHkQqjyg3caXnhOb2otZjD5gXCZ
	 fTomc4dwTnWi7/qlXgctOj4SF7D3T9oq/OSWNXxRYws4oHaSttadwvR35kiZGKytacNnj
	 ehM3mA9L418W8gnJIIu6FK9apv5Mzjxc7f/wKUA//FYnKTvWbqTDv6V5eijHPP/SRXqWq
	 /P7P0fwm1v5mxKeZK7iuwyGoclHaT/LHjNfneyuljrsLj6bKEa8M30AOmiOL0xgOz0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512571;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D2Iaj+0FzOE9s/IVl8jZTlmXydm2nrukU9OBVHnbH0k=;
	b=mE0WoeW14kZ9pNLSg7/oaOH01rF60JGOeppUzRB2Okq+Qf4CqcqWwnP4LJOUvwlLnlQJ
	 QjVTAav6/GneCCvEds0vrNMDgZJ7ajETMHBFoHnVmAK6R77G9lOfjptxZcz+ny0wVKu8S
	 /bgOH7YLF6qvo63mg1s08Z7Qon2NljkD0VorCcb16bl1N4c9Wp0z8nmyPfWy5oteuatIg
	 EXQ7P+UkEWkhUZoe8Ub7m3rtouOU0Sc1+lTpQIvL1Wd/d0dOUg9PqcVOmkGTiPOJhytSD
	 qmndvlFbJrkQvKdrBR4/2u+0gcQPddmFiT73G2wsgR8bdE9Gd76d2phDJNq/e6yQDfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1xuMoGX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E12A606A31D;
	Thu, 17 Dec 2026 13:02:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1xuMoGX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 628691F01564;
	Thu, 17 Dec 2026 13:02:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512570;
	bh=D2Iaj+0FzOE9s/IVl8jZTlmXydm2nrukU9OBVHnbH0k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W1xuMoGXmsaB79jZMVCJkhkGZwjyhzOhqkOBqLsz2OmX3uNaR3unFbal/zWmeQtYD
	 E/B5jSaw/JLh+/mV3dVCpLaPlncYxSQECfbe2IumYl2OmU1p4uOGLXSKU7VFQrCmr4
	 VErS25KZZ6tQUaw3W+VrjctnXVhN86eLgpTkcMtpa8uZNfQ5a6FvOghCClLWNEqZhS
	 x8Q3m/S5imV20M9Y514SIsb1iT5TmqxRmyLTqFyEGuI2KIrlYwVw2DAG6hvBR3zcT3
	 W3aTMtW+PiVZBunXjS+F8uMphAUhitGjj8Mr1Hsu1hxobWgsSTdQMwYP2stAwSi/VS
	 Es3sdpomtrcrw==
Message-ID: <sashiko-outbox-275287@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 10/19] ARM: dts: imx6ulz: Add DART-6UL on
 VAR-6ULCustomBoard
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefano Radaelli" <stefano.radaelli21@gmail.com>, devicetree@vger.kernel.org, imx@lists.linux.dev
Cc: robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <004b0068cb49db65d344597d34c78e63822c2892.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
 <004b0068cb49db65d344597d34c78e63822c2892.1797508448.git.stefano.r@variscite.com>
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
Date: Thu, 17 Dec 2026 13:02:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ARM: dts: imx6ulz: redundant lcdif disabled override in
  customboard dtsi
--

commit b0e3f67838fddf0afdeb7ce628518a1ac80f0b13
Author: Stefano Radaelli <stefano.r@variscite.com>

ARM: dts: imx6ulz: Add DART-6UL on VAR-6ULCustomBoard

This commit adds device tree support for the i.MX6ULZ-based Variscite
DART-6UL on the VAR-6ULCustomBoard with eMMC and microSD by reusing the
i.MX6ULL carrier files and disabling peripherals absent from the i.MX6ULZ.

> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-6ulcustomboard.dt=
si b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-6ulcustomboard.dtsi
> new file mode 100644
> index 0000000000000..c2b27175e32a1
> --- /dev/null
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-6ulcustomboard.dtsi
> @@ -0,0 +1,18 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +/*
> + * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
> + */
> +
> +#include "imx6ull-var-dart-6ulcustomboard.dtsi"
> +
> +&can1 {
> +	status =3D "disabled";
> +};
> +
> +&fec2 {
> +	status =3D "disabled";
> +};
> +
> +&lcdif {
> +	status =3D "disabled";
> +};

[Severity: Low]
Is this &lcdif override redundant?  lcdif@21c8000 is already disabled in
imx6ul.dtsi, and unlike can1 and fec2, none of the included DART-6UL or
VAR-6ULCustomBoard dtsi files enable it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797508448.gi=
t.stefano.r@variscite.com?part=3D10
