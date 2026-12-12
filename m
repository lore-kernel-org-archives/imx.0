Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797066107;
	b=h4dGDyHvWAWXYyPYEMYi040d2ZsUG+rVReewm7ygC2L55XFj1M0dACB+GzR3CZvkkRCj
	 tolwTT6gnwByUEHai3K3VvHaY5wMy/6Im39p4iabcLrtJ/AkRMVFOWQYd08HVe5/8G4Ry
	 Dmy5TFQ/NZKa0o4ji+0z+dFuPh8gMmtK66iwfk0HZ3+4QaUxqFHlnfEhqpytV0tL3tdek
	 L+Dz/WpnE3CRsTcCncHWO7hW5LPqcgbr8WVscwWGxAppttG4LReAdiFXtcaJpWRu6JI5D
	 tqTu4NhnmQp6sGdtJGwmnrGfrsIfoaQZkUV+i8keaHAwxBgUbM4ptg8t/ov9h3AsdgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797066107;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ohN5LZperVyR0+mtxNm50JB1phNn2UpeqkMWM7C5ARw=;
	b=JBK73rMrY1i4TXxf/GvrCzDUu97/CX/aHR19xAzYVtCitb6g4sBPp2w6tQsSNEV+fo2i
	 NTa9kVVDNMb0K5JWlyLwsD4Ii0CaLcZhIFZJJS+I8s8L+r3RhHER5Gvt6rxgGMPciyWOs
	 amCykKPe1v089VvKDJvHSaUO1GFjVy91vilhxbY2WON77fqLa6H5Wtsj4XIOv1RQBbUjN
	 PkeGyCtdST34YzwEJYzHoqE06GGos6wUh8yg+UQsUtR0Hgn0zvuT0KIVdRpIDpt1ixYOG
	 kK2fF1FfSCVx3Fu35O5tuAmkPqO4K1NzXlYr+zUzdYaTsSaZsKGnVyB2vnMAFtF2DMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOn1eRdX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AF92606A31A
	for <imx@lists.linux.dev>; Sat, 12 Dec 2026 09:01:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOn1eRdX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3A401F01562;
	Sat, 12 Dec 2026 09:01:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797066107;
	bh=ohN5LZperVyR0+mtxNm50JB1phNn2UpeqkMWM7C5ARw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mOn1eRdX4N0Qv2Ibk1oHZb3Rr8bRZFnoe3EX7+CbNUydrB0wQ1LZy6ogEWehjHSKw
	 4vivWBwvlePi2YMcXtzKrhWgWJRM2QuHTxPGGffq2DX4HAU7/uAGXnfucypLH6QFtO
	 xojvCURoDDlZwjVC/XGlVQx9jXtWrnQEpmSokd5yLegEm74jfXd999frWrSlMubDbO
	 RZGZD6aXcQ0fkEWBO5PoulukoCCy8nTbt0MRasV+TJiNjxUu0o1EHwvM31OfVRegkB
	 4YWEfF9ANquGkKRQDgju0AAfKxRm3H8wktcrcH51ZTtIZinyPDWzrWXV2BCWaU7wYN
	 8RsYKtJjhJCpQ==
Message-ID: <sashiko-outbox-265253@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] media: imx-jpeg: disable the IRQ before freeing the
 slot data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hao Jiang" <haojiang@stu.pku.edu.cn>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261212084557.2719366-1-haojiang@stu.pku.edu.cn>
References: <axwN7lMS5LpxJk0d@SMW015318>
 <20261212084557.2719366-1-haojiang@stu.pku.edu.cn>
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
Date: Sat, 12 Dec 2026 09:01:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] media: imx-jpeg: mxc_jpeg_remove() re-queries platform_get_irq()
--

commit 0b7a1c424dfe1693dfaab02868ae19b591f85b14
Author: Hao Jiang <haojiang@stu.pku.edu.cn>

media: imx-jpeg: disable the IRQ before freeing the slot data

This commit disables the device IRQ at the beginning of mxc_jpeg_remove()
before freeing slot data and releasing the v4l2_m2m device, preventing
mxc_jpeg_dec_irq() from running against freed memory.

> diff --git a/drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c b/drivers/med=
ia/platform/nxp/imx-jpeg/mxc-jpeg.c
> index 5e466ea65a920..151d71a99a97c 100644
> --- a/drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c
> +++ b/drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c
> @@ -3142,6 +3142,11 @@ static const struct dev_pm_ops	mxc_jpeg_pm_ops =3D=
 {
>  static void mxc_jpeg_remove(struct platform_device *pdev)
>  {
>  	struct mxc_jpeg_dev *jpeg =3D platform_get_drvdata(pdev);
> +	int irq;
> +
> +	irq =3D platform_get_irq(pdev, 0);
> +	if (irq > 0)
> +		disable_irq(irq);
> =20
>  	mxc_jpeg_free_slot_data(jpeg);

[Severity: Low]
Can platform_get_irq() fail here during remove and silently skip
disable_irq()?

On OF platform devices, platform_get_irq() re-runs of_irq_get() rather than
reading a cached resource.  If a device tree overlay supplying the interrupt
is reverted, of_overlay_remove() detaches the nodes before calling
mxc_jpeg_remove(), so of_irq_get() can fail with -EPROBE_DEFER.

The irq > 0 check then skips disable_irq(), leaving mxc_jpeg_dec_irq() acti=
ve
across mxc_jpeg_free_slot_data() and v4l2_m2m_release().  platform_get_irq()
also calls the probe-only helper dev_err_probe(), which on -EPROBE_DEFER
allocates dev->p->deferred_probe_reason and leaks it in device_release().

Saving dec_irq from mxc_jpeg_probe() in struct mxc_jpeg_dev and calling
disable_irq() with it unconditionally in mxc_jpeg_remove() avoids both
issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212084557.2719=
366-1-haojiang@stu.pku.edu.cn?part=3D1
