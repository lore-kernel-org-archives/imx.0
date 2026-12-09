Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810885;
	b=vqzR4xzjYRyoHZMDwVBXSjsWaUd6ZnFtDC5civ/cjXgro29e133s5MYLKKNXlEBio0yr
	 UTAhyyKe8Pb+U5OS0dpyZFMG0Zw7NZ1LhOdNCw8sLQQaesBFqJfGGsgeTNxJwWSaDIB4A
	 wWpoPuEPa/6wuz0j9T4uI8mUEQLqdXfmpI9Vc1YrI0nl5LNmc8+q6yahWOTJLpqEaEosv
	 wTrEiBrj5R/fZ+7bD851DV4e+thUbJEf66TzGUl414/momaywI33gIsyoUtkv4rKdWW8V
	 A+KphRbOdp7QypiRB6i67JfUZPcoSUmyFss2FiovSVDFPl/kn2GmJxj1lIw5+pj7AjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=btIE9EzhlZjiD2+0tDsgCBr22o/yUGq5fnCS8ucvfxk=;
	b=pbLsbQCs2p8QPZNcvj28POJWPeP/hVselt1LSMJ0fXLcLDBtByIlYGudcimEWFHiAoLU
	 hNyEfrkFcfKTp+BDECUVS1UY6Raw+Br6XJqJP5ucVExIlT4TVId7xin9qP1kPQ1XCoPD1
	 l/kIl20ziCf3dGtLTS17+zaZ8HvrIcdzcY99hDaU53mYO4DkLJP+9CrnFfzUuqXENOmob
	 nRlTDQ5Q57Iv7j9lxlMNu/oyJ2JK5dR0tjKY/h9FpFE+4oCKYvXPkgI0r+QSvVfieQK7G
	 wfrMqgznyJtG8/GdRci5UIUhXIymgT1Tl4wHPykdeghaNrTt8HnU0la1UHGpKH/dckA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lz0mH1Dh;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33CC3606A31D
	for <imx@lists.linux.dev>; Wed,  9 Dec 2026 10:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33CC3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lz0mH1Dh
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso1048828f8f.1
        for <imx@lists.linux.dev>; Wed, 09 Dec 2026 02:08:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796810882; x=1797415682; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=btIE9EzhlZjiD2+0tDsgCBr22o/yUGq5fnCS8ucvfxk=;
        b=lz0mH1DhCGhILL+WxWzj5xdVZaP+yuwGH5/yx2O85y+uuHDwGthrlSb1N7HYa2f4xK
         I3EuQqFcb7B/bbme6UsmvBmQ4SH4CMiYqBA5NaEG5/siY6RSZp/+JbcH3499B+GUmuhd
         3ZzhlrXCtIPPwTKiu9O8bLNu+TQzpogFqyeFKg2vuKN3QqsAbtbd00y8Zm7GYP+PhofM
         wFTyjSbwqGMH8ZCAhmlaUSGfsEOzYesEG3lGsOSZa2iDixQC7aF4bZyxRVkKSr7DXNe8
         h7UMln8wnuzmVb1ZkaHI37x1adESeERi/Cz/GHI3bKe3hwfWxESZlc/sMftABhgaEgi9
         /V7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810882; x=1797415682;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=btIE9EzhlZjiD2+0tDsgCBr22o/yUGq5fnCS8ucvfxk=;
        b=bVWf4T3LB6WmubXlw6h+TkpRhZ2Gkplg4jbj0VqHyPuG4A3r//Gmz8Lz+quq+n+jHk
         n3+jMoAOlhrElPJPtvrLxXITlqn6oeoH3fCyeBDpOvOAwL45ETENwBQsauMCzGjQkDy9
         krXLaMMVMGHBnTRaKfoykKsNKQsgunF0wXL2Ln5gnXPPtZ1/Lbrc1GTIPRUybYJQDpZs
         3zC8toTu72kJ2mVfEsL8qn1bQDqN4HU0Hoklt0EmhAyzFBCtU//5mobbX5XgEqFLFUnv
         sTBhcTzWdhfCURfPF/mQiSLnDQC5Ub5s4iteY5L4CS2QKdRwSlljPN1bwU8aFjr2y3mN
         US5Q==
