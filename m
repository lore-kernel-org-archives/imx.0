Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645760;
	b=D+QfTtgrB6Ad7uuHXZePnrcGMO0R7nkB7gM8Y73L+Q3HpVrm861GgVGq4FDvrr6TbhuL
	 EzevVnfaUkr94yx/pjemVUzO2aZejzBRarCpGdjosVL5pKId4gHFaCkVKwyr7YcqonufD
	 87ePtmKK3cECxWrc50wIElYUEA9Mfdw8r9CSipORtuiJetpsNhKBYlbFyJ+6ENLX4ST+v
	 /VRrE9mcxt6cEM8xxoDdk1h3/3IC6mZ7WcO+zXJyDK9ofHcXEdlQ/G+GF+Xg0inIFEmpM
	 WABEEdpc7jlb3EJdyIKWdg15WLlFQ2V6u+Tcm+VjPf3hkNhemVtdToyGR9RdhgKM/Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645760;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=/dvCu48KQVtpWTdJeOnu8sK000HmpEZLF6I2SXBDbqs=;
	b=j61Ak/F005YOeWnM4+KDbscwZ49rtDL+msml0ihj64JMMbueeeSjHT3TpAgFHkNPCZhA
	 I6VSuV3K7+V2jnPe/uEUiOuroyGbkua0p0qDnE9G93cmAePtsHJ/7nSoU7Tdu0gS50CCv
	 SskwJ1e3rOUeSY2smJn68mZCiuciaZbcG+TCAFiXpYEQzqJgqmKmxZzRHyCjQ6jANnUHL
	 zioYQbPNSPwl3B6MWcIHDLvY6DCNUikR6cUIOff7Hem7+I+hdBvri/12U2CJopn8X949s
	 Fnj8dwLJfyYGrn4Mk4Izt1Yk9Othq9UNOFOfNdWZ2Q/djrs5l+oYDsuimAt4Iagfjwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=La3HIL1H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A7B4606A31D;
	Mon,  7 Dec 2026 12:15:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=La3HIL1H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D0A01F00936;
	Mon,  7 Dec 2026 12:15:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796645759;
	bh=/dvCu48KQVtpWTdJeOnu8sK000HmpEZLF6I2SXBDbqs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=La3HIL1H3r8R4oMT3AUGX/L+dDCGuoYqCSmNTJOg879au/QBLcDPE6ueBWIHm0oo0
	 gnmVB12HibV1WiOd3PMJbNIYJfAOG5FHczfY9IsVs5vZcXQaJddzWMhbnqmv2dCkNC
	 YswfQvNziyTTI0BLYFusQL0/WOmoO6yDMC3bRvloPNll6wueWYBrvIxmEBIbzomu2I
	 9U6q7QWAkSDucKS0yYJW5lZvFUr+bVcluHczOq2T7OXtGQ2gegx3gKxmBnlklsq4+H
	 b3UcEepfio+rquGSlJZq95iYuiwsaNXX7dELzPeGh8JjWdEiubweLikh6jYDg3NPaA
	 neZxI1vtL+Yzw==
Date: Mon, 7 Dec 2026 12:15:54 +0000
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
Message-ID: <1ff26cb3-f0a6-4adc-b7ba-c8cf32c6291c@sirena.org.uk>
References: <20261129234207.138115-1-pmazzini@gmail.com>
 <20261129234207.138115-3-pmazzini@gmail.com>
 <20261205014712.44844-1-pmazzini@gmail.com>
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
	protocol="application/pgp-signature"; boundary="I/kcfhQNf3pAVUoI"
Content-Disposition: inline
In-Reply-To: <20261205014712.44844-1-pmazzini@gmail.com>
X-Cookie: Mother Earth is not flat!


--I/kcfhQNf3pAVUoI
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sat, Dec 05, 2026 at 01:47:12AM +0000, Pablo Mazzini wrote:
> On Sun, Nov 29, 2026 at 11:42:07PM +0000, Pablo Mazzini wrote:
> > The SY7636A is no longer bound through an MFD.

> Could you ack this, so Mark can take both patches? 1/2 is acked by
> Guenter, and both depend on 5f828ac25ef9 in regulator for-7.5.

defconfig updates generally go through the SoC tree.

--I/kcfhQNf3pAVUoI
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsWo3kACgkQJNaLcl1U
h9CJiQf+MhWoAf4VhSPvE0euFWP4GLfJkEotaF64vTZskNLjvxf1uJvfGRFD8Ob0
x/ZB3bRNmtfP3dlCGhk+keESA6VIWhKZmr6KwhJydxQajqncj2QT0hIJNNJUMfFe
OnAMEhwbkcZZDaAkNhETbXTtKgN7t/etmVPnzuRIfNI5ab6bgUVVYekzbGrjOtL7
ocKcaOshmefebkWI6yiGInxPkGn1nx14Jb1VhMjJPSIzS4cLKS9k64+XWdo+Fiqt
uVQ7jKlK2ObmnqeWLbFMYK2u8osd2qjgHGc9ZzWtuhjf5Pbztt7RDMkcd0xb5J5N
r3cttAzRz6WncvJnhRdjX9Xh7S79NQ==
=iHdR
-----END PGP SIGNATURE-----

--I/kcfhQNf3pAVUoI--
