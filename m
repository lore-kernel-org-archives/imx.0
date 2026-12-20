Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778099;
	b=uFUOhCt17fiABCylrJcQhhvnMzgf4q4RenuGJ7zwuaGpwJyzh1Dut3adYC6Ast53NbSx
	 O0UrD9m/TjqVhm3sMtGAqYozi5zN1v8AbYB1/ZbsttcerT61vTNdqlukC2eOFPcN7boMe
	 l9xKe/Jvqg8G5rwk42QtSLzLjZGMrBtUZVrwo4orDWFKx5qioECiJIUZGioprZ+Qk4La0
	 BxCzSCQfP10xzLoamJuAwkL+A4MtZ0aheHblkJ5HWh7vL+mpmCN3DIFINt5+Yb4+zYNJr
	 8Klpqi8xDDok6H9kqL0Df3YV8A/yEtXUEcBL9u8Q4BdrGWDQ72HDPCjskYDUDIVQEUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778099;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h8iLPGLtNb863HngSAyRDtONAQlIGhA1UCfbVJOuHG0=;
	b=zm3SNK377Sl0YYduDPx8r2jc0W3mZyuWQAgjhH0nBbNpMFX2IF7QFA/BytfNBm0k4Yur
	 aKe9ryqcHsm5ZQjVUqoGeQD1wHawzZjTM9/4fiYy9SJEjtAicvZpG8x7r/0cuakrStvap
	 a/RKWxZH5L4zwjXKBwjkEzkwaPcnBNUOsg5n0uZkQyKi5IuOlOPIKRWJLtFtJupBtYHgW
	 vTT/zcJgtIg3cC21PE+LMiObQM7W+HPLheZ6D7zHkALGHSflWdc5sZWzl5zA++DpEBA+P
	 /oCgFpsN/rZyTxCtT7xIrEj+EhTVclqNs+thqJBUqum2JhO5uT1xF6mBQMRZG7CvDPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IrvD22PV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03C2D606A333
	for <imx@lists.linux.dev>; Sun, 20 Dec 2026 14:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IrvD22PV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72B3A1F000D9;
	Sun, 20 Dec 2026 14:48:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778098;
	bh=h8iLPGLtNb863HngSAyRDtONAQlIGhA1UCfbVJOuHG0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IrvD22PVVlep3JbhMpb3z+DIwTNrLWn9QC8fno7akdlbs53eoaPXFGSP3oa8zASJi
	 QnmtLINCoXKg5PnWOsI5ygd7T/eqPt4R4wsfWEn/1YjaoWSyhDSn9JAplpzU4mlXQs
	 i/GgYApcb8RLweqxRJNT7ZvbQp+wFer1SutbA8171Ap3WvR1K6I4QNmYQpHrlDaZPZ
	 z1AaN4qN3hgZzjHMQZbyghIoe8ffE2SMM/KM1SuqFtaKsD+dwmfPjD9s4GVoqkjIpR
	 1R4E5Gl3NO3qaipB0SgWlfLEWn7OqiL6Uj3SZzkQTl1gZLxZM6WYDHdeuO8KDXvbrg
	 iDN7hBeO0MwVg==
Message-ID: <sashiko-outbox-280451@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/6] ARM: imx: src: bail out if of_iomap() fails in
 imx_src_init()
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Maximiliano Hermitte" <davemadmaxxx@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261220143926.15706-6-davemadmaxxx@gmail.com>
References: <20261220143926.15706-1-davemadmaxxx@gmail.com>
 <20261220143926.15706-6-davemadmaxxx@gmail.com>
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
Date: Sun, 20 Dec 2026 14:48:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ARM: imx: src: imx_src_probe() registers reset controller
  with NULL src_base
- [Low] ARM: imx: src: missing Fixes trailer for commit 0575fb754dbf
--

commit 68c7bad2be8f16a3d3082b0afb659e0358b0f351
Author: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

> ARM: imx: src: bail out if of_iomap() fails in imx_src_init()
>
> In imx_src_init(), if of_iomap() fails and returns NULL,
> WARN_ON(!src_base) only logs a warning and execution continues directly
> into readl_relaxed(src_base + SRC_SCR), causing a NULL pointer
> dereference.
>
> Return early when of_iomap() fails, matching imx7_src_init().
>
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

[Severity: Low]
This fixes the NULL pointer dereference introduced when commit 0575fb754dbf
("ARM: 7198/1: arm/imx6: add restart support for imx6q") added the SRC_SCR
register accesses after WARN_ON(!src_base).  Should this include:

  Fixes: 0575fb754dbf ("ARM: 7198/1: arm/imx6: add restart support for imx6=
q")

> diff --git a/arch/arm/mach-imx/src.c b/arch/arm/mach-imx/src.c
> index e49525276f4a6..f8897f2d5b9ba 100644
> --- a/arch/arm/mach-imx/src.c
> +++ b/arch/arm/mach-imx/src.c
> @@ -172,7 +172,8 @@ void __init imx_src_init(void)
>  		return;
>  	src_base =3D of_iomap(np, 0);
>  	of_node_put(np);
> -	WARN_ON(!src_base);
> +	if (WARN_ON(!src_base))
> +		return;
> =20
>  	/*
>  	 * force warm reset sources to generate cold reset

[Severity: Medium]
Does returning early here allow imx_src_probe() to register the reset
controller with a NULL src_base?

When of_iomap() fails, the fsl,imx51-src node is still present, so
imx_src_probe() binds and registers imx_src_ops without checking src_base.
Any later reset_control_reset() call then dereferences src_base + SRC_SCR
in imx_src_reset_module() under scr_lock with IRQs disabled.

Checking if (!src_base) in imx_src_probe() and returning -ENODEV would
prevent registering an unmapped reset controller.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220143926.1570=
6-1-davemadmaxxx@gmail.com?part=3D5
