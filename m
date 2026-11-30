Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026539;
	b=bfbNog2vY7jPOGAE2weG8wuY5bWrTFufiwQvlp8vC8li3qTwrf7dRHDs6nZKpD1XmMqG
	 6hP2J8z5/JToKkfC39B8qPLwI6ZZ16H1Pn32+QBQfisNdzyWkSkamjFA2DX2y20Yjs4Q8
	 EW68GjohPt9HQcpCDjE0QK+FBspWTgIMPxIjubntHRi4+MNW5zF4dO6rb1YpXvRN8EeEq
	 FOGBpdVNqU/hTy8OLIxGM6PtBnJioXGGk7mKpa52N5uNG0AuIZVXa/UuFt1bXdLwtnjR8
	 Dcpd/pkNtbF2yrnTjP0qPsjDWwzOARz9D2hmO06uQfqRJwoCOU7DX7b4b61Tue9lY7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026539;
	h=DMARC-Filter:Received:DKIM-Signature:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:In-Reply-To:References:Subject:From:Cc:To:
	 Date:Message-ID:User-Agent;
	bh=ctSYSoK5UHhgNI+cniSdffWPUM2uXt8bZtmxrXtcZXo=;
	b=jQCrtkJJpWuFmvZrruWUIZVXI1D8Y+QKhD9MulGIlrg39L1AcOp/jeqaRqBPFR4ZLRsV
	 KXgIkT5Pnsp5AgFlVRkdWjDw6fzZJjeCy5LFXl/q523v3S0QS/W4cRzVhiTj9jN+bsiWt
	 VT+p7sszhygUlLu0UUQmlEtjuuhuNYpCXiY6Rpam+kQJ/ykoE1A5NbA88TnjjVYLkKumA
	 AIHjC3dLf+C02165EqNm7mOoaRIz38qbHoXzOWCkonThKSkrnD9LBF/Rnm+ax/xqJHXTu
	 zeaXe9Jva35+7QJarFUfKRYNGcMAse8iJt7pEcAV6gCtwOpASOs8Ux4TklPUocwlkcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=b2eerxCS;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 223E5606A32C
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 08:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 223E5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=b2eerxCS
Received: from neptunite.rasen.tech (unknown [IPv6:2400:2411:160:2f00:6150:ec29:6558:e7b9])
	by perceval.ideasonboard.com (Postfix) with UTF8SMTPSA id 7D9544DC;
	Mon, 30 Nov 2026 09:12:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796026379;
	bh=mc5G68GPlXvkYIt90QiSQZHiTCrW/7PE6ietq+2EiXA=;
	h=In-Reply-To:References:Subject:From:Cc:To:Date:From;
	b=b2eerxCSpzkYB+eQTXu4zpqw6HBdAIqDpjM+NsgJEs72kSX12YLRdm9eFDo9Lgn5e
	 XkOL0LdIbdEk6pVfEjBzHAutWZuQlU9G/c2im0EwCaNjOOWHndydSz24ApuIE3gMdY
	 YTvoOfzH5TcB6c1fDGLKVZC6D47J77rOtuua578Q=
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261130022322.22508-1-laurent.pinchart@ideasonboard.com>
References: <20261130022322.22508-1-laurent.pinchart@ideasonboard.com>
Subject: Re: [PATCH] media: nxp: imx8-isi: Fix small memory leak at unbind time
From: Paul Elder <paul.elder@ideasonboard.com>
Cc: Frank Li <Frank.Li@nxp.com>, imx@lists.linux.dev
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, linux-media@vger.kernel.org
Date: Mon, 30 Nov 2026 17:15:30 +0900
Message-ID: <179602653070.272237.16520887394475318406@neptunite.rasen.tech>
User-Agent: alot/0.0.0

Quoting Laurent Pinchart (2026-11-30 11:23:22)
> The probe() function dynamically allocates the pipes array with
> kzalloc_objs(), and doesn't free it at remove time. This results in a
> small memory leak. Use devm_kzalloc_objs() to fix it.
>=20
> Fixes: cf21f328fcaf ("media: nxp: Add i.MX8 ISI driver")
> Signed-off-by: Laurent Pinchart <laurent.pinchart@ideasonboard.com>

Reviewed-by: Paul Elder <paul.elder@ideasonboard.com>

> ---
> Not Cc'ing stable as devm_kzalloc_objs() is too new (v7.4-rc1) so
> applying the patch on older kernels will fail. Manual backporting isn't
> worth it as the leak is small and triggered by driver unbind only.
> ---
>  drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c b/driver=
s/media/platform/nxp/imx8-isi/imx8-isi-core.c
> index 0ae5f35e017c..9373a5256224 100644
> --- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c
> +++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c
> @@ -488,7 +488,8 @@ static int mxc_isi_probe(struct platform_device *pdev)
> =20
>         isi->pdata =3D of_device_get_match_data(dev);
> =20
> -       isi->pipes =3D kzalloc_objs(isi->pipes[0], isi->pdata->num_channe=
ls);
> +       isi->pipes =3D devm_kzalloc_objs(dev, isi->pipes[0],
> +                                      isi->pdata->num_channels);
>         if (!isi->pipes)
>                 return -ENOMEM;
> =20
>=20
> base-commit: fb8b2c10a588f1384b98280b1c32307da9db4747
> --=20
> Regards,
>=20
> Laurent Pinchart
>=20
>
