Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980911;
	b=3shZxFeOnqSkNZea0W74nCD6uKw9Oq+0epCgb6zgq1xPUbJVqTtffkN8XFRYGjLbWrvo
	 bOPKbgcHFl9FYAF3m1scft9YoWXcKEQhDEixUp4Wus1GUqLv1qrn+k3qUFlw9vQ3tAYst
	 Q82Aiob7o7PzHK92w/9dJK21oaeY25Gp0V+/EaXoqc02RAGEvQr4mCnG7Sez5kViknQGH
	 BhaENKsHJo1OJhFdE5+aWKV8D26KLbuzzt8I0kdbzWn/91aLgx7muRfWT7G1X40/1OIWC
	 NYkgYozpeXHKfzXh/7iYcG6u/0S77AGF8zd9QZqEW14yQ9gHGUATGCWPZG9YRCf6OxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980911;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/rnfgG3MT821t0lbbcVM0NRowi7DovU2qmoUSl1bp+M=;
	b=Ae38lBcGXZF9ys24k44pg4AO1voFihMs+5GsoxnC+oVoqvWCeKRyWoyCecx3Fo6Djksk
	 iCHhRIk2+vqSINfC5c7WOy2jpZdvZY6rOsycOc+phBVGcG6xvK97vJzhnpc9zQnj2aJa9
	 IvKxrbbCWCokSCVs9kLUCdmlNZS2+YmxxjCPcoKDaXVSqJleJvNQQHriwMbPpc2unJUH7
	 zKNQQy08Y7nTIWuOGAgj0wkhNiSsU7sSYGh5vMhJCZRpI781cegEXe+OEX+i6k1sH1OpP
	 R3UKBPU929davDAlN5AaGU33N/uJC8V1M90tG3hU0CKMLrzjXOzVazSDe++c0wnwk6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WKDuPLAr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B4A606A31A
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 09:21:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WKDuPLAr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77F401F0092B;
	Fri, 11 Dec 2026 09:21:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796980910;
	bh=/rnfgG3MT821t0lbbcVM0NRowi7DovU2qmoUSl1bp+M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WKDuPLArV+YTbRAPPwMHlSFDsmIzDD+UtqtaS0XcoV+rPpdpAhgT00VlGF267JVWO
	 IoP/bAlFOC5BsO6g+ZugmLbtdXBWMszXYJVoXW3Mg+FQR+/mDdQNqYk9DNB4TVdH1y
	 xskJ2Qu+d0We8SxNouAGPra/pXkz/fqnnPrwwzZzRL3pIpymS0JjMC3qIte420rB/1
	 W4yyKUE4bEdz7izNplcMl/s6PMXOxUKywV5tIMkad3xW6csJLbGLMTZz2X7aQ2W558
	 AoiJJz0nMplByVHktoY0+8TYaFJ+9lm3OvOVP1SgeGhVtpj8gC48kWVEgdoGWv9udd
	 fePhGP9Y9O3/g==
Message-ID: <sashiko-outbox-262993@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] media: imx-jpeg: free the IRQ before releasing m2m_dev
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hao Jiang" <haojiang@stu.pku.edu.cn>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261211090753.2073660-1-haojiang@stu.pku.edu.cn>
References: <20261211090753.2073660-1-haojiang@stu.pku.edu.cn>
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
Date: Fri, 11 Dec 2026 09:21:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] media: imx-jpeg: unchecked platform_get_irq() in
  mxc_jpeg_remove()
--

commit f1dc1c3ca00bbee0e00dbb9bad883622f64f6284
Author: Hao Jiang <haojiang@stu.pku.edu.cn>

media: imx-jpeg: free the IRQ before releasing m2m_dev

This commit frees the decoder interrupt in mxc_jpeg_remove() before
calling v4l2_m2m_release() so that mxc_jpeg_dec_irq() cannot access
jpeg->m2m_dev after it is freed.

> diff --git a/drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c b/drivers/med=
ia/platform/nxp/imx-jpeg/mxc-jpeg.c
> index 5e466ea65a920..5f586cf3b4b1e 100644
> --- a/drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c
> +++ b/drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c
> @@ -3146,6 +3146,7 @@ static void mxc_jpeg_remove(struct platform_device =
*pdev)
>  	mxc_jpeg_free_slot_data(jpeg);
> =20
>  	video_unregister_device(jpeg->dec_vdev);
> +	devm_free_irq(&pdev->dev, platform_get_irq(pdev, 0), jpeg);
>  	v4l2_m2m_release(jpeg->m2m_dev);

[Severity: Medium]
Can platform_get_irq() return a negative error code here?

Because mxc-jpeg is an OF driver, platform_get_irq() re-queries the IRQ
domain at remove time and can fail if the parent IRQ controller or DT
overlay is torn down first.  On failure it also invokes dev_err_probe(),
which is intended for probe paths.

Passing that negative int to devm_free_irq() converts it to a large
unsigned int, so devres_release() triggers WARN_ON() and leaves
mxc_jpeg_dec_irq() active across v4l2_m2m_release().

Saving dec_irq in struct mxc_jpeg_dev during mxc_jpeg_probe(), where it is
already retrieved and validated, would avoid calling platform_get_irq() in
mxc_jpeg_remove().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211090753.2073=
660-1-haojiang@stu.pku.edu.cn?part=3D1
