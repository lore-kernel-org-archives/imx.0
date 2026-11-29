Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795981403;
	b=qkxL9EwmCG9XRXO+VM36qI+OBfyarcIARwuoQgUTD7ic8KHDfUWw5TLagjhJy9dM0ORG
	 zXU9yGM29rI1K1EOdzCkQNL5h8KnG+E8U1DCTENZsCXncyzGae1uMg0HXpnOTs3zh+mIU
	 NNM5MqfNdpQ6Hbqz59igbCa6F3o/gJYDKYQQ6oZc9uiQvQKA/tnJUFNQ2McnXGY2YpPE2
	 GeeeNbx1Txq8FkiXkDICjowBWfqTT2O77GW0v2V85UKOoejlwDwujbTTzOG7Ah4bL9ixZ
	 xCKlTi/T+BMixVbQ9OWBWPs9yot6odiCZQ/Fga0VXLrZ2H2SjrU+bXVm6Z2KcP4qzNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795981403;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=9dxf8SQuUucDPVik9DNidKbQaFsZkM8e5Ql4X+R9N9M=;
	b=NOvMRDNJDdhIJi9H28NTDRSvI8zbGpdAqlVrJhwRs/UYkf55bIZ51oA6oV+NafwIX3R2
	 lZ/6OBbookG9tJHhPruOHQsX3QobwCB74VHxmn8iZQBlkS3/pQOUNHjzjaD8ioybzhtV9
	 pWds2yH9xcax5HhbOxlobJfDfsQ5wY3ZVltfrKyAn8gKaQmlSrFfUd1cs1WnSgfWoIyOq
	 ML31XTOOPOUuYXbvdFkuWh3S0XHW4yXoUAoleCLVBqlJlI4zLEKa/9n1yJP0iMNdpZ1v5
	 gPj7Gl9G4L2uK6RA3DDlTEdQY2+YrwGfBSWrdRzsD2Q/G4ZmrScxpg6rIdrVrpBrPuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHqUOIyz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211A2606A323
	for <imx@lists.linux.dev>; Sun, 29 Nov 2026 19:43:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHqUOIyz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 241B01F000C1;
	Sun, 29 Nov 2026 19:43:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795981402;
	bh=9dxf8SQuUucDPVik9DNidKbQaFsZkM8e5Ql4X+R9N9M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WHqUOIyzNSgNLRXABIjC1Tm8EvfUTMLM8hH7bX+gCIPPZeKsy8neCI8uVeJ3sEgv4
	 5JYcE6/khGTbkDVwtx6jSCmMF8dXvsXZQ2+v2nsa1MrSn0mxQmPZikCtFdnPLL5O5+
	 WD6QptryMNBqhGkM/4VAmac7auZD1znnRx/LoIO2/LzZcYr6iTOd9tO9RRBlxLbk/Q
	 uVR6Za4ZhteQQPwB9J+VjBzHSG14MsXsnoiaonruLd3L7TVTGWbBnXAYW872szCPa9
	 imcb88m/Dm1i7Gmgdic5RZnYMjgyUmEUd353aNpkbzSwXE5+iI6P9BRNMR6ZEEOGkL
	 BN/aJT08YW8kw==
Message-ID: <sashiko-outbox-239979@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] pmdomain: imx: gpc: Abort power-on on reset clock
 failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiawen Liu" <liu1298662399@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <179598034233.2.15063208684049946861.pattern-ext-127.22@gmail.com>
References: <179598034233.2.15063208684049946861.pattern-ext-127.22@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 19:43:21 +0000
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found no new issues
in this patch, but noticed 1 related pre-existing issue it does not
introduce:
- [Critical] pmdomain: imx-gpc: use-after-free in imx_gpc_remove() [1]
--

commit 314d832218e82ea8e0176b8a53e992fc9028e2c4
Author: Jiawen Liu <liu1298662399@gmail.com>

pmdomain: imx: gpc: Abort power-on on reset clock failure

This commit aborts domain power-on in imx6_pm_domain_power_on() if
clk_prepare_enable() fails, unwinding enabled clocks and the domain supply
regulator and propagating the error to both DT initialization paths.

> diff --git a/drivers/pmdomain/imx/gpc.c b/drivers/pmdomain/imx/gpc.c
> index e0027459ad588..5e70997eb135b 100644
> --- a/drivers/pmdomain/imx/gpc.c
> +++ b/drivers/pmdomain/imx/gpc.c

[ ... ]

> @@ -394,6 +411,7 @@ static int imx_gpc_old_dt_init(struct device *dev, st=
ruct regmap *regmap,
>  genpd_err:
>  	for (i =3D 0; i < num_domains; i++)
>  		pm_genpd_remove(&imx_gpc_domains[i].base);
> +put_clocks:
>  	imx_pgc_put_clocks(&imx_gpc_domains[GPC_PGC_DOMAIN_PU]);
>  clk_err:
>  	return ret;

[Severity: Critical]
This problem wasn't introduced by this patch, but in the paired teardown
path imx_gpc_remove() [1], can an early return when pm_genpd_remove()
fails leave imx_gpc_domains[] registered after devm resources are freed?

drivers/pmdomain/imx/gpc.c:imx_gpc_remove() {
    ...
		while (num_domains--) {
			ret =3D pm_genpd_remove(&imx_gpc_domains[num_domains].base);
			if (ret) {
				dev_err(&pdev->dev,
					"Failed to remove %s power domain (%pe)\n",
					imx_gpc_domains[num_domains].base.name,
					ERR_PTR(ret));
				return;
			}

			if (num_domains =3D=3D GPC_PGC_DOMAIN_PU)
				imx_pgc_put_clocks(&imx_gpc_domains[num_domains]);
		}
    ...
}

Because imx_gpc_remove() returns void, returning early does not abort device
unbind.  The driver core still releases devm-managed resources such as the
domain regmap and supply regulator, so later genpd operations on the
remaining registered domains can trigger a use-after-free, and the PU domain
clocks are leaked.

[1] https://sashiko.dev/#/bug/linux-dc541c69-9965-4302-ab98-59f2bf3c23ca

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179598034233.2.1506=
3208684049946861.pattern-ext-127.22@gmail.com?part=3D1
