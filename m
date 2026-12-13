Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797141596;
	b=q+6iwKUNsGLG4fprltvDKbcTzBgPn3xyrK8QSoE7KQLqlJxPPI25VmlLmGAiNm7OuiGA
	 KKDmuQlEi2/8M6GGnSiouOheatdmKGM7PjCGxWUUpyFi14tbKp2Hu8jR158QT+Ms6EfHY
	 gayOR7vJiw6MEwvW88GZ3PbduzTLRsHDPuwKLc2Brar3yma76JGwItwJN3o2Z6VlQ095j
	 O0TKxt6UhMdCbX7xj4Ebb9d+iQQoQSodbgcKEWL03ILCLnGKkADixEz9Fdt0sdwXFZV0x
	 14f0wn1WlqMz74oJTJ9q528KuUTvecQ2Ksga5FQqZXwHaf0OtTll4/+olENHq5mmNQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141596;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7vYwIjuh+Butn9c0/BAVM3E5fX7Y6veVxCBsEC6ReVQ=;
	b=mbYjIqrnTKeKX4SIVWl9uirq8U5UysKQaB4bxUAJGvxQvxDdAAqlMR9bGvpzougXb9rv
	 UWQnPtPdrj2fDaScEi0/Nff2kTieac73FFflqrG28vMMEs+qp42/IH2HIy3FW17jJmq5N
	 7NmxhnfduiFH2QMpkKFevKT3abbdCcjX//ip1lgMu7vwMQXqEaTdteqZIEojVErTWrFLz
	 Xq4XPof1guyR2vdkMbv1HrzGAsb6wAOB6ulBhdxbnOqfgphDlf+xLy37dK5gyAe05F9+P
	 fGC6G5mBp/4tCzPlvvGC2DF8vl5sP4XlnjUEcOLXHuNbOdhIFkb7g51+iAKJATsvQVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mLdMS2q/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E60606A31D
	for <imx@lists.linux.dev>; Sun, 13 Dec 2026 05:59:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLdMS2q/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DB1F1F00936;
	Sun, 13 Dec 2026 05:59:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797141596;
	bh=7vYwIjuh+Butn9c0/BAVM3E5fX7Y6veVxCBsEC6ReVQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mLdMS2q/fUi2h/R1eLvLlHtI33drzC6gIiieKYO5rzhLj1GsWztbu6HDLnfE9hx60
	 iSZbfunPpmOlfgdHAKqj/eSwYfSqGFOhrFINuWn6Im2PhvRr0UEi51u9sw1zGNFAiV
	 iqEbAAWwammeJT1iHanymcysBBMyaJg6GjloWq+VfIwpICuWoruhBsfdv2U1Vkds4K
	 9dNPS71SnbzafG6CogbU3wVUmHUZF1Rwr1lTKoBR5QyMqKfSzWhz2W+4Bib78t8i2k
	 PvvhyoGzA7QrcN7LViLiRzQwia6hwHH0mVc2Jrj3QdfGIf2mofqjabZGoqEGOMgXBu
	 dPvyWWahX1yLg==
Message-ID: <sashiko-outbox-266332@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] media: imx7-media-csi: Fix video device leak on
 registration failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wanhui Fu" <fuwh1120@163.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261213055104.940957-1-fuwh1120@163.com>
References: <20261213055104.940957-1-fuwh1120@163.com>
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
Date: Sun, 13 Dec 2026 05:59:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] media: imx7-media-csi: Fixes trailer cites wrong commit
  05f634040c0d
--

commit f3dce9bcbdbecfb45d12d42a111eaa703747ed17
Author: Wanhui Fu <fuwh1120@163.com>

> media: imx7-media-csi: Fix video device leak on registration failure
>
> If video_register_device() fails, the release callback is not called
> and the video device allocated in imx7_csi_video_init() is leaked.
>
> Call video_device_release() only if video_register_device() fails.
> If media_create_pad_link() fails, imx7_csi_video_register() already
> calls video_unregister_device().
>
> Found it by a self-developed static analysis tool and compile-test passed.
>
> Fixes: 05f634040c0d ("media: staging/imx7: add imx7 CSI subdev driver")
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>

[Severity: Low]
Does the Fixes tag point to the right commit?  In 05f634040c0d ("media:
staging/imx7: add imx7 CSI subdev driver"), imx7-media-csi.c delegated
video device registration to imx-media-capture.c.

The video_register_device() failure path was imported into this driver by
01ac6b754287 ("media: staging: media: imx: imx7-media-csi: Import video
device helpers").  Should the trailer be:

  Fixes: 01ac6b754287 ("media: staging: media: imx: imx7-media-csi: Import =
video device helpers")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213055104.9409=
57-1-fuwh1120@163.com?part=3D1
