Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824291;
	b=pysGOrCamkJZsCOmCJl3gRTmSJrc748Ny+JHHfT4lRAypEltAvHzgPA4KpsW7XATzT1v
	 eUcPKB52UShfgMdODZsga+IuMfh/f4HKKftkkcqNJqZH0Na8TSnar4MozxT7dtn5ek1OV
	 PsHRi3w0MI8zmmGZUaO0aG1KfCe5P3fH9ZjysmC1Ojl5+UprdtHlDQoJrh616YbyPLEIF
	 bTMhAKT6MFj5QbcKbL+GL+i95N2ep65Iw+U0N1qNsYeajNWTtBTp9Vpe/3WmzGi5Dab39
	 P235F8w7lOr6RflQbNOEGORseFfcJShAXf3AHmvmjQFjHrv4Tp/rgBAhOc6JgVatdHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824291;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DtpkWDk+PP6z6Y730Uzul9Kdcs+HKixteiFtufTc0+A=;
	b=TRF9A3jL0vJQcpXzFZJkWMVn8KGU676kuNj99s5ePY1/aOmydwo/5PzDnL8/Q5XbbxVZ
	 V//8IJRvl1iP2s3Bi8kB2/i7Fi4QhR9gwMWM0jJsqcuQeK72U30ryeemvkws1uxKiGTIj
	 cS2RU0xY7p5Q+Fig4H38ZcLC95xqmnsdDNRp5gIu2J7NgA8CWIO/5yysZxGb4i/aCO3/8
	 4xC9d0lgRb563orHxjGZ3OrIphOGnSox44zjox37JWbNrM2wF5ikjUcZ091RLPuQsts0o
	 ZiqAaMuaWN5Th8CoeXhVD1wvAn2FOZfYznisGHql/1wLVr1A1khVgxE2GupUCGmuFDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZJjv4Hu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 277CB606A33B
	for <imx@lists.linux.dev>; Wed,  9 Dec 2026 13:51:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZJjv4Hu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC45A1F00936;
	Wed,  9 Dec 2026 13:51:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796824291;
	bh=DtpkWDk+PP6z6Y730Uzul9Kdcs+HKixteiFtufTc0+A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZZJjv4Huo/8FiymMx/ofIN8OT93NihhtpiKMxFJRj0z0Oxqudgf+jQjY7nDHi2AOa
	 2ZDceRrDOQYggLJVStheB1qAWbI8LNKlvZYf/I4M1OmcA/vMdjF+UFOv4VVpLP2VTm
	 nl2zU4GQ4JNczs/IZ9JZLTatFK7wbth/O1SqKiL26+kAquPCji89qqmK8r61l+3JFB
	 UaN/tS68F8WqjY5xeHeooK3vvczZoHRYBkpp4EhGNhMQLbOcK/LDohxFRs2e3fyFmv
	 cO9pXk5/ZEnXRc8GZ83HTkbZTI9ocDcS4yYMRkv3KRaLA/nUZoTTCZlUCA7blvSOf+
	 Hn7jBMrNzKDoQ==
Message-ID: <sashiko-outbox-258842@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] spi: nxp-fspi: Fix runtime PM usage counter leak in
 exec_op
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yiwei Lin" <s921975628@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261209134249.28957-2-s921975628@gmail.com>
References: <20261209134249.28957-1-s921975628@gmail.com>
 <20261209134249.28957-2-s921975628@gmail.com>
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
Date: Wed, 09 Dec 2026 13:51:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] spi: nxp-fspi: missing Fixes trailer for nxp_fspi_exec_op() PM
  leak fix
--

commit 7a6c93a1abc96db1e87adb87cdb50bc2a13c6510
Author: Yiwei Lin <s921975628@gmail.com>

> spi: nxp-fspi: Fix runtime PM usage counter leak in exec_op
>
> pm_runtime_get_sync() increments the usage counter even when it fails,
> and the error path here does not drop it. Use pm_runtime_resume_and_get()
> instead, which leaves the counter unchanged on failure.
>
> Signed-off-by: Yiwei Lin <s921975628@gmail.com>

[Severity: Low]
This fixes a runtime PM usage counter leak introduced when runtime PM was
added to nxp_fspi_exec_op().  Should this include:

  Fixes: 97be4b919a60 ("spi: spi-nxp-fspi: enable runtime pm for fspi")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209134249.2895=
7-1-s921975628@gmail.com?part=3D1
