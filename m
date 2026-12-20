Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777952;
	b=J+xY4lD2agb6yL0yVzJVpbp4TNmvewOKt//QNgSCr1rbSw0FN+1f/gKSfRHDEmYNtnaW
	 Ljfz19pEkaotOCIPNU5t8MU+xQfEq0FaQ+xW7RFuaNKIYPu0Ttnvgue+QZRYSCer97CfN
	 eCR5Zxd8IXa8Aue7+nplhbBWoFhjjA3pw3XMqkVEMJC2ExPLO26//va6zv7p8Qq1Unyv7
	 1GtWzRNc1T0UKZZZDfXkBTuJNIMfMxa3/YL1DeKdiKSQPAWsSsbGF3ZOrZJbHBL9dSveK
	 PFEQn33Q+m2rxCnB9/pMT6t80GrUq/K/MO9+sThA2DE/guPlJfLk3rojtMriqiWVzpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777952;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=000xLJ3iKyQjt5XR4+efQoEnPAY2bI5ag+2F0uGlSnk=;
	b=Wn4zxVyenIXcV154SyCNsl6bLqkxN+M1lIfqNEOnfaD4BioQ1FvoqO2FLh+a6nTH6maK
	 CwITtFgfDG2KEEFCbLds2dB/dwZh9tfs2Cer/Mzq7EJOUMsvV6u9Zf3gfoQqaSGKAJTJy
	 FhDR0gynvKcNQfF569ceqfDKG+0vmEavyAW0pQUCVXSokqfZBR2hu1aykxXOm89mSnCpR
	 jHxwQuazLXA+PyvdhZfMS9+zpDkUI4pNCB1otKHEJah1I3b7E1GsNYWDZwFmmjpPMOOMc
	 IU5mFu4zZbqRZ//26Z7uodXOSiTvvUo5hYlT29Ph7PJb+CPQGh98saXiqAM9J6hQyBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nWEHTvI8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A9E606A31A
	for <imx@lists.linux.dev>; Sun, 20 Dec 2026 14:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nWEHTvI8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7707A1F000D9;
	Sun, 20 Dec 2026 14:45:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797777952;
	bh=000xLJ3iKyQjt5XR4+efQoEnPAY2bI5ag+2F0uGlSnk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nWEHTvI8F71mRuSUihcJF3rtcuyZR3Y8ZDiUGwaqWn3GW3Z6y2veX8j5QvFrp61SA
	 g2CQCutyr3BU57czqzc/VhbarWSnlI54LsAmMHhGSVZVXMEQfZfnbbwOL3GRMr3J+8
	 XNwyeoVMtug5iL9SwDu6nQmAC0n5/pxB9vF09heV+15EEF/E4g9qXkc2Qy2qs2GBGC
	 Kysw6BU93WcXA9Q4iorZGmFduq2lSKYFxvPkq4C0efIXNk0I8xCCgz32+omzpWtZ8f
	 viPocPWEUSUHMB1KIZQlgc1dLdSb4WodQTqWDZQf3pV/fCbxRJI3DztkKH2IIACQuy
	 oY9+de+o6bbpw==
Message-ID: <sashiko-outbox-280447@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/6] ARM: imx: pm-imx5: bail out and clean up if
 ioremap() fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Maximiliano Hermitte" <davemadmaxxx@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261220143926.15706-3-davemadmaxxx@gmail.com>
References: <20261220143926.15706-1-davemadmaxxx@gmail.com>
 <20261220143926.15706-3-davemadmaxxx@gmail.com>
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
Date: Sun, 20 Dec 2026 14:45:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ARM: imx: missing Fixes trailer on pm-imx5.c bug-fix commit
--

commit d35317136c54f0de9191449613d017e916f6ff83
Author: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

> ARM: imx: pm-imx5: bail out and clean up if ioremap() fails
>
> In imx5_pm_common_init(), if any of the ioremap() calls for ccm_base,
> cortex_base, or gpc_base fails, WARN_ON() only logs a warning and
> execution continues into mx5_cpu_lp_set(), which immediately dereferences
> all three pointers via imx_readl(). In addition, arm_pm_idle was already
> assigned and gpc_dvfs_clk was left enabled.
>
> Return -ENOMEM if any mapping fails after unmapping any successful
> mappings and disabling/putting gpc_dvfs_clk, and defer assigning
> arm_pm_idle until after the mappings succeed. Also call clk_put() if
> clk_prepare_enable() fails.
>
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

[Severity: Low]
This fixes unchecked ioremap() failures and a missing clk_put() in
imx5_pm_common_init().  Should this include Fixes tags?

  Fixes: 36b66c3fc20a ("ARM: imx5: use dynamic mapping for Cortex and GPC b=
lock")
  Fixes: 565fa91f2365 ("ARM: imx: clean and consolidate imx5 suspend and id=
le code")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220143926.1570=
6-1-davemadmaxxx@gmail.com?part=3D2
