Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579811;
	b=xnco6VcvOq41xX6edt5QSgQrwJy2K9CcNpIc2UDoMluObT4yxP8f7FvQ9uLRntKtu9PV
	 6glJGPfaMLeYt3TPNiFGp0y7j67mrMu3kER1mDRclvfPOwt9EZqXHaXncW0FHMP1oEgE4
	 a3Rh77aHkZiPv6RK2ScFchPknJ6nc5EqAuhv1B40EnyWZTL5bLvybfxHrupSVUhN8rp9g
	 SEvio46IUi21JD6CEySAnXKCHXcObp7kJlSpnzovItWR44Jm6RiAmuU1LuYWMz0629tGW
	 8iczAaYb/gTmLnrf74mqweKEpEPu3aprbiNnLgctc6KGs0XIubixuwc2RS9IYLwpYvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579811;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=C7DgM9F/pAOW8U08yvJpTg586T1CIzKtZ2FeRjiaOGA=;
	b=t24kk9SfQkp2d6P8ymZp1cpCPGsCQ68yCrWoeW0qI4aYPwlDO+vMMEiVaOxinvGojqOf
	 /ze9K0BC0zdB9ctY2S4u9O2ZpuGcC0hxJfvUdToWQWZftCjReXbAaoF54Z1IPiUEJDLsX
	 teV7S5VDZ5PEksV42URfOiEaPKg819ewb00EzHO/iLJOUNhu0W8Z/s/W21SaWisYh9fVU
	 58jmr2gWNFfW/Yxk5LJUIdtU3n9KSSJ/SQtC1x/HIXoqP/0DOW/NjhM1rC1SCRHYbis4Y
	 i2UXpsKS8Ea7ge6x9jU4E1i5nt3b+ekxnwGvr8cfevlv3vs5+mfrmwK1Yfqczkr53fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJoP2DXi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B12E606A32D
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 07:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJoP2DXi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC8F11F000DA;
	Fri, 18 Dec 2026 07:43:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797579810;
	bh=C7DgM9F/pAOW8U08yvJpTg586T1CIzKtZ2FeRjiaOGA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AJoP2DXiaSD0G4VoWwziEIHSkwLuHQQbqqW+VI9pWTRSuH6ipY2OnaClLJdBiI7hi
	 m5C/HgrcwM/d2EmgWUk0VdjMhCct5kodvsSAE1/vKHMmJhkLKI6K7upY2IvhC206qs
	 eCZp5XWr626z7mgxCJYwWI4q/XGs4U7JATLRBLyhUbDsqliCBRHFG2HELGydpVaBVf
	 0HLlD9sZh7n8OzmWV7eF9OcTPRjVVvT5bpOmo9K6nnahbHh62gw/Smx02h1vISVB5l
	 BRORk7OxwTWC8oCU/L/NPv+0fdWluwtzC9DPUb5+Ezr3vrZIfWDLo+cKLXMLFsrQ9E
	 zZW6Yj6atZVIQ==
Message-ID: <sashiko-outbox-276940@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/6] media: amphion: Try hung cores only as a fallback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ming Qian" <ming.qian@oss.nxp.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261218-amphion-pm-v1-3-280413ab07de@oss.nxp.com>
References: <20261218-amphion-pm-v1-0-280413ab07de@oss.nxp.com>
 <20261218-amphion-pm-v1-3-280413ab07de@oss.nxp.com>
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
Date: Fri, 18 Dec 2026 07:43:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] media: amphion: vpu_request_core() strands power-cycled hung
  sibling core
--

commit 530cac79c37127caff84822e3e6964591ac0db3c
Author: Ming Qian <ming.qian@oss.nxp.com>

media: amphion: Try hung cores only as a fallback

This commit splits core selection in vpu_request_core() into two passes
so that cores marked VPU_CORE_HANG are only checked in a fallback pass
when no non-hung core can be acquired.

> diff --git a/drivers/media/platform/amphion/vpu_core.c b/drivers/media/pl=
atform/amphion/vpu_core.c
> index 8bd546174705e..bf090fdc753f5 100644
> --- a/drivers/media/platform/amphion/vpu_core.c
> +++ b/drivers/media/platform/amphion/vpu_core.c

[ ... ]

> +struct vpu_core *vpu_request_core(struct vpu_dev *vpu, enum vpu_core_typ=
e type)
> +{
> +	struct vpu_core *core;
> +
> +	mutex_lock(&vpu->lock);
> +
> +	core =3D vpu_request_core_by_type(vpu, type, false);
> +	/* An idle hung core may be usable again after power loss. */
> +	if (!core)
> +		core =3D vpu_request_core_by_type(vpu, type, true);
> +
>  	mutex_unlock(&vpu->lock);
> =20
>  	return core;

[Severity: Medium]
Can this leave a power-cycled hung sibling core permanently stranded in
VPU_CORE_HANG on multi-core platforms?

On i.MX8Q, the two encoder cores have independent power domains, so one
can hang, go idle, and lose power while the sibling stays active.  Pass 1
picks that active sibling without checking supported_instance_count, so
vpu_request_core() never falls back to recover_hung.

That leaves the power-cycled core stuck in VPU_CORE_HANG, halving encoder
parallelism and failing new opens with -EINVAL in
vpu_core_acquire_instance() once the sibling is full.  Manual debugfs
reset in vpu_dbg_core_write() is also a no-op once power is lost.

Checking supported_instance_count in vpu_core_find_proper_by_type() would
at least allow fallback recovery once the active sibling is full.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-amphion-pm=
-v1-0-280413ab07de@oss.nxp.com?part=3D3
