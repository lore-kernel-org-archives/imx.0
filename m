Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781556;
	b=AI7S/P7t7bIxZNgaB5cKZ6li8OzG5MUB0T2uXe8cxhja3CkefanIWR4qD2CCdXD2J78+
	 /pmeqmMbWxu+Z0dmX2YjNCSnO9bGqKNrfa0ykxTu95AFHvdTjnHWfc0KG2waOyIHv4gb7
	 QvQz2ZcPJTnRblJAyOW7LzJsnJeyk6Se2UOWqJy24/eYMkafuWOivI3x0cdW+VHZh3MMm
	 GEdXoCVDRtwPemcWgnTp5Jfm20IFJ5db62t2EIOpcjvTeEZuiasdc/0+GxmJTKyDisvQo
	 kOXJ6F5jcXgXOA/GSmrP1x6eLSahZxpUkTc0ygHHtMhG6xR7N/Ssd9Vo0KsFT+APlLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781556;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k5jR12ZSMGe2SPHGn4A5dgaOKxvKicbEcGSnLvImc6M=;
	b=2i/KniSDXUKn41RU7wfkUlxnHcyjhBzNHlRlDtiMHaE3xFntavkWpKk7gybekLnlmmQJ
	 ESO5xWQRNMEk3PamBTMd6Rz9rDW1xk5vRT+Tqw12lS6ctEmspqJ8HbzzyzoSuzZ/Nf++P
	 2JrGaGmKJl45pWtWXb1BfLQuDNpoB6rK0MACRhKadbaAxoznTl4wZ3Qzn76qxi568Lnjt
	 S4imgh+0ZxTboMigpCjwXKu1/DTNaBexOnAJI3r5A+pJYB/v/tfzGUA6iBDX/t0ShheP+
	 xUdFMJ1f303jQxW5n6aQdBjT4GR+Q98MSee0yYPFD4/pGT49zYWeVQXZPDgW6lB04Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDKXOncH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 367C4606A31A
	for <imx@lists.linux.dev>; Sun, 20 Dec 2026 15:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDKXOncH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9938F1F000DA;
	Sun, 20 Dec 2026 15:45:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797781555;
	bh=k5jR12ZSMGe2SPHGn4A5dgaOKxvKicbEcGSnLvImc6M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MDKXOncHYGz8Fsdr1ohv1+SOEXag10cnaKjLBT3SgMATWVvL6Pgrs+NHlQE2WXv2e
	 L3RF5o+wka/itisgT7QsYoKkDj+EeNruUz6qoluI2tIMrQ0vl22tImzMJ1jdsXyuZ5
	 TnCE8QM5LY2IWesQoo0DG/G7yZe4H7IeuDZyAyf7snCYOURtQ7XdHjDDOyPKFZBsp2
	 3j0aKtopxaT7RujNVtWapU+G3XLVxW1yOme9/PUAXgJwoxCP6/eYdGxbpWcSafiQZj
	 7NnUbkWDocEt7nURmlfkb60JrclhGU7h9Y8aSRYaugtpyrI2yOQFwVLeJ61MmcH6GP
	 Bo444qLNIxI5w==
Message-ID: <sashiko-outbox-280488@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ARM: mxs: bail out if of_iomap() fails in
 mxs_get_soc_id()
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Maximiliano Hermitte" <davemadmaxxx@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261220153842.26081-1-davemadmaxxx@gmail.com>
References: <20261220153842.26081-1-davemadmaxxx@gmail.com>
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
Date: Sun, 20 Dec 2026 15:45:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ARM: mxs: missing Fixes trailer for mxs_get_soc_id() bug fix
--

commit 714cc14e1dd406ea9a3ac232d34be88e62c0ae20
Author: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

> ARM: mxs: bail out if of_iomap() fails in mxs_get_soc_id()
>
> In mxs_get_soc_id(), if of_iomap() fails and returns NULL,
> WARN_ON(!digctl_base) only logs a warning and execution continues
> directly into readl(digctl_base + HW_DIGCTL_CHIPID), causing a NULL
> pointer dereference.
>
> Release the device node reference and return "Unknown" when of_iomap()
> fails.
>
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

[Severity: Low]
This fixes a NULL pointer dereference in mxs_get_soc_id() introduced
when the function was added.  Should this include:

  Fixes: 2046338dcbc6 ("ARM: mxs: Use soc bus infrastructure")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220153842.2608=
1-1-davemadmaxxx@gmail.com?part=3D1