X-Forwarded-Encrypted: i=1; AL+hErHB30I1L1xjM/tPtUG11PPZkZWfXUEFy6i0U8TkwTHwKZmhAv/zIw3NLu/t4mKmveLTaSQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uGtAT7TattdEj8rDb15Mau2N/Ace9UkfWewnwSzTmgb57HUdTjg
	PEZYyQpQmQ7w4tEcnyy8eBo7lGHJGo8jA5YJlZIiijRsxDB9eDW11YXoKw2ei1xILWw=
X-Gm-Gg: AZFdTZcuonsBXOadeKcPpCWqzva3Nevs7+7TSG2UxeNfRPj1h28BbmW+wQKBiG6EpNN
	CZ0BIOQyhsJO4ONgmqkHPclB6KPSy33LB1tj5dPP1aCDeEKHlbfHWBQuifR/shwcRAqjQVyZuss
	THBNg9R2iMS/cxMO03toNyt7L0+8Xp0pqYIBibbvbhmillOC8mvURfucEfmmQvjTsgDl4BSosXG
	m+SN5Z5qvEN7eSIaHAPewOjVBEZUvGs3oVupNgDQ4AgHX8ewpTqnls3zy9wzIR4a1wo7MYer9CN
	gC1buVV33WTvveWHyZGTNk/rNDiUDo4w2Rb5Leo67u0lCI6noqlR/tVfrLYBGADjBad7q+bTWXs
	eqPuyF1nfdKf1P5v3dLWDG8xuaIvgDO9dxjBOdL1QqPGgeclsMHcd8+4i2Q111x2wMauJRE4st2
	GapActnUw9xU1mqbTmHKbRS8pJH1rKBN1Box5PiPVbwxdLX2ldn+/8U77jWrdA08XclbGuQ7x9X
	0kppg695MrjqypUm9APv3LQCc1DJZYcyawEr/hBIkjoHSFSxKaqSrparefV2yCyrSP8ZqBMqvVM
	Ucj9Hwi+JBlMnEBa0S9P9MfU93pH9WJY6RNkhgytz42YRHhF08GYUqGEOt53BthkewhNoAzGMUZ
	Tu40iFK/nFSnekR8ObmyLq4oWyrVYR+duGIMl
X-Received: by 2002:a05:6000:4310:b0:4d0:3569:698e with SMTP id ffacd0b85a97d-4e04622ee80mr3892853f8f.7.1796810882456;
        Wed, 09 Dec 2026 02:08:02 -0800 (PST)
Received: from localhost (p200300f65f125a08a4473fdbf8a76269.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:a447:3fdb:f8a7:6269])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e027be5a54sm5423872f8f.11.2026.12.09.02.08.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:08:01 -0800 (PST)
Date: Wed, 9 Dec 2026 11:07:59 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>
To: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Ajay Neeli <ajay.neeli@amd.com>, Christian Marangi <ansuelsmth@gmail.com>, 
	Josua Mayer <josua@solid-run.com>, Enrico Zanda <e.zanda1@gmail.com>, 
	Andi Shyti <andi.shyti@kernel.org>, Abdurrahman Hussain <abdurrahman@nexthop.ai>, 
	linux-i2c@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, imx@lists.linux.dev, openbmc@lists.ozlabs.org, 
	linux-omap@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, Codrin Ciubotariu <codrin.ciubotariu@microchip.com>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Claudiu Beznea <claudiu.beznea@tuxon.dev>, Michal Simek <michal.simek@amd.com>, 
	Jochen Friedrich <jochen@scram.de>, Bartosz Golaszewski <brgl@kernel.org>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Nirujogi Pratap <pratap.nirujogi@amd.com>, 
	Bin Du <bin.du@amd.com>, Paul Cercueil <paul@crapouillou.net>, Stefan Roese <sr@denx.de>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>, 
	Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, 
	Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, 
	Peter Korsgaard <peter@korsgaard.com>, Andrew Lunn <andrew@lunn.ch>, 
	Aaro Koskinen <aaro.koskinen@iki.fi>, Janusz Krzysztofik <jmkrzyszt@gmail.com>, 
	Tony Lindgren <tony@atomide.com>, Andreas Kemnade <andreas@kemnade.info>, 
	Kevin Hilman <khilman@baylibre.com>, Roger Quadros <rogerq@kernel.org>, Vignesh R <vigneshr@ti.com>, 
	Heiko Stuebner <heiko@sntech.de>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>, 
	Alain Volmat <alain.volmat@foss.st.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Ard Biesheuvel <ardb@kernel.org>
