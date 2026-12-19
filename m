Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797719378;
	b=ke1fkA2fmBp2AK4tPPTGs7wnTrxvRBKCYbxC3esFC9zn6D3/sQ7gPs8lBcMg7JPCiBsj
	 rwE1x0la0PDWoshsY3D91EDwisLb1YC0AhMbQ7UayWggcAOVFvLLZ7byCx7Wz1U08LwF1
	 5nOqXMqhO2VXXPmweIcTUUKRl94E8YzRxWrOsg0LH+KBpPjk0U6tK8+QbPWet8XV4rz/A
	 QHQ2q0tWRZyk0vd2yBTBaE+Yd0k8OpHOjDqal1U/yZX09rRdCYzBs/af/NY920rmA0sBi
	 s4WNbeiv43hC9V3aB7SHEVsVBd/UeA0h7EPjRD53NMfai0Uh5hh8KEHd704y0u6TH/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797719378;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Sqr63Rp6QEXXuWB1ENqG+x2Iy+DXn3eIVlL/eFeCr04=;
	b=eYUmHWxgexhsMP9ThpW2Y9q7xoB8NwzWjzgIiQJdSN+3KifRPlGRM4X7ASFWOwc4D9qx
	 Cfqsfs/jpwsddKRmQC/E/wPQND11Q32BfTLhRSZDsiNT7okM/eUsJila9GvtG1qjdvohh
	 KJ8D2o7eM9MSfSt/VISGaPollRa0APppdouqYlIAzQKAIW602JnPHpsUOvtnm28zU/Ep4
	 RbNW9CAq4pQN2vpIP6hmq5qM1uqqfWo6gCkqEDnhEdM37YqafFjS1cM0WBitBbOEkh/Xg
	 Hmk6peXEOgexI5qoxbygprwqeIrbKqTs14iNh0WkftZE8msMyECxl8TehEq+FyWvCnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKzWzV0z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A848606A32F
	for <imx@lists.linux.dev>; Sat, 19 Dec 2026 22:29:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKzWzV0z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 609F81F000D9;
	Sat, 19 Dec 2026 22:29:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797719377;
	bh=Sqr63Rp6QEXXuWB1ENqG+x2Iy+DXn3eIVlL/eFeCr04=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CKzWzV0z56hocUZzvo9ZC1wf2/Bt5EHxNpct9gtj/JAqsTkXyyqlLaKVq3Op3rfz2
	 7HUeYn20m+1GnSxQkcbg54OI3pMeZUC7XmlwdIHpqkRZ7qNezv4w1ypJExrIrY+Ynn
	 nKdpEmiGCwL4o+IzIJW5KlcomAIPH+7OBNbnHiq3xo3xk6u+Qfry9dGp3CYdWW6iUz
	 tmRJ2QCCNTvx4MM09ehihtEjy6pFTbMULKFs4o84EQ3oSBSL/6qn9MpUcNDM3WW/ih
	 4w826WHOZFKzeau/vqbBUVk1QC7lh6hWeX9wWNqAAwp8QARC+VfNXDwcLpKcr0+orM
	 VxNVpp5+pVrIA==
Message-ID: <sashiko-outbox-279864@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/3] nvmem: core: deprecate reg_write callback with
 reg_write_const
Reply-To: sashiko-reviews@lists.linux.dev
To: "Link Mauve" <linkmauve@linkmauve.fr>
Cc: linux-amlogic@lists.infradead.org, imx@lists.linux.dev, Frank.Li@kernel.org, neil.armstrong@linaro.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261219222040.1846187-3-linkmauve@linkmauve.fr>
References: <20261219222040.1846187-1-linkmauve@linkmauve.fr>
 <20261219222040.1846187-3-linkmauve@linkmauve.fr>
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
Date: Sat, 19 Dec 2026 22:29:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nvmem: unconditional dev_warn() in nvmem_register() warns on
  boot
--

commit 129cc02543106fe035fb6cf592cb9e81de3204c5
Author: Link Mauve <linkmauve@linkmauve.fr>

nvmem: core: deprecate reg_write callback with reg_write_const

This commit adds a reg_write_const callback taking a const void * buffer
to struct nvmem_config and struct nvmem_operations, and deprecates
reg_write with a warning in nvmem_register().

> diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
> index 0da4c509ad40d..dbb5d6987bbf7 100644
> --- a/drivers/nvmem/core.c
> +++ b/drivers/nvmem/core.c

[ ... ]

> @@ -1061,8 +1065,12 @@ struct nvmem_device *nvmem_register(const struct n=
vmem_config *config)
>  	if (rval)
>  		goto err_put_device;
> =20
> +	if (ops->reg_write)
> +		dev_warn(&nvmem->dev, "Usage of reg_write in nvmem is deprecated, plea=
se "
> +		                      "migrate to reg_write_const.\n");

[Severity: Low]
Should nvmem_register() emit a runtime dev_warn() while in-tree providers
still use reg_write?

Even after commit "nvmem: make all reg_write callbacks take const void *"
converts drivers/nvmem/*, 37 in-tree providers such as cmos_do_probe() in
drivers/rtc/rtc-cmos.c still set reg_write.  This logs an unactionable
warning on every x86 boot and can trip tests that flag new kernel warnings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219222040.1846=
187-1-linkmauve@linkmauve.fr?part=3D2
