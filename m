Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602896;
	b=BodrX5+MvVq/KXToeWb7g/gcShKTEDtZ0tJC66hxNmpTT25m7i6gEce7Db5AAimZ2DOk
	 bJDkkcLmtbBNO0AFNxtkxXQ/V1AssJtJlwNLgHpaY5B26ekLnZXdyOcUfiixEDQhac6Rl
	 xaP41Wo+6orogjr0aYNVezeLnJQnJTJUmYP07jFy83hwro3LEwcZSUzSJM/VOBtqCBvw4
	 kj1p0Ilgf+2HwDFbFhKP44G7lbJ5bDvyh+SRSesaIAjipLScpRPdq3Afwsp8HyiZI8ppJ
	 zjJIgw+0rOrL4twOAEN9dgp/xBiQJLVbzt7LoTEmjWZQFQFM0foDKOZw2OpVxXTvN5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602896;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hkP6EFVqhb14NJoFOsJ0aBZyTHJuA4VTQt02ornzfFQ=;
	b=R+3eHg9kgM8GFiBBESgvMlv2lZvwciiYwSZW4QCkxLThlXKnmT+P5KfZCPxfScx9hLOr
	 VAPa++Yp3YlX8pS9k8klxtQtjPoE6IBptaKATSma6cCN7KaxxEYan+ZMbOheDOhK4JKBI
	 SQQfY4FXg8VbfMPXcd47b2iLU0gxXTAp7ozq34f86ggEtSPp70mrYdqUefgLc52MeFWhv
	 PGxjgxn6OlAFM7vihGclKJcCrgHaAkhO15TIQmBIpr/uU++LL0kkp8W4srX9tTHWy9lmK
	 ISs7EmTXHoBjWZ19ec+2l7dwVNblyRCkgGwdsC3Tz2zDcesolO/kL3YXuwwM+oh4hTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgP6rGqf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3E8F606A32F;
	Fri, 18 Dec 2026 14:08:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgP6rGqf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4ED171F000DB;
	Fri, 18 Dec 2026 14:08:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797602895;
	bh=hkP6EFVqhb14NJoFOsJ0aBZyTHJuA4VTQt02ornzfFQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DgP6rGqf8myOwLeMCVnw4vSAa3Sp9axrfhGtc1ndmsU14Pbe5sNzVouLNuZZ6DDKQ
	 3ZmXNZMBWxd58Fj9mWVhZczxd1uQQA1vm75VsQjEFRjUkUw4umd3GS5NjZGR1PDWQ4
	 cvkh4hjsr1+C7OtTXoWsFcp8EY/IQu9CDKOsvL+12IyCKz1D7M2Me/hsHguOMWkdMd
	 S9vMCxfkbXKI2JaUm0bxKDkKXsLiVe7YptyTRTpqilvPn2d3FxHAd7JGYj5HzAjUom
	 hKVJRTSPUa6ARF2wUqxfr0bvTLF/9ouuuM93yDBHwbALFsNTeI2o6HzV9Rt1YAsWJV
	 pMxHcWdfo9j3g==
Message-ID: <sashiko-outbox-277863@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] arm64: dts: imx8mp-tqma8mpql-mba8mp-ras314-imx219:
 Complete port definitions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabio Estevam" <festevam@gmail.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261218140054.34765-2-festevam@gmail.com>
References: <20261218140054.34765-1-festevam@gmail.com>
 <20261218140054.34765-2-festevam@gmail.com>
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
Date: Fri, 18 Dec 2026 14:08:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: commit message quotes nonexistent port@2 DTC warning
--

commit 632d41f8adcd6f2ec1c56f9dff2cc99b7077310d
Author: Fabio Estevam <festevam@gmail.com>

arm64: dts: imx8mp-tqma8mpql-mba8mp-ras314-imx219: Complete port definitions

This commit adds address/size cells and reg properties for the ISP and
CSI-2 port nodes in the imx219 camera overlay, and drops the ISI port
subnode while keeping ISI disabled.

> Warning (unit_address_vs_reg): /fragment@3/overlay/ports/port@1: node
> has a unit name, but no reg or ranges property
> Warning (unit_address_vs_reg): /fragment@3/overlay/ports/port@2: node
> has a unit name, but no reg or ranges property

[Severity: Low]
Are these the actual DTC warnings for this overlay?  Fragment 3 (&isp_0)
only defines port@1 and there is no port@2 anywhere in the file, and DTC
names overlay subnodes __overlay__ rather than overlay.

Before this patch, DTC W=3D1 warns with unit_address_vs_reg on port@0 in
fragment@2 (&isi_0) and fragment@4 (&mipi_csi_0), port@1 in fragment@3
(&isp_0), and avoid_unnecessary_addr_size on fragment@4's ports node.
Should the commit message quote those actual warnings instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218140054.3476=
5-1-festevam@gmail.com?part=3D2
