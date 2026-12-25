Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798187403;
	b=fNkNt5rAWpmIGLwGlyDFr8sWidHzsGZ9ojYNUt3LYX162c4Qn50mr2TIy5zVztmJT5JS
	 akh/ockA9sXJTjqWGBbL0vjEd9LupJ2AqiXH2tkWWqzhWAm5ipn6U8spajl+4NHSwcBUy
	 vJtULRv+u5FOxtYiNmXYeWpQxO115LzPJ4CmvTWrMXH/8zC6NwspCspHBp0gPEt7B63di
	 4kq5nv5ebIZ031HCedF/ViiG/C7bhtG963WAFjWC5p48+nAsBsrq3LT6CFpxiPwzwWUhr
	 iPVqoaltoNaYFOxmDzi/NRHRlQR5tKjv1MZH8NVfep4VahuCxn56PXLaLb9QorKny0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798187403;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QI+voDrrLaoF7W22/DLjuUGw7CR22uuB5HE6LZaNvws=;
	b=Vh9P7uQRmXrQq8q1AWdbOh1UcvHJmiRWK/hdbUfjSPLjn7E1NQ6HVva4xIya01YWiYO4
	 D7hvfW1Yse6au9SfFwB2kx+E4/pr+X3GGeDFXi315adHtETPdWufg0u4lBuXrFD6qRRW7
	 Kj549vvoqJLMKN9A9RaR5MpJlJhm4sg+DF/ogt1flIEEzeEUxakHxqO7tm+KWpTdYQlVE
	 9nkx6G2AzcuhZXwVaufp2Gf244yM/fcgG2rRP3NWRAnMUzKNe48l0yomLe6gGEyh2ccKz
	 cgux2QxUcPuZsV/Q1tv8X0Akv84zl2scmGAvgizvyU0ErdBQIlVzy2VYPsI4SlwaC8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKnHOSDV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D44606A31A;
	Fri, 25 Dec 2026 08:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKnHOSDV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C5FF1F000D9;
	Fri, 25 Dec 2026 08:30:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798187403;
	bh=QI+voDrrLaoF7W22/DLjuUGw7CR22uuB5HE6LZaNvws=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DKnHOSDVPvJONauXfUuIrv20W022+EuVX6GEaJcpX9syQScsyJIqdWwA91/wHhC7z
	 fWuXUQFnGgvK4MMyeMj/m9O1J+8TExhIjRVVZ8AzWfYT18AUvIeyJaStu24cNQ8BIl
	 izKffmLHyWq9rTi3j1KXhLsu/p2nEZ6qMJDB94OOf7KUzlbU9FmAPP+S8n6RwZMrtS
	 Op3rK6zbvXJ0coJOU/R0Emf7m3SRfwTltToyZSZOVzkwt3Bs2hPeFrR2Zd+mDqCYny
	 85EBnbeSP5MkxyDeR08PMAL6Fh3oWkJOky8NrDTvIyDb1oeFW2WC22cUOwJ0Db+Qg2
	 wtVCvQLCabq9g==
Message-ID: <sashiko-outbox-288066@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/8] ASoC: jack: Balance IRQ wake references on GPIO
 teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chancel Liu" <chancel.liu@oss.nxp.com>
Cc: linux-sound@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261225-for-next-v1-2-2fb051092f4e@nxp.com>
References: <20261225-for-next-v1-0-2fb051092f4e@nxp.com>
 <20261225-for-next-v1-2-2fb051092f4e@nxp.com>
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
Date: Fri, 25 Dec 2026 08:30:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: missing Fixes trailer for commit 7887ab3a274d
--

commit 98e9c55273a00a693d11409887a283dffb37a429
Author: Chancel Liu <chancel.liu@nxp.com>

> ASoC: jack: Balance IRQ wake references on GPIO teardown
>
> Freeing the IRQ does not drop the wake reference obtained when jack
> GPIO detection starts. Repeated setup and teardown can accumulate
> wake references on the IRQ.
>
> Track whether enabling wake succeeded and drop that reference before
> freeing the IRQ. Keep jack detection working if enabling wake fails.
>
> Signed-off-by: Chancel Liu <chancel.liu@nxp.com>

[Severity: Low]
This fixes an unbalanced IRQ wake reference count introduced when GPIO
jack wake support was added.  Should this include:

  Fixes: 7887ab3a274d ("ASoC: Allow GPIO jack detection to be configured as=
 a wake source")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-for-next-v=
1-0-2fb051092f4e@nxp.com?part=3D2
