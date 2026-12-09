Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829865;
	b=aTf0KsCLkLm4WqKk7W2hqBfFY7SsaGYGw6IP6I6mUiLpwyViPq60cwxQkI6Sh2GQTgRG
	 I2zRn0+gq2g130PIlpPkylPghlNgVrDSf6Hf7qjY0Xb+xFA53H3xxRLHieY7UOaEwpQcC
	 pOWIYRr6csnV7/srv6dtP/n/IFmr+LQaIGImHFCnEpDPf4ey15d+/G3oWn4xS8/HdPMH1
	 8OuIRlB4mszJLXQh9NlgkKgnind8R/M6z3WkROGs22LQ7XA2pz5r+SW5e9uP1ouTWrCE2
	 zUGA6dyDewfFe7ezBi2LajgOUZu6dJl98OetPJX09WIOeKI92pjow+ITYFDzwQAF0kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829865;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cTtaThjWsd4Gp9JE/dtk8urRKHsHEzhjqSE6ghXn78Y=;
	b=sQDchi8xxWMfsD+B1JQZplkrAfiZ4wexv6bH/1JrF+P7WQmgiUKaVrfqP0dEwxFTm2pu
	 qxqaQIe2rfEFu/5mA48DI878Gh/NLf8RH/RmPVHsRcTSQXMcP3wPLsdmnvVEbTsYL4jqg
	 11oRAbtNmsSpASn1eYGAXxbkPhgeKMsonLjZxYn7F6rVN5F48xDfS4GEwhFLTu6kNfeBi
	 bQfIcrAHsIciJTbP3couKjCJ+JRAJ53jeFEl32tnsf0jqlxMcHjitzTcNpyjBY3GHsk8d
	 ms7sdNx5xcq/XTaT5BAxVzoOLp5kZiHwy0jPDPER3mUl/Rf5iFWtY1B1qhdr6LYc/Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isw9Vhya;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF52606A699;
	Wed,  9 Dec 2026 15:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isw9Vhya
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D7CE1F00A07;
	Wed,  9 Dec 2026 15:24:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829864;
	bh=cTtaThjWsd4Gp9JE/dtk8urRKHsHEzhjqSE6ghXn78Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=isw9VhyaMEf28x9tijkxojKF0gLHBNCjkPHF6pogGGICDnY+ug3rVLTAYE9HiHADb
	 QyrMOC1lTr7d9yt7lM7ZuETV1v4mhM5HTGK1piyw5F2GptqQrK+9wEP4PNDDMomhyw
	 kBAMhFYyZXRALRDQHGSk69Qz4/sHIM3qOUGM/YgVeEHq8xr7SbisjU+FJBeH+kfxbs
	 kUTpUhZj0siEzoxxKVfnrVyBE+TZXQivQb0GioWD/uKaQ/6JRq3rYC2UpRw2iXg1V2
	 b5N9lm0hss7NGxtju4Ey/hc6vJCvhut4XDqHxVrr/jCbG/T/v0U3HOt7mG4/3tUaEj
	 XxmdsPGT+6BCQ==
Date: Wed, 9 Dec 2026 16:24:21 +0100
From: Maxime Ripard <mripard@kernel.org>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Valeriy.Yatsenko@bshg.com, simon.holesch@bshg.com, 
	michael@amarulasolutions.com, linux-amarula@amarulasolutions.com, 
	Leonhard Hesse <leonhard.hesse@bshg.com>, =?utf-8?B?TcOgeGlt?= Pedraza Padilla <maximpedraza@gmail.com>, 
	David Airlie <airlied@gmail.com>, Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Marek Vasut <marex@denx.de>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Simona Vetter <simona@ffwll.ch>, Stefan Agner <stefan@agner.ch>, 
	Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 4/6] drm/mxsfb: Implement hw state readout
Message-ID: <axlyHTzqvNwrLoRA@houat>
References: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
 <20261202103901.577431-5-dario.binacchi@amarulasolutions.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha384;
	protocol="application/pgp-signature"; boundary="u4txyiyydruauiuk"
Content-Disposition: inline
In-Reply-To: <20261202103901.577431-5-dario.binacchi@amarulasolutions.com>


--u4txyiyydruauiuk
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [RFC PATCH v2 4/6] drm/mxsfb: Implement hw state readout
MIME-Version: 1.0

Hi,

On Wed, Dec 02, 2026 at 11:38:52AM +0100, Dario Binacchi wrote:
> +	/* The clock rate is rounded and may not match the one of the mode */
> +	if (!drm_atomic_helper_sro_find_refresh_from_clk(mxsfb->drm, mxsfb->clk,
> +							 mode->htotal,
> +							 mode->vtotal,
> +							 &pixel_clock))
> +		return -EINVAL;
> +
> +	mode->clock = DIV_ROUND_CLOSEST(pixel_clock, 1000);
> +

Why do you need to round things down here? the helper above should make
that unnecessary?

Maxime

--u4txyiyydruauiuk
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJUEABMJAB0WIQTkHFbLp4ejekA/qfgnX84Zoj2+dgUCaxlypQAKCRAnX84Zoj2+
dlnDAX44XO8WQWh+XpRlawEXaTVp/ESx7E2wTEixpYxJflk5kxw79DJfDIAlgN2E
4MaHit8Bfj8It2pjnkVpkU+eyNtg/OIEgCsV24ElFmXHH55uo6HWtOS41CJKjO2i
z09v8DTz2w==
=03mp
-----END PGP SIGNATURE-----

--u4txyiyydruauiuk--
