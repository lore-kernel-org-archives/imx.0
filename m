Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777927;
	b=FKZm1NkwvKJUAH79u+5K38wPyGT1fbbPlZGUyEXTb9aHM1qYYWhl1q8rXNHYVR1COksM
	 jEIaod4X2SDTekeO5iOPK13KesHvVgOv9lbxl+2/lGhWgukxqFrKZ1jPoCEsmvJ5gv7TG
	 u7ae/b8RU0OKG61sY114RsqSNqdro2hqjhrjYgFfmboFi9iV36SL0aBqZqgwZOHBE4iPp
	 xJhz7BSPQQiBlGUx+pkLXVCwqbbw3eq0pDOEkIOGG6b25xP5FG2bAiEUTYLFFBYKXyhpt
	 4/oFhlSqwXhidH5ZtEH8ixZNCJHQNrodABm3ccH2uiE+c0Jaz9MZekquWYTmALMs1gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777927;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Pk5yO0NAFkHlGLf+DSZ4n8pgWq2rtuSZHlIoAeqIcSg=;
	b=yyrCm2IXbpGZtp8I35tnM1zI9+UU2AMvdE2qEiuvyWEF9RnR+NwZaF+ZB0cgIUJeVTvv
	 urCytiQ3jc0eAP2c4ogWW5z+FhE7yUMgxXcRmIDbPi0MtJPx7aLPqp0aFbjQBgdqQTvmN
	 n04T9LC4W48bhj0W7cU+b2XDaFQpHEWXwFsjQ09Y3KDY+PP0jjxIH4ir9JS4psOVHydTs
	 gKydPrgaXo0xlP6B6oz1C0PrAtivo/EWYEZ64FsltWq7O/G8NKPXOSscVE8kZTKDUvode
	 8r0lSOz1+J8DdTRJOFNw1Rt1Ur1B8l54bGRhEHOxPr1/N7KIHFwgtlSqMziZbmVlk2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ToJFb4ez;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E831A606A31A
	for <imx@lists.linux.dev>; Sun, 20 Dec 2026 14:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ToJFb4ez
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AC621F000D9;
	Sun, 20 Dec 2026 14:45:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797777926;
	bh=Pk5yO0NAFkHlGLf+DSZ4n8pgWq2rtuSZHlIoAeqIcSg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ToJFb4ezDfT5q8FMHZwNYDKGuKkeRm4vjOou41vgWRX2iAt5Cz5J7OSnGB2Wx1Gvj
	 9lasUzOfh/9/dLykJpHziSWhCUdBiq90UnPaZ5EzfRoTiZrXssgVQ/GpRI13jHlWAT
	 MLXLzdxOjEle00tl9fsDQ2EsNnvsEMiKOGTifcsRzOi1ADKDcObXMyicOi+UXCMVh1
	 Y8RCcJ222SonpOhcafF9ubPFr6s4D90fMfEuiJdYuFy+oCRgpmki1Lm3UNnDN/1DyO
	 xdD0MtIZti5V466M7fe/GnU2iRShk2pWFkdDr3bWFUSOd0VCAGPSY9rZhpxNrsiU8b
	 +i2FmbVOOS0sg==
Message-ID: <sashiko-outbox-280446@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/6] ARM: imx: anatop: bail out if of_iomap() fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Maximiliano Hermitte" <davemadmaxxx@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261220143926.15706-4-davemadmaxxx@gmail.com>
References: <20261220143926.15706-1-davemadmaxxx@gmail.com>
 <20261220143926.15706-4-davemadmaxxx@gmail.com>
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
Date: Sun, 20 Dec 2026 14:45:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ARM: imx: missing Fixes trailers for
  imx_init_revision_from_anatop() fix
--

commit d1483669ff8fded6d32b781c2f5477cafec21ab5
Author: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

> ARM: imx: anatop: bail out if of_iomap() fails
>
> In imx_init_revision_from_anatop(), if either of_iomap() call for
> anatop_base or src_base fails and returns NULL, WARN_ON() only logs a
> warning and execution continues directly into readl_relaxed(), causing
> a NULL pointer dereference.
>
> Release the device node reference and return early if anatop_base fails
> to map, and skip reading SRC_SBMR2 if src_base fails to map.
>
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

[Severity: Low]
This fixes two NULL pointer dereferences in imx_init_revision_from_anatop().
Should this include Fixes tags for the commits that introduced the unchecked
of_iomap() calls?

  Fixes: 7006ba24c263 ("ARM: imx: do not use regmap_read for ANADIG_DIGPROG=
")
  Fixes: c90dec00cc84 ("ARM: imx: add i.mx6ulz msl support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220143926.1570=
6-1-davemadmaxxx@gmail.com?part=3D3
