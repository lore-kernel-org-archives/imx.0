Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425017;
	b=l3GVZ/8UNMHbG//b6obrtN0UpXBncBomh32XdY0q9oYFSI8/8ncGWbu4O//lF2fIplYX
	 Ea+PT+Vr8TxVelG1bANbzB4dFLRx1fFGDDDCVeH/dBRjgeGmZ13RB0o0MUCn5vxXgxXN0
	 lQMqiCFFQb6UGa1cLzJLj2k9SPDlLDCzUWEBDciEilxj56FodxT7q4nJJuzKP6xwT7qSs
	 JNO3RBEi+YALZ/tGt5rpgBd4G+BLpHb53LySA3TfhfqcqvIqByVM+fc6T0yM/m8GhAPcJ
	 +WQ4tnDh0TTtA+MOMVFl1Tr1VcmarF00+PXJr1b4aGbcvh5pz7fQ7MWXKPX4AEVyG5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425017;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=xAYW8kiADMfX+p0qVv71zuY6EYFyYjs2WsBRNClXUnE=;
	b=czWIuaRkTd8KLh+qlvrweXbrmoaFmfSIJge5M22sfjnDxyUkan65jnVM1ZkGz5hOY3dh
	 q9N7T5CPj5edvHycibdkv+NIx3Yt1N7lESknsRXrPI8Q6jfg1AWwJ/e9qluUdbpXlf8XG
	 KyCBTLQQZEmW7/NotUE2hrIxDn47lcpgWSAwUyrrLnDdXgJlc0db0Re77vLsF/oR21acK
	 6MwSPRN7yTmiXYBAliy7jKWPj2EbjjLDRf2zjp/RPVUUJ9UXWTnbZCZYhg15pmd2g6kRo
	 /G7nYJH7McHsJRNl0PwZPq/vVMIRMvi+fgoPBjjFMwx4hsktOwuNw/Z3JOWzA/jLv5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6KyrqmW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF46606A322
	for <imx@lists.linux.dev>; Fri,  4 Dec 2026 22:56:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6KyrqmW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E36A01F0093B;
	Fri,  4 Dec 2026 22:56:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796425017;
	bh=xAYW8kiADMfX+p0qVv71zuY6EYFyYjs2WsBRNClXUnE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T6KyrqmWHbU6Ap3N6LF5qEKJAL4UM8PdzoIzYP04TVg9ow2D+O7Ukx1Gu4cRoqX0m
	 j500ConEbkBndASCVMG1EQnWStWN21SunaFeBGVOBk0TJMZqwiYYFXU2AD+dV5eoFn
	 wNBteN1NJZhukwt5j1oSkvrmoc838wbX7ZuUFI+wY8Ks3WJYU+embRkzIfGhPlXV+r
	 rdJsvyTgEj/p1ZHbB0K78rAzP/tqbmC1qDPrAje/gzcMZeYo7O5Orm/KbyGQxWi+mI
	 MzyzKtcHqPaeEP50HTNPOuoA7A/HknIk7HFF7zy5gOxFa6eYZvoSup21etLAEuQKKI
	 C2gnkQ5uzPX0A==
Message-ID: <sashiko-outbox-250789@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] media: nxp: imx8-isi: avoid duplicate media device on
 rebind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ihor Matushchak" <ihor.matushchak@foobox.net>, imx@lists.linux.dev
Cc: Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261204224502.16170-1-ihor.matushchak@foobox.net>
References: <20261204224502.16170-1-ihor.matushchak@foobox.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 22:56:56 +0000
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] media: imx8-isi: missing Fixes trailer for bug-fix commit
--

commit cab01a636a2a2d60233280d05f736a181657893f
Author: Ihor Matushchak <ihor.matushchak@foobox.net>

> media: nxp: imx8-isi: avoid duplicate media device on rebind
>
> The async notifier completes every time when a remote subdev is unbound a=
nd
> bound back. Skip media device registration if it's already registered to
> avoid creating an additional /dev/media* node on each rebind.
>
> Signed-off-by: Ihor Matushchak <ihor.matushchak@foobox.net>

[Severity: Low]
This fixes duplicate media device registration on subdev rebind in
mxc_isi_async_notifier_complete(). Should this include:

  Fixes: cf21f328fcaf ("media: nxp: Add i.MX8 ISI driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204224502.1617=
0-1-ihor.matushchak@foobox.net?part=3D1
