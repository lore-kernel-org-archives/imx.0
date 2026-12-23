Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007422;
	b=o0mbhcssm6kvXvQQoCio/DH2BjGzF6PHuYCht26+VC/QNr6+da947iKDFKRNat3s126I
	 6zpQpsL1bpg/zbvrRaBJQFjRF8U0DeWq6WfPlZpMZzZAjzflu2tL7zC9pj9h/C9nBz3Y2
	 T+XuykC6RgQajOhB1O1Jj8zZiFCar1JIC4vbFG7ZEXJPerDDhm2tqxDLhGj29gDzCKYSH
	 +M/sRq5T5CLj/WMKZdIHHG1kTyCZdmZY3452VtiVulrQvUKT16hK0EqVS4Sucx2vqgOu3
	 Zc0SbaIZLei82AtOOunUCJ2S1xFVmDmhAWKg9iy5+ATYge6dZ54JQn047k1WOKpvmkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007422;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yRpU2ifo/ggnj0fHohKyMy2KbZGYheiebiLTUB4kqzQ=;
	b=k5Ekk9DPqLSUw7R/PoMOTdOYtlewCgE4/y7SWx1r8Ewa8gvcM4DXag89Hy0R3eg4m3TS
	 iawB1N7WdbJJEKawsgtl6bDE9scItAIYUwH6TO6Q9wUiHfuGdEa1gamQID11QQxGoJMBY
	 0bN4/Fqz6Fsqhizum+jSWHOk4HshpQilNw5bo1Vr5GpmBO5ry2TtC5PpEHUHBhDyAP2TH
	 LvsvvObVfOzhN5DmSk+Etn8j/XJ5VRAoBzy6leW865tKb1a9uwTm3Bl0QZQE8EgIUu1Pm
	 Od8srC0J42Lm8EnLR76mrgo0auLRqedRXh0xhu8akWXsBmmZB2I2iDa9LA4R0uUflQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S8VXnWkH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E711606A31A
	for <imx@lists.linux.dev>; Wed, 23 Dec 2026 06:30:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S8VXnWkH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FC111F000DA;
	Wed, 23 Dec 2026 06:30:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798007421;
	bh=yRpU2ifo/ggnj0fHohKyMy2KbZGYheiebiLTUB4kqzQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S8VXnWkHDNzGgpeknaEpXRZ+Xtpp1jOzz75yrDWwHX9K3gPacx8Ne07CzivmN2O6n
	 HGJOQYw8GEqJgdyQeVKntOl9kQ4dM81N1wj5/liL+Xk9DA/7niSzkW1SgsLY+Kmfro
	 cdXcnFr6H415R1XR+jU9GXKktB3XR6kTyAlEKmB9+bLbua5pZKJwTMLErirk9RCELS
	 b7qwkSk+4+HAjRJFAOWPoHI3Ea5BXxGPDZDfyIC7IozIDRYXmTNBckOvxjuF2ecSRn
	 nPmisKA2wngKhmqiBFr+GgdM2xiEjMyzVWXcLG5XGSbbfqqWW6+8CGNdmQJ6IZUufP
	 XSQGNiVCTxIGw==
Message-ID: <sashiko-outbox-285646@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] pmdomain: imx: gpc: Unregister the domain devices
 on errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuho Choi" <oss.patchbox@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261223061723.2810326-5-oss.patchbox@gmail.com>
References: <20261223061723.2810326-4-oss.patchbox@gmail.com>
 <20261223061723.2810326-5-oss.patchbox@gmail.com>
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
Date: Wed, 23 Dec 2026 06:30:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] pmdomain: imx: UAF of genpd in imx_gpc_unregister_domain() on
  -EBUSY
--

commit 2076c3ee21171dff1ffa7471eac1ea3014f562ef
Author: Yuho Choi <oss.patchbox@gmail.com>

pmdomain: imx: gpc: Unregister the domain devices on errors

This commit registers a devm action in imx_gpc_probe() to unregister each
child PGC platform device on probe failure or driver unbind.

> diff --git a/drivers/pmdomain/imx/gpc.c b/drivers/pmdomain/imx/gpc.c
> index 5e70997eb135b..30c52b1fc31a6 100644
> --- a/drivers/pmdomain/imx/gpc.c
> +++ b/drivers/pmdomain/imx/gpc.c
> @@ -417,6 +417,11 @@ static int imx_gpc_old_dt_init(struct device *dev, s=
truct regmap *regmap,
>  	return ret;
>  }
> =20
> +static void imx_gpc_unregister_domain(void *pd_pdev)
> +{
> +	platform_device_unregister(pd_pdev);
> +}
> +
>  static int imx_gpc_probe(struct platform_device *pdev)
>  {
>  	const struct imx_gpc_dt_data *of_id_data =3D device_get_match_data(&pde=
v->dev);
> @@ -512,6 +517,12 @@ static int imx_gpc_probe(struct platform_device *pde=
v)
>  				platform_device_put(pd_pdev);
>  				return ret;
>  			}
> +
> +			ret =3D devm_add_action_or_reset(&pdev->dev,
> +						       imx_gpc_unregister_domain,
> +						       pd_pdev);
> +			if (ret)
> +				return ret;
>  		}
>  	}

[Severity: High]
Can unregistering pd_pdev here cause a use-after-free of domain->base when
the driver is unbound?

When imx-gpc is unbound via sysfs while a consumer is still attached to a
PGC domain, imx_pgc_power_domain_remove() calls pm_genpd_remove() and
ignores its return value.  Because genpd->device_count is non-zero,
genpd_remove() returns -EBUSY and leaves domain->base on gpd_list.

On i.MX6, imx_gpc_init() creates the IRQ domain on the GPC node and leaves
FWNODE_FLAG_INITIALIZED set, so fw_devlink drops the supplier links to
child PGC domains and consumers stay attached across unbind.

platform_device_unregister() then drops the last reference to pd_pdev, and
platform_device_release() frees pd_pdev->dev.platform_data, which embeds
domain->base.  Subsequent gpd_list traversals or consumer PM transitions
then access the freed generic_pm_domain.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223061723.2810=
326-4-oss.patchbox@gmail.com?part=3D1
