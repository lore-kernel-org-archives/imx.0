Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652637;
	b=3n2RralCYQ/tuwxWO/E99wbNos3p/Q84x02kOb9+TWkQCxXOZsML+bxekApuASMh4X85
	 now9Rycu8Z66VBSB9ZJMw4KSHO20jOx+IN9cGbSnmdjpEIWGw8LQrK3V4jgNgI+pacn0G
	 6YZQ9AG102g98TTRgMEhzcLw0QARvdAJ9+6firhEB3UwIi4CI8O8QZskrYiI2NMLcZtQ6
	 1m3OnDSrYrEKczISwjyBb44WQTTng7Oh39YSQ0N8zJCyUJg1viAHzdj+oxRsLi/52WaGy
	 1mxBuuf2CJobmrsEzlinFFbftsZ2fbTnN3P2DUfnaYwGeEFs+GMHutjwGINiqrVk8kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652637;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=vhXxCPxLhGS4de2NJrgPyNex9zph785TQXVICoDald4=;
	b=yCArbPdLhfcR0iUWNQx6QlH0BLyEVjq7HtU174ntri9jh7sZkbZLzy6L5UdOoiswxM9L
	 1vaqWgRLkFoSy4Z3G8X9z0dZqw2gJSirivxfBgW9lRJ/x1AFBeyCBOczkdoVVw9kduDz7
	 cqmk8R9G4dpXcmOnSYJ4Iccxw7eLTAMJEl4c3ygUZrI29Xbx/xn3Q6Q4Wqmb2y6kRqrmj
	 gD7ewWtRYFgaCQp5sS31vG80XAPG7UIrl4kLIH3KMK1qKaSB3HgpC0g2x08KIq46JJaYV
	 NvwljpJrPEvZap1QdJUBjZnyux7nMBXu8cmZfQb9cBLc4NGkwJsYly74auy2s5lsvCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mW5ag+8C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FEFB606A31D;
	Mon,  7 Dec 2026 14:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mW5ag+8C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DB761F00A07;
	Mon,  7 Dec 2026 14:10:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796652636;
	bh=vhXxCPxLhGS4de2NJrgPyNex9zph785TQXVICoDald4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mW5ag+8Cv/7YvY5FsDqMfkXcjtwOALbhGk27YkoqPn5ufolijTakpUbJ0sCRECV4x
	 MqcG7jfERbWdZoevT/7uFcx0xf3Uc/lwWcS8zdXF+vKiCZhLxhuEnFlvOF7BO44k4i
	 qtMwPP9UkdHPSV0KbNZuSQT4ZTFjSU0++LS+MGMkammEGbRtIxCBn6PoxynTac929y
	 MAODGA3lvlmCKHNI8pmIj5eRv/cajFPTYbznOpFDQVjbM5ubSAInNc9NgQajJBByJt
	 crlNVAm9aBlO5Pmms2qvMXDnvjgSqxsU7LpP0zvh6G/UkkHZVcmkenXoX9QUe1Dx+n
	 gFiql09+hqhFw==
Date: Mon, 7 Dec 2026 14:10:31 +0000
From: Mark Brown <broonie@kernel.org>
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Alistair Francis <alistair@alistair23.me>,
	Andreas Kemnade <andreas@kemnade.info>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 2/2] ARM: imx_v6_v7_defconfig: drop the SY7636A MFD
 option
Message-ID: <2fd9baf3-af58-4c9d-b904-55307b74f767@sirena.org.uk>
References: <20261129234207.138115-1-pmazzini@gmail.com>
 <20261129234207.138115-3-pmazzini@gmail.com>
 <20261205014712.44844-1-pmazzini@gmail.com>
 <1ff26cb3-f0a6-4adc-b7ba-c8cf32c6291c@sirena.org.uk>
 <CAAxh=juJdDXqv+Ta5yWTEyoZOsu23RPQm-zVSZn8NHEE2rUfBA@mail.gmail.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="5x/naZU9ZFWeHg5X"
Content-Disposition: inline
In-Reply-To: <CAAxh=juJdDXqv+Ta5yWTEyoZOsu23RPQm-zVSZn8NHEE2rUfBA@mail.gmail.com>
X-Cookie: Mother Earth is not flat!


--5x/naZU9ZFWeHg5X
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 07, 2026 at 01:23:43PM +0000, Pablo Mazzini wrote:
> On Mon, Dec 07, 2026 at 12:15:54PM +0000, Mark Brown wrote:
> > defconfig updates generally go through the SoC tree.

> Ok, I'll resend 2/2 for the i.MX tree after 7.5-rc1. Could you take
> 1/2?

That's

   hwmon: sy7636a: read the temperature only while the rails are on

Why would I take a hwmon patch?  I have no idea why I'm even CCed on
this series.

--5x/naZU9ZFWeHg5X
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsWvlcACgkQJNaLcl1U
h9BIZQf/bQmrr1KYCpDtYiEZWiNYVvRgH2Ks0vON2stgyCbONP4ndAj3BNqt2XIt
bEvTf8CNrT3DqP1hf36EHJ1gI+ZXYWZyE/a7ve+YlLqp8y3Yu54KctDYfEFqkKpk
syobA/pQHs4RLu2U/o+a6z2ipTerfm6Xphq6U5E6pQaUmwb8KtcM1kn0G1+gLG6T
1FhzryyqjKAZp9TwwjWrFAmCuTsWVAx7B76PSC5tD9d2T19fk158mOHd94ZCMuRf
lPh0KRlBpftH3Ku7Plwk2G1R/FCTkPg/SaPbc2C/fg/LSgRQpU4Fiv73tWIVbtze
YjposIYgHlNf6E1ZiJds3tSzjgZlOg==
=79du
-----END PGP SIGNATURE-----

--5x/naZU9ZFWeHg5X--
