Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668856;
	b=2ipLzIJV13gmM8cooXdLjn9Jqq6KJjtpUFjPBS7z1Z0zw906TcPZiuq8UlnAi+lwIgJl
	 hl6dmgNJPyeV4lHLT6Ud3PIEireFIfYOgMDvRgTeWw0S7x7EAYjabvymJ849vYMejRw+l
	 /0Cqt7BCNftVGlj4oouMuqeylwVI7ugL0RGr7kSzL3tIIxZbDe2ftTM5Bn5XbHPCmTCfw
	 1sguAoLmjyQIt1Ad3Yz5/v1tpsAMLEoLlQqGYO2T8HJAelm7tY3mq+EffXPzlv3wWFklU
	 HI/zh1eu7jxTLYVOwIKq4KbHFKvkmCHxUPBUUusSxHjux3jNcU+ndsjKj6WrF+dlYUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668856;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ImoHrE2KCtDxwD0lhr2TyZ/bqKi0nlgKaYqjW+ie3vM=;
	b=ereRLg8nQDP/3DhfuJhs5daTNuUxSzKY6iBD/U3d0yBii22xDNxa3ryBz+5pP9gO6OXh
	 iqXuLIpk/oCsLx2I7iylZbAAoH4EY//7mp7bmB/xIstwNKnkXYuxdxVuyflEnhpA0ZRjy
	 TdfqNHAhJm050Kiw5b4dyb8bvr54LdQXlt3QlAO2e96SetcVfaajOLBPaxw8/lwturdrM
	 BO1FMzkT8AbnwauPEf4jojIOqdl8BVkHQHhEeQyCW1yNpXTJsD2CK62D2Wba7KnjBzvrD
	 mg2TGqiNy82d+MtJXM/q9PRgeVHlKkBF4TqmJ6V7NinQMVG5CsMwzm8s7kjRKQ0d7jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1gblm4P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CDC4606A31D
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 18:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1gblm4P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E90AB1F00936;
	Mon,  7 Dec 2026 18:40:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796668856;
	bh=ImoHrE2KCtDxwD0lhr2TyZ/bqKi0nlgKaYqjW+ie3vM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j1gblm4PcRUczkDUV990rRlzKmCgP3iDPgA3R7Ha4NdXp8L7Yf2ll2jVrnQmWoYnf
	 4me3FoUpS8/WjZVPvhVyZCjMVi0FDZGKis0RWQcSWrYh3HzyNamulv548lEI5uT1sh
	 K6HO/WNrzbQS7u232vap9E0bqLPFy/7mltgvvdF+7GGgxE1oEzBP+m0WfKQXES7hFg
	 LwfY/IS6K6C8ibnv2+phIgbMBQXbwnVIv1sk/HDHuXsoDUNykGWFgqAyEjewVnkORm
	 ZGbWyxW2plhQ71j0pfaUyRmeO0PW17ynPodUKXrir1bMw40cKhDRX5YKCNaUf0Rlgd
	 x7kgj1lZ6HMxQ==
Message-ID: <sashiko-outbox-254758@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] spi: nxp-fspi: Fix runtime PM usage counter leak in
 exec_op
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yiwei Lin" <s921975628@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261207172003.59613-1-s921975628@gmail.com>
References: <20261207172003.59613-1-s921975628@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:40:54 +0000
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
- [Low] spi: nxp-fspi: missing Fixes trailer for commit 97be4b919a60
--

commit 0872cfd53ad77ecd1c2f1b8232b72f2d1602388f
Author: Yiwei Lin <s921975628@gmail.com>

> spi: nxp-fspi: Fix runtime PM usage counter leak in exec_op
>
> pm_runtime_get_sync() increments the usage counter even when it fails,
> and the error path here does not drop it. Use pm_runtime_resume_and_get()
> instead, which leaves the counter unchanged on failure.
>
> Signed-off-by: Yiwei Lin <s921975628@gmail.com>

[Severity: Low]
This fixes the unbalanced pm_runtime_get_sync() error path in
nxp_fspi_exec_op() introduced when runtime PM was enabled for this driver.
Should this include a Fixes tag for stable backport tracking?

  Fixes: 97be4b919a60 ("spi: spi-nxp-fspi: enable runtime pm for fspi")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207172003.5961=
3-1-s921975628@gmail.com?part=3D1
