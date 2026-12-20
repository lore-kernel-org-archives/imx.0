Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778014;
	b=KaM6Fq+jAxw9i1g67Z7qA4jptZJYv/Nz7FcSnxFLAQEp5a41P+Yq0TCBbmz01L42Ffuw
	 7G0/eEzHB2V5vRhg57OQLlg44H+RTpO8G8sKOx1tn6tNtzc1uf25yl5cbLs0RrlVjMInf
	 mssnywf/QOgwgsqCV5diI60UsDiL+iTUUgLinhfto/IaKw0kiHPqrNvK1mkVJdfjtwdSR
	 CodsSXtcXqgpzj4vWFxwQttCSvDSx6jQPsLEeYI6cgl2E/Oyafh5mUCYtU4zgqTGwMUds
	 rbGuA1215COgeuN73jx4yecTvTheE6xhGCoadQRsUDy+avrRZhxAXJNUaGXVFf1XQBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778014;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zqEfLCWUT3bv/JjZXuSZ5681EREoev37+IACl9Gsars=;
	b=Tt/2stuXDWTefJ70rnDsOVMOdHh0BIN3ayucmXtadWWBUbOASkwrgGpEGTHPGj2nH0ms
	 B8hV144tPF+ZvVzN979ul0FRDZ8Smz1Bm3Gy7y3WAdkdpisJDyDYWyjgS2JGbreIBpZZB
	 KK79v3wx1XS88RKk4wEEReeWw99zFVz7o9le9WlVkkDt68dm6NBqWAMj2gPZYidwa+G5i
	 BN5fPxG35O7p/cLsUB+BJPxgedHL3Tr8BH//nd9yxZHT79ZJF07LtmJn0IfFuB/y3fz7C
	 8I9Vkf2/QMD4t7p6hNweKD3vQmSy30l5Ui6t/65yZY3knyefbcMDJ7CSkQfkreemXJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7plIH0P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A4F9606A31A
	for <imx@lists.linux.dev>; Sun, 20 Dec 2026 14:46:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7plIH0P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE1CB1F000D9;
	Sun, 20 Dec 2026 14:46:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778014;
	bh=zqEfLCWUT3bv/JjZXuSZ5681EREoev37+IACl9Gsars=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I7plIH0PSxlqa48qS5Lis5ErTgpU7zpIKBonZBjIk6Jo7wnNjs6DKSgbJyQEOyuMW
	 0LxG0YdmUOi0uLZ8py9UC0evew/oTZIySigbmi3BRsvQWEi9rtlDt7jS5UxybQT2fV
	 U67AsFUnEd0vShUT47/zhOjP2aS1GtST/y/lLxF4Ufy4GUi7088ATUV1cJUGpKfVE8
	 zKzyp7HA97GiZlKlHPRFI8P3sCey+UiJhHvosuGklIvSq4it4nf6fPqZg8fRYWMxmI
	 lGgyErqXFlBiOgN9UkEDs6M+9H/imh2sgIzCUpKXRTICmJT+UykjE8hfd6xfU6rYIV
	 nl92MDeiPrkmg==
Message-ID: <sashiko-outbox-280448@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/6] ARM: imx: pm-imx6: check __arm_ioremap_exec()
 return value
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Maximiliano Hermitte" <davemadmaxxx@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261220143926.15706-2-davemadmaxxx@gmail.com>
References: <20261220143926.15706-1-davemadmaxxx@gmail.com>
 <20261220143926.15706-2-davemadmaxxx@gmail.com>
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
Date: Sun, 20 Dec 2026 14:46:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ARM: imx: missing Fixes trailer for imx6q_suspend_init() bug fix
--

commit fb6fee05567e2d14197da076ab9a2e648e302b5e
Author: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

> ARM: imx: pm-imx6: check __arm_ioremap_exec() return value
>
> In imx6q_suspend_init(), __arm_ioremap_exec() can fail and return NULL,
> but its return value is not checked before memset(suspend_ocram_base, ...)
> is called, leading to a NULL pointer dereference.
>
> Check for a NULL return value, free the allocated OCRAM pool buffer,
> set ret to -ENOMEM, and jump to put_device to release the device and
> device-tree node references.
>
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

[Severity: Low]
This fixes an unchecked __arm_ioremap_exec() call in
imx6q_suspend_init().  Should this include:

  Fixes: df595746fa69 ("ARM: imx: add suspend in ocram support for i.mx6q")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220143926.1570=
6-1-davemadmaxxx@gmail.com?part=3D1
