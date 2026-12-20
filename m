Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778076;
	b=4v+iU7B9ySmFFDm8gJxij7Nkb0hohVwCbBLoyg5wPZjfdCILyHbMhyOaAn8btG1ouxuJ
	 0kYbQ8ueu2YgW7zQg7lKYbO/TJ6M85CgUE1vobdx83SRVYAtTiMPLyYZRrbtKnmPKmCh0
	 mxlaTzMeGR1VDUOAwcm8J5Sh1iGGW/A2LPsfFEC54SoYVhWcZm0+oueJsqg3pbKWPDSf7
	 De5YTC4EghfqjWaVxuGtquzd/BIhjSXuditQm0Yo999kpGr3PRh1iWOZxJK6ZzOv25e0u
	 dW6+QYot8BO1qJK0OXwOxfV2W90DZJLFXa3u2Sdgd7wP+c16CBbQhZFZz0kSCKSa6Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778076;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F+N+C5l/+Fi4NcBzZFW+c5eqWijgTBu081HYocOxhSs=;
	b=Ay4DWRrRvX00fSZFE+tsvNgULtASJ+PBMi/Xlj3vyWmPmwCPy7lCZmaD4bFNCU40WkIl
	 lvdSjDBRKt9nGnbWhlQOmUXzwHwvzsQT06LfU7x7sXg9kY8Qw4BYjlkTOvOIRcAa4CM92
	 9cHarNFQvn7WxoH1eL2z89/7HkH+pLsCQM9nM5EQqQ64QU41sU2KhPlwWXEd6lE/bFg2b
	 sq9OXUzJK/YB0h0PfoyQxJqDPhAHHUbokJD66cgeByTV5LXbVrMgtQg+KrYSbLrF/UlFW
	 iC77LLJIeDlPhGt4utBtwd+6yv8C/Zp21ccC17BSCCWX5SNuJoyguHSlqGCU+J2SWdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y+UKoW2+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A37606A31A
	for <imx@lists.linux.dev>; Sun, 20 Dec 2026 14:47:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y+UKoW2+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 509701F000D9;
	Sun, 20 Dec 2026 14:47:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778075;
	bh=F+N+C5l/+Fi4NcBzZFW+c5eqWijgTBu081HYocOxhSs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y+UKoW2+w8hBt6h8JWN5ZkeYAJQsiMINHEBYdAfrfqs7LKZIA+lwGX2O6y8qXim+d
	 c/u+cYOGkiDJs5y5UlayX5SMP6XQ5tl3EZPZ9N+lVnb4NQjrxerCVStR3KHGRCVrOz
	 bGYpzAsVOq7qwOBx82D7HxpTDJiJ6FKtuilyCIMN3Pc8nUU0f+nOaPgnO7scaLJaYC
	 7dFmYWHSZrzWRNdQtF9kdPjK/fJ17HAwo6nnn7Xyltis5tKJr+J8UglWIcesLd8ilC
	 GTVuXAxayLc/uMow8k2W3ffZ+PHVInK/MmRypIvxX3i3ZLbOhkoZNmwmP0flc5Lf+9
	 o6sWhGZaNgNcg==
Message-ID: <sashiko-outbox-280449@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/6] ARM: imx: cpu-imx5: return early if of_iomap()
 fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Maximiliano Hermitte" <davemadmaxxx@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261220143926.15706-5-davemadmaxxx@gmail.com>
References: <20261220143926.15706-1-davemadmaxxx@gmail.com>
 <20261220143926.15706-5-davemadmaxxx@gmail.com>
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
Date: Sun, 20 Dec 2026 14:47:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ARM: imx: missing Fixes trailer for imx5_read_srev_reg() NULL
  dereference fix
--

commit d8e8adc999d9a4ebcb4b7b8d74228d99932d0a18
Author: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

> ARM: imx: cpu-imx5: return early if of_iomap() fails
>
> In imx5_read_srev_reg(), if of_iomap() fails and returns NULL,
> WARN_ON(!iim_base) only logs a warning and execution continues into
> readl(iim_base + IIM_SREV), causing a NULL pointer dereference.
>
> Return ~0U when of_iomap() fails so callers fall through to
> IMX_CHIP_REVISION_UNKNOWN without dereferencing a NULL pointer.
>
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

[Severity: Low]
This fixes a NULL pointer dereference in imx5_read_srev_reg() introduced
when dynamic mapping was added.  Should this include:

  Fixes: ee18a7154ee0 ("ARM: imx5: retrieve iim base from device tree")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220143926.1570=
6-1-davemadmaxxx@gmail.com?part=3D4
