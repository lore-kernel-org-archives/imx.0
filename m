Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290830;
	b=Z2jEH/xx6ie4UmVZtZ9UOaI5QiBoLj942UeX7gkcH2/qu3nZ3tXFRSA8xLARB7dIEjfi
	 dG0+PGzOaUdk8c1N2G44zw12rtnNGbqwl8CIbvHk+R4p9ba358PIJt/AMcKIKQ6DD4qbN
	 7z4o36wf00VtTDqo3CKPDQNhrhF+znFBiWRcAp5yxnNYOU4ODgIUWnLHkmMMOZTXuibyI
	 L9gRXxbMsWbV4GmGEAXRdEXAJG+x0vAxJPm/5iWA6HzzUNv9ByN8ThCf+Uf2LBOyfKGe4
	 rhBErZUg4caKcA9bVXhCt8FwQ2gJzdE6tqqqyvBrvQN+k4vgQqmTD8f5pdMtmKWeDRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290830;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=mZT0SwN/SF6x+5S5YkgJtpdm+19BkayOKY5OPm0J3hU=;
	b=jcaBwsko5HtbxEe2TAjx9fjF1ZVPv76trTsuQHePHPb3oil1cvRqu8aW8WB8IXY0gvE/
	 icc1SXWuD/v+tns7l7RwlTROMuH206kAQZ9Y2JUnSLCfltIUyGXQ6oatcpx2oAyu9aDjb
	 F+GNwFAnku1XKVb4AH53Y3+12Q3bAnkZDl8mpYKfmBb+7lTMiIdZdCoSjwgnYFlSxNmFg
	 nvUXkWCh5kVOHAMlVs/mbxJPwzgOZS/V4xJSqEDZRBB1z21/SRT6Z/ZHsCpksXiCWYCTU
	 w+ITRAn0qf6NQIbC1fCQMOQ8Sb8gDtZnj7+A10XQis6AMv9+d+hqyV2GwgYsNzrqYSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QapI6R2V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 387C2606A32D
	for <imx@lists.linux.dev>; Thu,  3 Dec 2026 09:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QapI6R2V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96EBC1F00893;
	Thu,  3 Dec 2026 09:40:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796290829;
	bh=mZT0SwN/SF6x+5S5YkgJtpdm+19BkayOKY5OPm0J3hU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QapI6R2VueaQuT4ZYxXrnvPSHd6g4i0bt4SR8nsN4t52PElbssLRnEIgNGimJnOmE
	 GXPqEvX2CMwuZ73QuH5BSFJ1wKxxtWVfrd4syqpJeXNwfZ5giu7eFRUiE+8Q9AfSqY
	 wVqYZyV0H65XJ8zNMy8eW3Ct/xROSOzCaI9O3IJwgd+G1gEAET91cckttKsn9ta6XS
	 TWYOkiTKEpboSqha2mWPybmgb6cd0LVKpIEODrm612AynbFmRetXCUwZ/SlVpF82DL
	 DwmebkaNPVKtbUflS7dLW8zuezHuYZaxf7HiM5Ge/1KrGvtEYsBfJp3sWChaELYQbm
	 9lipBOu0/yenA==
Message-ID: <sashiko-outbox-247488@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/8] irqchip/imx-intmux: Mark input interrupts as
 level-triggered
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peng Fan" <peng.fan@linux.dev>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261203-imx-intmux-v2-5-a6db1eed3b5f@nxp.com>
References: <20261203-imx-intmux-v2-0-a6db1eed3b5f@nxp.com>
 <20261203-imx-intmux-v2-5-a6db1eed3b5f@nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 09:40:29 +0000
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
- [Low] irqchip/imx-intmux: commit log misattributes check_irq_resend()
  to IRQD_LEVEL
--

commit 7a64757a768c2c210172b6139603d2d7083d4d4c
Author: Peng Fan <peng.fan@nxp.com>

irqchip/imx-intmux: Mark input interrupts as level-triggered

This commit sets the IRQ_LEVEL status flag on mapped interrupts in
imx_intmux_irq_map().

> The child interrupts are handled by handle_level_irq() and xlate()
> advertises IRQ_TYPE_LEVEL_HIGH, but the descriptors are not marked
> IRQ_LEVEL. Apart from the inconsistency, the flag feeds IRQD_LEVEL,
> which makes check_irq_resend() skip replaying level interrupts.

[Severity: Low]
Is the commit message accurate about what check_irq_resend() inspects?

irq_modify_status() sets _IRQ_LEVEL in desc->status_use_accessors and
separately mirrors it into IRQD_LEVEL on desc->irq_data.
check_irq_resend() checks irq_settings_is_level(desc), which tests
_IRQ_LEVEL directly rather than IRQD_LEVEL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-imx-intmux=
-v2-0-a6db1eed3b5f@nxp.com?part=3D5