Subject: Re: [PATCH v1 1/1] i2c: drivers: Use HZ_PER_MHZ and KHZ_PER_MHZ in
 the drivers
Message-ID: <axkmC28zw2eCITcj@monoceros>
References: <20261207174635.4006558-1-andriy.shevchenko@linux.intel.com>
 <179673403185.1250497.15124791351020476700.b4-review@b4>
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
	protocol="application/pgp-signature"; boundary="sf6oh6uusqbf3gh7"
Content-Disposition: inline
In-Reply-To: <179673403185.1250497.15124791351020476700.b4-review@b4>


--sf6oh6uusqbf3gh7
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v1 1/1] i2c: drivers: Use HZ_PER_MHZ and KHZ_PER_MHZ in
 the drivers
MIME-Version: 1.0

Hello Thomas,

On Tue, Dec 08, 2026 at 01:47:11PM +0100, Thomas Richard (congatec GmbH) wr=
ote:
> > [stripped 6 lines of commit log]
> >
> > [stripped 99 lines of patch content that is irrelevant to this mail]
> > diff --git a/drivers/i2c/busses/i2c-cgbc.c b/drivers/i2c/busses/i2c-cgb=
c.c
> > index 164be9b99eb3..5f599637275d 100644
> > --- a/drivers/i2c/busses/i2c-cgbc.c
> > +++ b/drivers/i2c/busses/i2c-cgbc.c
> > [stripped 52 lines of changes to i2c-cgbc.c]
> > [stripped another 749 lines of irrelevant patch content
>=20
> Reviewed-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com> =
# i2c-cgbc.c

It's not helpful to keep the complete patch (touching 24 files) just to
add a R-b line for a single file not even near the reviewed file. Please
strip your replies in the future, that saves precious internet bits and
(more importantly) allows all the readers of your reply to quick get
your intention without scrolling through over 800 lines to find your new
content.

If you want keep the diff for i2c-cgbc.c that's fine for me, but the parts
that you don't refer to should definitively get dropped on reply.

Thanks
Uwe

--sf6oh6uusqbf3gh7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsZKHwACgkQj4D7WH0S
/k6wSwf/aTVdlNSpxIE4PvB7QCqYtabuM9CWen3AgJg/L6hlyRYzmx3k/sMvDMDW
OQkQu7kXOOuWlZ2JabZ6El0lS8kv39xoBEMWU8MedhHtxOjen2iNWvGwMwdRffOh
2BGyJXvAimDHxgya6RaKn0aY39ktpwJ3is5JnbnpD43BxKtaFkxu+Z5bpv/Z9XvH
bqbK2CnmtNOTXvTep8Poszrw61A4Zzp1kfGKaqimr9VYqd1qlRDqgb40yX6hhNwt
FR5TADfO3QbF3VFPPd/EveYQMyiYrTV4dPmrf1vyT29McKC4XocrGuQxOi+Ocj9t
v6G4tPE+RfHDhn5Peldm+Uys15SyNQ==
=uOCk
-----END PGP SIGNATURE-----

--sf6oh6uusqbf3gh7--
