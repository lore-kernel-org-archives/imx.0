Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952490;
	b=Y4+VJz0+a7AX4eANSB93qkkKp6EeqU5UijOqOldTO9teaFdYYaPmX7Hhw5Jw+9y9GYbw
	 fblhYYioWZZXyHhpqexh1IytVm3gasBTpzFy7O7zrzTYjQL7nPzkS+6udhRjTR3sz1tLd
	 5E8h4kDRv86vChR4/O4R4Kr1qbwU/eMnRlRY3tfd+r8K/pqckB6/qC75vvgSHjO/2yWr3
	 fWr5Hp74SWQGI257YonajPSeWS1nKj40E8zdw1xgjz+NXXdlG6haLsNc5HgRHtXyCrcLP
	 kBJV+q0LzzwNobTkP5cVkT8Ip19J9TjyWh3qMjdXamkKoUQLFBI/6Q3eGZM4cqsMkaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952490;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UKqWY7QFQWBMscDDLy2GO+ukqJ6yYppoEtIfpou6mbs=;
	b=xSs72j0cjZtcJjF51cRYy0klcf3N+JXcyt7f8Aogs75p1dsvY2/JS/fG2E04/HnUnOeU
	 LQ8wxrs32FS7OaGjh2Wor7HO5wv32PfWyKixfqzi5Kv/kkcliYyIwBFMBjAhcgaFn/AFZ
	 aH+dqDE4VWAgnpTjHy++AnHQsnLIuNk99cVL2NgXV19fNg0G3fz6hz0jwt2hcl9qFIJLm
	 bcAK3OCk8vMJWm7HyuYByPIYWV31NXCkeMdIOy0H+yIDQ1LZlIjYAvOWnPggcEu9vwREF
	 weoZ9Jmx/l33CTtbyXObR8XqSI+kDXdC7BipYIXqOIoXIxSOduCDmL3QDBMUhzGSnBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="b/MnowaK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65FB9606A333
	for <imx@lists.linux.dev>; Tue, 22 Dec 2026 15:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b/MnowaK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AF521F000DA;
	Tue, 22 Dec 2026 15:14:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797952490;
	bh=UKqWY7QFQWBMscDDLy2GO+ukqJ6yYppoEtIfpou6mbs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b/MnowaK4LMBavs8AEg6WKr71gIc1173Tsb8u4j/fT17Xgnu2woGH1t1MNZWJusFl
	 UDG2VdtDvK+UC/kKNdM04gNLPQezAug0L76+R4pKWqCiMA4SECr4iycwNRZnA/h4P2
	 Z73PfD8qoCegoBjamnQRq01ixA4RPRIiGWNdD4DBZwEM4TuxwSb0AAtZO83j/JnZSL
	 KqZEcqD9UeKjRpjAK5UMek2TtKl3UzndoDBSC0HkPsS1tjrb3KeMcSThup4E1uhRAV
	 W8Hhid64z2vJ2Qd6xItBH/R27YOXEpMcXzwYtA1zVjkrQJFX9AJSmHCIsrocEHTHff
	 8UmYNut46+vyQ==
Message-ID: <sashiko-outbox-284507@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/7] media: nxp: imx8-isi: m2m: reject horizontal flip
 with odd widths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Matthias Fend" <matthias.fend@emfend.at>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222-imx8-isi-fixes-v1-6-37dda656b8e9@emfend.at>
References: <20261222-imx8-isi-fixes-v1-0-37dda656b8e9@emfend.at>
 <20261222-imx8-isi-fixes-v1-6-37dda656b8e9@emfend.at>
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
Date: Tue, 22 Dec 2026 15:14:49 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] media: imx8-isi: mxc_isi_m2m_vb2_prepare_streaming() rejects
  OUTPUT STREAMON
- [Medium] media: imx8-isi: unlocked cap and is_busy reads in
  mxc_isi_m2m_ctx_s_ctrl()
- [Low] media: imx8-isi: missing try_ctrl validation for V4L2_CID_HFLIP
--

commit ffa7d7c4405fe470e129868cd562a735735a717a
Author: Matthias Fend <matthias.fend@emfend.at>

media: nxp: imx8-isi: m2m: reject horizontal flip with odd widths

This commit rejects horizontal flip on horizontally subsampled capture
formats with an odd width when preparing to stream and when setting
V4L2_CID_HFLIP while the capture queue is busy.

> diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c b/drivers=
/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
> index 04e0f9af434de..6886ffeea71c6 100644
> --- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
> +++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c

