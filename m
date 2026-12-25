Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798187320;
	b=G043lJISrK97cge4NtfCXhCynNLlR49BmNIuOIF+uAcmmj3omlYBqwyfco5PKLq/SKQG
	 Lfn2EN8Aoj8uZKomv9iIRvr4XSBENKCJS78k65tyI106nei8KsxC84sV13dHyUpIHNhAr
	 PGu4X7gVSaSlpC+of2CqDOmBD9Zti05XQA0mnDRyxpkYLZtmfgDlBryWtW9WItwTGD36E
	 /nQeZcLxq3ldJwIVDHanKQnLy4mmFqM5Y7thCT/tYvGh623ICOc0DV+TCF5+3WdvcNvrv
	 0247zEtb+HR1QayQ2mOkKjbcd110y47g9kGzASpMpiCuMpYO1J44IfIvZho1hMh8QZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798187320;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0cfa6Md8ZkX68Om9tzVAWyAlFAIkSE7eppUWSe6UdB8=;
	b=h2eo7L08QGrS9LvnoJmZoeKc6WBgaxNrqEIdxUSsEW5n0/9ln0eilWGZv7UhHGXfQvyf
	 tKDHONYHC9Lm8lALaCNo5IT1tX9pXaaOmlOX9iPDGsqsrwdOQW2qnOk46f/HQElxufOD3
	 EgnXcv4UWsOZoZjEABOj/Z6pLH7p+Tci9SWra+fXr/N6peFj7O3BcNqL5kCzz8WMfjR9Z
	 lSlds3hPIWMYcVdbUozjE4RqzCE+2QhU4RIZ3qMPc2dE3NkT0vWy/V7ryG4ppeJ6PbS89
	 0HCA3bG6S3JC7O/s8VgDzz5C9CEOskb3OBLhXBek8D+ibCuHeQ4yh7nofOAQdgQ154w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gMR4cy55;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A767606A31A;
	Fri, 25 Dec 2026 08:28:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gMR4cy55
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09A2A1F000DA;
	Fri, 25 Dec 2026 08:28:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798187320;
	bh=0cfa6Md8ZkX68Om9tzVAWyAlFAIkSE7eppUWSe6UdB8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gMR4cy55lDUg7tvtUp7SNIh7hGhe9jc0PAk0FXlwzZBFxMRiVGJWhMj6uPitDDxbT
	 3tyfTsOGvWqdMS/EpWvXRPY66zYvjIe3BdTzLG9rP6Pm5Lr9dn+KYyfeExzBj49M+d
	 jzb9faz5TPV4xkps3T/VxtbXMTUrbip9YJ6obo9Bwm5EKdNC+a2R8osR3he5MSATcf
	 fMsuMy0vh0O2gZoN7DSZyDHy3neMKKrv1iFTckmZ5HpbUmngJYAoOswDl/6Kn15tPe
	 J1NX/W1SwnH92Mgh9eBEOIISoypV1t7VVuSH8FUg7/IJeUTBj4GRjzVpt3si9Ashsx
	 grnRXuQEj94Kg==
Message-ID: <sashiko-outbox-288061@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/8] ASoC: imx-rpmsg: Manage reserved DMA memory with
 devres
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chancel Liu" <chancel.liu@oss.nxp.com>
Cc: linux-sound@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261225-for-next-v1-6-2fb051092f4e@nxp.com>
References: <20261225-for-next-v1-0-2fb051092f4e@nxp.com>
 <20261225-for-next-v1-6-2fb051092f4e@nxp.com>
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
Date: Fri, 25 Dec 2026 08:28:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: imx-rpmsg: missing Fixes tag for reserved DMA memory leak
  fix
--

commit ccfab126fb6788f104788fbe0b7f88ead4e6903a
Author: Chancel Liu <chancel.liu@nxp.com>

> ASoC: imx-rpmsg: Manage reserved DMA memory with devres
>
> The reserved DMA memory assignment is not released on probe failure
> or device unbind. A subsequent probe can fail to assign the region
> again because the device already has coherent DMA memory.
>
> Install the CPU DAI's DT node before calling the managed initializer,
> which still selects memory-region index 0. Release uses the stored
> assignment, so it does not need dev->of_node. Register the card after
> assigning the region so the card is torn down before DMA memory is
> released.
>
> Signed-off-by: Chancel Liu <chancel.liu@nxp.com>

[Severity: Low]
This fixes an unreleased of_reserved_mem_device_init_by_idx() call
introduced when the driver was added.  Should this include:

  Fixes: 39f8405c3e50 ("ASoC: imx-rpmsg: Add machine driver for audio base =
on rpmsg")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-for-next-v=
1-0-2fb051092f4e@nxp.com?part=3D6
