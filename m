Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668669;
	b=NjNVFi9UNEK7bj+X4pAxfgpDhT8MJckioVWDjMj2ajdD4OoANJkBg9soHT5XfPJuuCNF
	 vC8JxryWVer2q0hVE1lIwgGeexJD5+G7PNKcanENOI4hDOzy8tlDMDm1X7esQDdQFcLTK
	 DKkdp++DbcbXaPpX1RCfDEpdKSYTd2OPkL24UMsTNv3aQVeVrEdr4WbD3d50feYwZYq9S
	 H7vkBubx4q8B2r1fgz0TFrwms5M3d0Ve1CfbGgdrSUvvAOP4h+ho9ett/GOOHlY0jRPx/
	 ZDULxmZSpTbbJ4MDDFruP7Pwr0A1VVK3E4PJdJjRz0PGMQ4rMZOqrE8ksnWq1t+QWJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668669;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/DPQFIoMhk5TurnG4hpMrZ7AR09Fn7WHrmks7WkuXm8=;
	b=AiLSvIxbdfZwDBqWPAflEIvYdkGadduNEATH/VxhECzvxlIW6geUQxnV6LmklFqp6uZm
	 JRBEd6/GiYCHp3t4Pr0Y5vkHigLrsw/f/SBnuNIVcEf7G0Wd1cjB612z9OoocQQ3ohduo
	 4OxZYCxoSK+HRdhOaz89Mj4OowNAgZJU/Frt2W5JTLHZcsmHlldSIgvJdFmluUcM1lP03
	 yX7aALRFtvhy2c9DtlMaDjYy1KRoV32R5eEbR+fmGPlKWrdiqYgODXnjA7i69VV2XHYbA
	 B7qP6rX/JxhnFPcpepC697/xk61nbmpKV9fr/2NyO6IthNzVQP/mwQuotBRLjAJrdIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fXo3N90h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF023606A31D
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 18:37:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fXo3N90h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF37B1F00936;
	Mon,  7 Dec 2026 18:37:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796668669;
	bh=/DPQFIoMhk5TurnG4hpMrZ7AR09Fn7WHrmks7WkuXm8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fXo3N90hMPt9RE1DGv6JcuiWbfaLlD64jEoB+u2GQ94oNVLH5P633I2ZJbibD1rkw
	 ja+69Yu4mDOpeeMSpVpbNlE5aPdyD7W7eblVXI2iVeF1w56+8EZ6Cw7B2QLDs+Jz0c
	 H3/xICPzbIq+355jkS18T2agDQPLQZhrIHK0kA8Lx/PniJT5y6yLDkZWMDX3xAMrjk
	 WE7xI7pCTIdnMAo3ue/f1bf0X7ae3Q9tHOmodyzcJIYDUll4bHEZwZbQ+C2Mv+CfNH
	 PVKBdhsy4nwpqNfxkdX6lDNXjbS9vMUBYlTaqAZCn3DrWr55wmp/DPbMpPGizMXQvq
	 HuOLgQp15HTbg==
Message-ID: <sashiko-outbox-254751@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] pmdomain: imx: imx8m-blk-ctrl: Fix runtime PM usage
 counter leak
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yiwei Lin" <s921975628@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261207171927.59379-1-s921975628@gmail.com>
References: <20261207171927.59379-1-s921975628@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:37:48 +0000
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
- [Low] pmdomain: imx8m-blk-ctrl: missing Fixes trailer for commit
  2684ac05a8c4
--

commit 9495e777faa77b0c608526a9bb8537b4c31a4ae5
Author: Yiwei Lin <s921975628@gmail.com>

> pmdomain: imx: imx8m-blk-ctrl: Fix runtime PM usage counter leak
>
> pm_runtime_get_sync() increments the usage counter even when it fails,
> and the error path here does not drop it. Use pm_runtime_resume_and_get()
> instead, which leaves the counter unchanged on failure.
>
> Signed-off-by: Yiwei Lin <s921975628@gmail.com>

[Severity: Low]
This looks like a bug fix for the unbalanced pm_runtime_get_sync() error
path in imx8m_blk_ctrl_power_on().  Should this include:

  Fixes: 2684ac05a8c4 ("soc: imx: add i.MX8M blk-ctrl driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207171927.5937=
9-1-s921975628@gmail.com?part=3D1
