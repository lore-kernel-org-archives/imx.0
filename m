Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537424;
	b=dzw4Y8n2fGImplYF0SUl5dMUlp+C2zC1uM84R3PY4eoYDqjAfDq0dYnxltu8b61vBNPX
	 WN/oFo2yWNYgfRHe6Uuc+D/P8eTSz2u90HhpkK0wf6EwYeTnpGLJV0TXVIz2RmnY6oLuK
	 9dzTkj9uDiJOwe27VqGkmOTPlw+ORug88zhbKGaH4P0oyqbHAr3/J0g6F85gKxZ6yYaqe
	 HPz2/YYNpKjGVcdCc6FSzua9MOK46dXOFaQA6lEC2xSTMnLKqPZXjVApk8VOfK1/Y5Xf5
	 hDBUhFJiwlDt4T8bWELDZ+I97ME+WdDpBYa7FjusTijQFi3zf6IBqRCUlB8SdsipTjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537424;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=es8Olezvk1HxiB+CmUMJVPbm8TYfWLky6h7aCBG4Yqw=;
	b=uevODxK7KnEWBFAWm+dEAKRnWCij5To3lNLH53nHJmj46EHU4cQPXzPDficTCVtwosh0
	 q2WDpLSYy2XamGLj5MykKm0SO+EMXGrKs0BFPu1X9b2hFo6Oyt+NDWCBOFesKAKxoqlHl
	 ULkgXBnMKeOqLicgQAgsj/WUxyHsqtHNFC3RlaY6EL3ZWAQx+2osaCubMGaKgwYrjoVik
	 0sVe3a+5tpCQ72+0NpnVyL5q88/FuDZ5siI+NfdixriAdHeIuh6/QNPROw2EmJmyiwtU3
	 2r9vR32vsjTtE3uwTsc4UZEa7hHsreXrBLW+2OKO3SRB0XOlYVXH4ocqmURG9KbAVSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aTw0UqTX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7925F606A31D;
	Thu, 17 Dec 2026 19:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aTw0UqTX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE7A11F000D9;
	Thu, 17 Dec 2026 19:57:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537424;
	bh=es8Olezvk1HxiB+CmUMJVPbm8TYfWLky6h7aCBG4Yqw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aTw0UqTXILUjaCYhPX7ZFUZcONH85ktBWK3ifvzpEsdACSoMDULEpeojTh2bRdipq
	 3lNBENbGzJhz08B/5QpwEKVWXdDJ+m/LozWpwdtnx6i1RE9GF+CGK9T8Httwuifg9H
	 /+8Rou1N6bIHqUK10OJEZXw43AfCXahlXad6AX0bLIHSlVAHFVzih3B+BrpiUrWK97
	 HzX6+yYynTKXsaTEBSQyL23u6Yp+TgzPtlre/h03VW024q3L+1lUDa8YvB/t8z6O1X
	 kfXDPTi17z+qEs6oysprvvM16P8o5Q88ozWYA9UYAnA6o5oKYsFx0C0iXp8NxPV0YV
	 sArQG0YvdRhHQ==
Date: Thu, 17 Dec 2026 19:56:59 +0000
From: Conor Dooley <conor@kernel.org>
To: Ilko Iliev <iliev@ronetix.at>
Cc: Frank.Li@nxp.com, s.hauer@pengutronix.de, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, kernel@pengutronix.de,
	festevam@gmail.com, devicetree@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: arm: fsl: Add Ronetix RNX-iMX93-SMARC
Message-ID: <20261217-unhelpful-mouse-5c1974fc99ec@spud>
References: <20261217170004.835405-1-iliev@ronetix.at>
 <20261217170004.835405-2-iliev@ronetix.at>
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
	protocol="application/pgp-signature"; boundary="IC3fKtIwHoslLSyi"
Content-Disposition: inline
In-Reply-To: <20261217170004.835405-2-iliev@ronetix.at>

--IC3fKtIwHoslLSyi
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--IC3fKtIwHoslLSyi
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayQ+iwAKCRB4tDGHoIJi
0qq4AQD+90dBr/nUnuovUHvEcIc6BRPeDKkQAQxxW960yPz/LAEAwLThG4AUW8KQ
f01ox1hgjmjAZsDERz2jwcGxv1bMpQo=
=vX5u
-----END PGP SIGNATURE-----

--IC3fKtIwHoslLSyi--