[ ... ]

> @@ -258,6 +264,15 @@ static int mxc_isi_m2m_vb2_prepare_streaming(struct =
vb2_queue *q)
>  	bool bypass;
>  	int ret;
> =20
> +	if (!mxc_isi_m2m_hflip_supported(&ctx->queues.cap) &&
> +	    v4l2_ctrl_g_ctrl(v4l2_ctrl_find(&ctx->ctrls.handler,
> +					    V4L2_CID_HFLIP))) {
> +		dev_dbg(m2m->isi->dev,
> +			"horizontal flip requires an even width for %p4cc\n",
> +			&cap_pix->pixelformat);
> +		return -EINVAL;
> +	}

[Severity: Medium]
Can this reject VIDIOC_STREAMON on the output queue before the capture
format is finalized?

Both queues share mxc_isi_m2m_vb2_qops, and mxc_isi_m2m_s_fmt_vid()
propagates the output format to ctx->queues.cap.  Enabling V4L2_CID_HFLIP
with an odd-width YUYV output format and starting the output queue before
setting a compatible capture format now fails with -EINVAL.

Restricting this check to V4L2_TYPE_IS_CAPTURE(q->type) would keep
output-first workflows working.

[ ... ]

> @@ -442,6 +457,10 @@ static int mxc_isi_m2m_ctx_s_ctrl(struct v4l2_ctrl *=
ctrl)
> =20
>  	switch (ctrl->id) {
>  	case V4L2_CID_HFLIP:
> +		if (ctrl->val && !mxc_isi_m2m_hflip_supported(&ctx->queues.cap) &&
> +		    vb2_is_busy(v4l2_m2m_get_dst_vq(ctx->fh.m2m_ctx)))
> +			return -EINVAL;
> +
>  		ctx->ctrls.hflip =3D ctrl->val;
>  		break;

[Severity: Low]
Should this validation live in a .try_ctrl callback rather than .s_ctrl?

Because mxc_isi_m2m_ctx_ctrl_ops leaves .try_ctrl unset,
try_or_set_cluster() skips this check for VIDIOC_TRY_EXT_CTRLS and for
unchanged values, so VIDIOC_TRY_EXT_CTRLS accepts V4L2_CID_HFLIP=3D1 while
VIDIOC_S_CTRL rejects it on a busy odd-width capture queue.

A multi-control VIDIOC_S_EXT_CTRLS can also apply earlier controls before
failing on V4L2_CID_HFLIP.

[Severity: Medium]
Can mxc_isi_m2m_ctx_s_ctrl() race on ctx->queues.cap and dst_vq->is_busy
with concurrent ioctls on the same file descriptor?

mxc_isi_m2m_register() leaves vdev->lock NULL, so v4l2_ioctl_get_lock()
only takes ctx->vb2_lock for queue ioctls.  mxc_isi_m2m_ctx_s_ctrl() runs
under ctx->ctrls.handler.lock alone, while mxc_isi_m2m_s_fmt_vid() holds
no lock at all:

CPU0 (VIDIOC_S_CTRL)              CPU1 (VIDIOC_S_FMT)
lock(&ctx->ctrls.handler.lock)
mxc_isi_m2m_ctx_s_ctrl()
                                  mxc_isi_m2m_s_fmt_vid()
                                    ctx->queues.cap.format =3D *pix;
  mxc_isi_m2m_hflip_supported()   <-- torn read (old info, new width)
                                    ctx->queues.cap.info =3D info;
  ctx->ctrls.hflip =3D 1;

A torn read of ctx->queues.cap can bypass the odd-width check and let
corrupted chroma frames slip through; the same lockless VIDIOC_S_FMT also
races with the check in mxc_isi_m2m_vb2_prepare_streaming().

In addition, vb2_is_busy() reads dst_vq->is_busy without ctx->vb2_lock,
which is a data race on the shared bitfield word in struct vb2_queue and
allows VIDIOC_S_CTRL to observe is_busy =3D=3D 0 concurrently with
VIDIOC_REQBUFS.

Note that acquiring ctx->vb2_lock inside mxc_isi_m2m_ctx_s_ctrl() would
invert the lock order with mxc_isi_m2m_vb2_prepare_streaming(), which
calls v4l2_ctrl_g_ctrl() while holding ctx->vb2_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-imx8-isi-f=
ixes-v1-0-37dda656b8e9@emfend.at?part=3D6
