Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838156;
	b=BctkQj/FBqEZTrPBdvx5F8NBea6k62fPat59wWzriWdWIPHeRYRT5ktkeN1WDaF8Cb/k
	 wxixy+TmfLkcmUooGq9Vu0FgAaHE2dqnDm/dmvfpTGIPvVOXHbmXOnZFeLev4UqtVljgY
	 0a4U4qzhxIF4Cy2W29MwX3jK/c9lymde0DNh6NBY//w8IMknS4hl4JWboS1qtWhhcgrDS
	 +G+cYlCb38bDaOgfTMwjVU6VIyqi+aaX9DI27RqmNRgJtGxptS/OIiKdwJUSa95LJLDpB
	 rKmlRA9xdUboR9usywysPonNk1ZA6US11VhJaJmB5laLUrUzlbRDcwOxenivYdgmMuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838156;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V2yC/wVsFKwUO333OuH8ephjtdWGWM0z/ura499lXI8=;
	b=v95r6+BsI/P/B9U5yWhEtGs4YcGsITMqVyJPbQ9JRzRLcFR4+1b9/qo0VainSILYL5DN
	 lBXHZh6Jc/mRciq/h4GkstOLyDWeLc9Uvs+XA0czAT0oH8NXpi+2fKxeNaBD8FzEhoI1/
	 x+0nkwAX1lZdij+T2QuhlHXIr3FTNzZyu4Ro7q58IIyIsuW8aMUSB0O4PNUeDWGjRE1Ft
	 24wFY4lHTlz6RA3TtniGwEBuzkxk2Z6QtIlrR0Zdvm3u69IYtEHfiF1HVLBHEQhZh8HjZ
	 21x/22pABrMprCkZ73apWo5y4EA2XQM38z6S+tY8kDPA85826Y8KZFlSiCaKT3hTutw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JSc2ZQgK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D52CA606A31D;
	Wed,  9 Dec 2026 17:42:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JSc2ZQgK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A1E51F0092B;
	Wed,  9 Dec 2026 17:42:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796838156;
	bh=V2yC/wVsFKwUO333OuH8ephjtdWGWM0z/ura499lXI8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JSc2ZQgKwxqbh+xL/95KVmoJlbwhSK/gAg44199pXRONrp4h87bonw4g3dFgnkphk
	 2AnQIi5VTTFAjlgZDEcowUKdLb3ty/zklvMADDvRz1jb1B1I0789VD7rzoVQPTCHHo
	 j9vCeGJJTyOUMmT1peL0rbqN7/LURLQe6TeztDHNrMEiBT/iYvnZfwuFcrFU6rlH6i
	 inQOS73YmWVOU03FIX7sZYOIClhty0BROQRS6qWBz0GRhV2RkNHTC69WuTPUZASgqM
	 HX216hKzZwqK3v//sRYzgKp52ACKxDFj+JOT3c9OIpbvvMDULBryy8iOyqe3sndb1a
	 anhVfsNC6iE/g==
Message-ID: <sashiko-outbox-259308@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/2] mfd: mxs-lradc: Convert to
 devm_clk_get_enabled()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabio Estevam" <festevam@gmail.com>
Cc: mfd@lists.linux.dev, imx@lists.linux.dev, Frank.Li@kernel.org, lee@kernel.org
In-Reply-To: <20261209172634.330445-2-festevam@gmail.com>
References: <20261209172634.330445-1-festevam@gmail.com>
 <20261209172634.330445-2-festevam@gmail.com>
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
Date: Wed, 09 Dec 2026 17:42:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mfd: mxs-lradc: unused write-only clk field left in struct
  mxs_lradc
--

commit 4a1b2b8441fdf4cb31454b95b775fbfdb7573b76
Author: Fabio Estevam <festevam@gmail.com>

mfd: mxs-lradc: Convert to devm_clk_get_enabled()

This commit converts the LRADC clock acquisition in mxs_lradc_probe() to
devm_clk_get_enabled() and removes the manual clk_disable_unprepare()
cleanup paths and mxs_lradc_remove().

> diff --git a/drivers/mfd/mxs-lradc.c b/drivers/mfd/mxs-lradc.c
> index aa55f88399ef3..c3dd2d80e7f11 100644
> --- a/drivers/mfd/mxs-lradc.c
> +++ b/drivers/mfd/mxs-lradc.c
> @@ -160,17 +160,10 @@ static int mxs_lradc_probe(struct platform_device *=
pdev)
>  	if (IS_ERR(lradc->base))
>  		return PTR_ERR(lradc->base);
> =20
> -	lradc->clk =3D devm_clk_get(&pdev->dev, NULL);
> -	if (IS_ERR(lradc->clk)) {
> -		dev_err(dev, "Failed to get the delay unit clock\n");
> -		return PTR_ERR(lradc->clk);
> -	}
> -
> -	ret =3D clk_prepare_enable(lradc->clk);
> -	if (ret) {
> -		dev_err(dev, "Failed to enable the delay unit clock\n");
> -		return ret;
> -	}
> +	lradc->clk =3D devm_clk_get_enabled(dev, NULL);
> +	if (IS_ERR(lradc->clk))
> +		return dev_err_probe(dev, PTR_ERR(lradc->clk),
> +				     "Failed to get and enable the delay unit clock\n");

[Severity: Low]
Can mxs_lradc_probe() use a local struct clk pointer here and remove the
clk member (and its @clk kernel-doc entry) from struct mxs_lradc in
include/linux/mfd/mxs-lradc.h?

With mxs_lradc_remove() gone, lradc->clk is never read again in this
driver or in either child driver, leaving a write-only field in the
shared MFD struct.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209172634.3304=
45-1-festevam@gmail.com?part=3D2
