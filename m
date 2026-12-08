Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716958;
	b=nXNH5XPKW4XJzVor5Cixt7EwB2aRkhNE7pes/LiIFb5Euvs9Ik1vfpjiApFDjhOq18nb
	 +sD2f4fpADrVb8khKxmyZh7iLKx72GxAT+5kZ++iNyjftnnwxWk6euqgWv4A6VgvUB3XR
	 JiR9IsDxE+9QtNgNskFFZCrrt23fuhYBCCv8kV5wo9u5r6xgiJzRQHwel5MUULH5rWu93
	 mz59vi3PW+fd1oSR5AVQkg/ggpeRUmHPmeOKrsNKSB3OywF50mUN0rjzvx8YZjoGFvOaY
	 v9tM2YsWKQrmQJLbyaO6eNAfKCI29Y/+FzSOW3dpk9qGO4mPZ5rsjQkY14zSG6Tdr7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716958;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=md/5w6vZmI8gyFLw1x09c/ytf2e/A0aCY/ICJbPpTLw=;
	b=3caNqyiub7q6u2lOXxRGbFk80uiHq0Q6HTejTXX6QevOfqvvKODYto+Fr2K9ALBCWErP
	 dhezLC9F6xmHV9Hu8yeq6D9ukHNsI34WjVN5TzORGXiLAHCAdLoDqQmNSkTesSNMbvIQX
	 QPki73kagA/YTm04GGJ7gX0KMhAwMBlybW4HagJDLHK/e1DEwWDmLMUlC5OFdnC/kySMT
	 m9MGsDZr8/MLb5k3afCFe5QkBN+9ZZhrj6OIlxp99B2U5cDnqVGt2A2Y977zntEAki3Ha
	 ROb/7pQzssSeipE65RP/8e3KY5pIVYiYuJmZ66tWPoF98aJESLAycOW/7glkDN7+4Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQrwDGUO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C6A606A31D;
	Tue,  8 Dec 2026 08:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQrwDGUO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBD891F0092B;
	Tue,  8 Dec 2026 08:02:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796716958;
	bh=md/5w6vZmI8gyFLw1x09c/ytf2e/A0aCY/ICJbPpTLw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dQrwDGUOR+/B4Q+EV7VgaD8QvJYtcd6U3sxojV136vmgVqnCQDpxQDG4qJtFJWOJ0
	 O3NrwYsaRJk7ToDFfxQp0mapyRK1l70oYUcLhTYyrYVu4W7fao16ABK3wWCvQWlJjI
	 Tm+mbXMVdp6PuY3AGkzuQt8na4eSjfuXA7iD7RRNay8TCQYdifjy5iw7TcL5YouSOx
	 vqEnrrWffMaiUhBLeI335uwOhD9okhipwNS4DZ3dmweMqu/AF/XBVDi/lDZiKc0XEi
	 RcT4cA6TytOK+PnG7WPDB99+SOwWLX/MZzjeG1mWn0DOvHgLtIh6UtqpdAuMzzMtUL
	 QSD/7xh0c9T1Q==
Message-ID: <sashiko-outbox-255962@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] arm64: dts:
 imx8mm-phyboard-polis-peb-av-10-ph128800t006: Fix display glitches
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrej Picej" <andrej.picej@norik.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261208075341.1718159-4-andrej.picej@norik.com>
References: <20261208075341.1718159-1-andrej.picej@norik.com>
 <20261208075341.1718159-4-andrej.picej@norik.com>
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
Date: Tue, 08 Dec 2026 08:02:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: missing Fixes trailer for introducing commit
  f7a77fb14c7f
--

commit 8d27b995043995cebb1614661ad90331826f3a94
Author: Andrej Picej <andrej.picej@norik.com>

> arm64: dts: imx8mm-phyboard-polis-peb-av-10-ph128800t006: Fix display gli=
tches
>
> The PH128800T006-ZHC01 panel randomly shows line glitches on this board.
>
> The SN65DSI83 takes its LVDS clock from the DSI clock, so it runs at the
> nominal pixel clock of the panel, and the LCDIF pixel clock is exactly
> the same. With the pixel clock slightly below the LVDS clock, the
> glitches are gone. Set the DSI burst clock to the nominal 434.4 MHz and
> the pixel clock to 72.375 MHz, with video_pll1 at twice that rate, the
> same as for the ETML1010G3DRA overlay.
>
> Link: https://lore.kernel.org/all/20261127093953.3541816-1-andrej.picej@n=
orik.com/
> Signed-off-by: Andrej Picej <andrej.picej@norik.com>

[Severity: Low]
This fixes display glitches on the PH128800T006-ZHC01 overlay, so stable
backport tooling will not track it without a Fixes tag.  Should this
include:

  Fixes: f7a77fb14c7f ("arm64: dts: imx8mm-phyboard-polis-peb-av-10-ph12880=
0t006")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208075341.1718=
159-1-andrej.picej@norik.com?part=3D3
