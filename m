Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072685;
	b=IoD7nnl0f8eJp0tr47JDLEg+jZ2r8FKMpLHaaUzVPrPgsq7gsIK2gALaEpbGAgudQFdy
	 q8Vypgx0Dki0ICIvv2Z37OL+f6agCpK9dSZSw6NvFw5LHvgigEqXLAjncE9wvfgTbdEKH
	 uApNWaiJ8X4haLH5DCHej8kirt3eSVOQuMBSehVY+HbSUpruAgHc6kqgBhAlEQ8XOm67M
	 8ndv48FoD+WRD9sqV5HGyeYLCas2zg+/xEBb0I5xLIYT9INf3fXc850MKyPWWCkRfTJcF
	 qc3ph5AV2lhRk6gJrQWHrXzYSBFIMTsyredgcxTfOSTWTdrfQ7dXzw66WU84jvDWoJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072685;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=OYznSgND0Fb/j5kKb+XylvTnPbU8BE7KjJHiqIv6e98=;
	b=KtxNOk9Omm5wMSIsCnRqNX52y3bKtpM6hNWJ/gLjuVvOvi45DS+Ixd3MV9l9+j2KjudG
	 ZkVG+60TC5EV//NR8lo4emeVQrPC/1RBcqFtc/DZn28764fn/4jBcfhfOWhLSAadkCWPZ
	 XlvrXlUd0XJktDSZZrARuSSVcZ/7C7IVKJH93UNMlweM+vrbbor/eT3DVbouGjbkhRjBP
	 P9sgmM/jUy9gTBC65mzmNKS+bdAIBHyU2A+4krxsQsyaT1WtK1Uebv0nhmdzDA20l71U6
	 e1P62LotMVTa6vjCDiRT0ids/Jz8cB3snZV7L+x3GHnU9HaPWJotiEzPxm4Hqlqgy5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4qSlFoN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1341606A31A;
	Sat, 12 Dec 2026 10:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4qSlFoN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ADE81F00936;
	Sat, 12 Dec 2026 10:51:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797072685;
	bh=OYznSgND0Fb/j5kKb+XylvTnPbU8BE7KjJHiqIv6e98=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=B4qSlFoNw4MxjUQBWvGFikTuXtKrZeYq5/m6VyyazlGkcqVVoBlBCpsqcQr8L90AK
	 v1qUN3IhWQhB18kolMZIyJ3Bzb9x70cBJ6VYp5LOzmm+NodgF1SMD7tzoppQUD5EUe
	 k50iJsxZmFC10Z6k3C242vEFRhwwxHeiAlDUxIJ27QPHg/TwuMiBJO5CPGjzFRXTKs
	 aJpoohfIvEVl+ckkmYKlplf13J6xz/z1IiAJ9tLXswz+ERNYYAavllsPOts/s/DrzU
	 i9lt8YIWm5qlsbkHW07nCBFEO5LFQVi8UnrQq7yl5YpDnt/QM6qGgC/y1dcer4mqRe
	 fR0HhXoD6dl9Q==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id E752E3774FCA; Sat, 12 Dec 2026 10:50:59 +0000 (GMT)
Date: Sat, 12 Dec 2026 10:50:59 +0000
From: Mark Brown <broonie@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: imx-pcm-rpmsg: fix workqueue use-after-free on
 unbind
Message-ID: <ac5ee74d-e74c-41ee-813e-241d1ae722c4@sirena.org.uk>
References: <20261212092952.2753714-1-haojiang@stu.pku.edu.cn>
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
	protocol="application/pgp-signature"; boundary="Cn6+tNbpGf61VTHW"
Content-Disposition: inline
In-Reply-To: <20261212092952.2753714-1-haojiang@stu.pku.edu.cn>
X-Cookie: snafu = Situation Normal All F%$*ed up


--Cn6+tNbpGf61VTHW
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sat, Dec 12, 2026 at 05:29:52PM +0800, Hao Jiang wrote:
> imx_rpmsg_pcm_remove() destroys the workqueue that probe() allocated while
> the ASoC component registered by devm_snd_soc_register_component() is still
> registered.  The component is only unregistered by devres after remove()
> returns, and that unregistration leads to snd_soc_unbind_card() and then

This doesn't apply against current code, please check and resend.

--Cn6+tNbpGf61VTHW
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCax0nEwAKCRAv73Ows9A4
iTiEAQDy2YgOXRpc7x8BzVFZBuZ198BwB1kXHCOW/Z+pITnAtwEA4yD7uzyQ5e4l
gTecTfDnhwohOtmYyYh8BnMn8TtRvAM=
=xhh3
-----END PGP SIGNATURE-----

--Cn6+tNbpGf61VTHW--
