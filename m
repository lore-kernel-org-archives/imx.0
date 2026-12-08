Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696814;
	b=LbIoAHbB0WydmnVdefguWHBwTTcMsUsCkjyt2uJKvN5G21POUiu9lW80p7CWGJitdRql
	 AQ4Nfw9wTAbk4nz/XawC5zOdP7P9Q75IE+SMPRtKaNHtHvAy6+e3nhLXtwuPJGAbUxm39
	 1I9+pu0gvQ84p1ClM/oeOedfty/P0QnShU12nBN4J+5ptPgO8Ap60rL59uQ9SxnHm7GAl
	 eyi4IjfY043fEBfH3FzSTLFz0jgFNpl3gjONWOAyrHml2WXwxxFhyIdVyv6uJofTTb08K
	 33vH57vBqaj0917TqM0Bt6McNEHVj7UUHlC16yjjrpj9BfJdIL8bJXNX4y6+wZ2tLJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696814;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JyPeJdbU58ExsPB2XC5xfAp8Pl1i2iHQqssfdzgQMaY=;
	b=HFQN3Y1XlBP+r0VUSNkejtGLuavx/qTASnLU7C2dfOfMCsUeeGFfbjXCmx6WUHclFF6W
	 sfCEulR5jhD5yiLMatdFkbUa2CWwvanz47ArsizF3XsK7mMDINV4UVUAGYIjLDltHaMiT
	 FqlxwLJr1MkbRYZGmBgvfpYFz9KmEbvctU78pKGGFEeIctHhHDVQrHfCSG9/I0Jv8mN8s
	 DJFHdu7hskTXZzhdwXh5+kYKQeM8d5fF7JkebV51rF2WBnbfJ0itjWBKKXs6kyVmKVOpT
	 TKEA09TnQRg3NNjtl/UChObjUZwkoJkQKsdNgTM0ZNfo7SMXuvADuKyArJ4Zt1MpKrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=otU3gX9+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A51606A31D;
	Tue,  8 Dec 2026 02:26:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=otU3gX9+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E67751F0092B;
	Tue,  8 Dec 2026 02:26:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796696814;
	bh=JyPeJdbU58ExsPB2XC5xfAp8Pl1i2iHQqssfdzgQMaY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=otU3gX9+tj9Fgbo2WClOCP6oPErmIxzUDf0Tsf2V/Y+jdS/XqCq1mSc3JU76pABVl
	 bP/hap+WDQI1HbXa1O/tQxhMrIforEFq3Pd28OQris2EZVRBIQvkZi4dmEOplx9YGB
	 m7iUCUP70o5Y/T127Y5cL2+qqJRK4xRG4YGPuCS0wKVXpNufCod1WMvkrciQ6I5AZk
	 GIbXCfW1iT3iO6O98M/xUAVzmIWSEcKgXpqcLcPqmkRNRrWepA9xrtWidHKie/5shP
	 S7ksZw+zaxtqI+4sB4ixUhmneS/w5dlXf9+EbIt0WkkGAOUd6imWlPkk4TbErydorJ
	 bx6rcLvjjaIvA==
Message-ID: <sashiko-outbox-255633@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 06/11] media: chips-media: wave6: Add Wave6 encoder
 firmware interface
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nas Chung" <nas.chung@chipsnmedia.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <450062dcd87822184e1da9338ce43baf53342897.1796632836.git.nas.chung@chipsnmedia.com>
References: <cover.1796632836.git.nas.chung@chipsnmedia.com>
 <450062dcd87822184e1da9338ce43baf53342897.1796632836.git.nas.chung@chipsnmedia.com>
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
Date: Tue, 08 Dec 2026 02:26:53 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] media: wave6: avoid large by-value stack copies in encoder
  register helpers
- [Medium] media: wave6: update cached bitrate only after
  W6_CMD_ENC_SET_PARAM succeeds
- [Medium] media: wave6: unsynchronized triple-read race on
  enc_ctrls.bitrate
- [Medium] media: wave6: wave6_vpu_core_irq() drops coalesced completion
  interrupts
- [Medium] media: wave6: unsynchronized work_buffers_avail access in
  hardirq
- [Medium] media: wave6: order-3 kzalloc under hw_lock in
  wave6_vpu_enc_open()
- [Low] media: wave6: remove unused dev parameter in
  wave6_vpu_build_up_enc_param()
--

commit 9a5d206e975e80f580f1c8334d6de11791ef627b
Author: Nas Chung <nas.chung@chipsnmedia.com>

media: chips-media: wave6: Add Wave6 encoder firmware interface

This commit adds the low-level encoder firmware interface, register
definitions, and API helpers for managing Wave6 encoder instances,
parameters, frame buffers, and picture encoding.

> diff --git a/drivers/media/platform/chips-media/wave6/wave6-hw.c b/driver=
s/media/platform/chips-media/wave6/wave6-hw.c
> index 847ec409c3d10..17c1514cbfd99 100644
> --- a/drivers/media/platform/chips-media/wave6/wave6-hw.c
> +++ b/drivers/media/platform/chips-media/wave6/wave6-hw.c
> @@ -151,7 +151,9 @@ void wave6_vpu_enable_interrupt(struct vpu_core_devic=
e *core)
> =20
>  	lockdep_assert_held(&core->hw_lock);
> =20
> -	data =3D BIT(W6_INT_BIT_INIT_SEQ);
> +	data =3D BIT(W6_INT_BIT_ENC_SET_PARAM);
> +	data |=3D BIT(W6_INT_BIT_ENC_PIC);
> +	data |=3D BIT(W6_INT_BIT_INIT_SEQ);
>  	data |=3D BIT(W6_INT_BIT_DEC_PIC);
>  	data |=3D BIT(W6_INT_BIT_BSBUF_ERROR);
>  	data |=3D BIT(W6_INT_BIT_REQ_WORK_BUF);

[Severity: Medium]
Can wave6_vpu_core_irq() drop coalesced completion interrupts when
W6_INT_BIT_REQ_WORK_BUF is set alongside another interrupt bit?

drivers/media/platform/chips-media/wave6/wave6-vpu-core.c:wave6_vpu_core_ir=
q() {
	...
	vpu_write_reg(core, W6_VPU_VINT_REASON_CLEAR, irq_info.status);
	vpu_write_reg(core, W6_VPU_VINT_CLEAR, VINT_CLEAR);

	if (irq_info.status & BIT(W6_INT_BIT_REQ_WORK_BUF)) {
		wave6_vpu_require_work_buffer(core->vpu, core->reg_base);

		return IRQ_HANDLED;
	}
	...
}

Because all bits in irq_info.status are cleared in hardware before the early
return, a co-occurring completion (such as W6_INT_BIT_ENC_SET_PARAM or
W6_INT_BIT_ENC_PIC from another instance on the same core) is never queued =
to
core->irq_fifo and stalls that instance until W6_VPU_TIMEOUT_MS expires.
Returning IRQ_HANDLED only when no other bits remain after masking off
BIT(W6_INT_BIT_REQ_WORK_BUF) would avoid losing those completions.

[Severity: Medium]
Is vpu->work_buffers_avail accessed without synchronization across per-core
hardirq handlers?

wave6_vpu_create_cores() can register up to four cores sharing core->vpu,
each with its own IRQ running wave6_vpu_core_irq() ->
wave6_vpu_require_work_buffer():

drivers/media/platform/chips-media/wave6/wave6-vpu.c:wave6_vpu_require_work=
_buffer() {
	...
	if (WARN_ON(vpu->work_buffers_avail =3D=3D 0))
		goto exit;

	vpu->work_buffers_avail--;
	vb =3D &vpu->work_buffers[vpu->work_buffers_avail];
	...
}

If two cores handle W6_INT_BIT_REQ_WORK_BUF concurrently (for example during
concurrent W6_CMD_CREATE_INSTANCE calls), both CPUs can hand out the same D=
MA
work buffer or both pass the zero check when one buffer remains, underflowi=
ng
work_buffers_avail and indexing vpu->work_buffers[] out of bounds in hardirq
context.

[ ... ]

> +int wave6_vpu_build_up_enc_param(struct device *dev, struct vpu_instance=
 *inst,
> +				 struct enc_open_param *param)

[Severity: Low]
This isn't a bug, but the leading dev parameter is unused in
wave6_vpu_build_up_enc_param() and makes its signature inconsistent with
wave6_vpu_build_up_dec_param(struct vpu_instance *inst, struct dec_open_par=
am
*param) in wave6-hw.h.

[ ... ]

> +static void wave6_gen_change_param_reg_common(struct vpu_instance *inst,
> +					      struct enc_info *p_enc_info,
> +					      struct enc_cmd_change_param_reg *reg)
> +{
> +	if (p_enc_info->open_param.codec_param.bitrate !=3D inst->enc_ctrls.bit=
rate) {
> +		reg->enable |=3D SET_PARAM_ENABLE_RC_TARGET_RATE;
> +		reg->rc_target_rate =3D inst->enc_ctrls.bitrate;
> +		p_enc_info->open_param.codec_param.bitrate =3D inst->enc_ctrls.bitrate;
> +	}
> +}

[ ... ]

> +int wave6_vpu_enc_issue_seq_change(struct vpu_instance *inst, bool *chan=
ged)
> +{
> +	struct enc_cmd_change_param_reg reg =3D {};
> +	struct enc_info *p_enc_info;
> +	int ret;
> +
> +	guard(mutex)(&inst->dev->hw_lock);
> +
> +	p_enc_info =3D &inst->codec_info->enc_info;
> +
> +	wave6_gen_change_param_reg_common(inst, p_enc_info, &reg);
> +
> +	if (!reg.enable)
> +		return 0;
> +
> +	vpu_write_reg_relaxed(inst->dev, W6_CMD_ENC_SET_PARAM_OPTION,
> +			      W6_SET_PARAM_OPT_CHANGE_PARAM);
> +	vpu_write_reg_relaxed(inst->dev, W6_CMD_ENC_SET_PARAM_ENABLE, reg.enabl=
e);
> +	vpu_write_reg_relaxed(inst->dev, W6_CMD_ENC_SET_PARAM_RC_TARGET_RATE, r=
eg.rc_target_rate);
> +
> +	ret =3D wave6_send_command_sync(inst->dev, inst->id, inst->std, W6_CMD_=
ENC_SET_PARAM, NULL);
> +	if (ret)
> +		return ret;
> +
> +	*changed =3D true;
> +
> +	return 0;
> +}

[Severity: Medium]
Should p_enc_info->open_param.codec_param.bitrate only be updated after
wave6_send_command_sync() succeeds?

If W6_CMD_ENC_SET_PARAM fails (for instance with -ETIMEDOUT or -EIO), the
cached bitrate has already been overwritten.  Later frames then see no
difference against inst->enc_ctrls.bitrate, skip retrying the command, and
silently keep encoding at the stale hardware bitrate.

[Severity: Medium]
Can a concurrent VIDIOC_S_CTRL update to inst->enc_ctrls.bitrate be lost due
to the unsynchronized triple read in wave6_gen_change_param_reg_common()?

wave6_vpu_enc_issue_seq_change() holds only core->hw_lock, whereas control
updates hold core->dev_lock and v4l2_ctrl_hdl.lock:

CPU0 (device_run)                       CPU1 (VIDIOC_S_CTRL)
wave6_vpu_enc_issue_seq_change()
  mutex_lock(&core->hw_lock)
  wave6_gen_change_param_reg_common()
    codec_param.bitrate !=3D B1
    reg->rc_target_rate =3D B1
                                        wave6_vpu_enc_s_ctrl()
                                          inst->enc_ctrls.bitrate =3D B2
    codec_param.bitrate =3D B2  <-- hardware gets B1, cache records B2

Subsequent frames then see codec_param.bitrate =3D=3D inst->enc_ctrls.bitra=
te and
never program B2 into hardware.  Snapshotting READ_ONCE(inst->enc_ctrls.bit=
rate)
once into a local variable and updating the cached bitrate from that snapsh=
ot
after the command succeeds would avoid the data race.

[ ... ]

> +static void wave6_gen_enc_pic_reg(struct enc_info *p_enc_info, bool cbcr=
_interleave, bool nv21,
> +				  struct enc_param *opt, struct enc_cmd_enc_pic_reg *reg)
> +{
> +	struct enc_open_param open =3D p_enc_info->open_param;
> +	struct enc_codec_param param =3D open.codec_param;

[Severity: Medium]
Can these by-value copies be replaced with pointers to avoid putting ~1.6 KB
of structs onto the kernel stack on every frame?

struct enc_open_param (~824 bytes) and struct enc_codec_param (768 bytes) a=
re
both copied onto the stack here just to read a few scalar fields, and
inlining into wave6_vpu_enc_start_one_frame() combines them with its
116-byte reg local (~1,708 bytes total).  wave6_update_enc_info() similarly
copies struct enc_open_param by value into wave6_vpu_enc_issue_seq_init()
alongside its 416-byte reg local (~1,240 bytes total).

On 32-bit COMPILE_TEST builds (where CONFIG_FRAME_WARN defaults to 1024-1280
bytes) or KASAN/KMSAN builds, this risks -Wframe-larger-than warnings and
excessive stack usage.  Using pointers as in wave6_gen_set_param_reg_common=
()
avoids both the stack frame growth and the per-frame copies.

> diff --git a/drivers/media/platform/chips-media/wave6/wave6-vpuapi.c b/dr=
ivers/media/platform/chips-media/wave6/wave6-vpuapi.c
> index e5e67a0a42afc..ba35eb8a672cd 100644
> --- a/drivers/media/platform/chips-media/wave6/wave6-vpuapi.c
> +++ b/drivers/media/platform/chips-media/wave6/wave6-vpuapi.c
> @@ -200,3 +200,134 @@ void wave6_vpu_dec_reset_frame_buffer_info(struct v=
pu_instance *inst)
>  		wave6_vdi_free_dma(&inst->aux_vbuf[AUX_BUF_FBC_C_TBL][i]);
>  	}
>  }
> +
> +int wave6_vpu_enc_open(struct vpu_instance *inst, struct enc_open_param =
*pop)
> +{
> +	struct vpu_core_device *core =3D inst->dev;
> +	struct enc_info *p_enc_info;
> +	int ret;
> +
> +	guard(mutex)(&core->hw_lock);
> +
> +	if (!wave6_vpu_is_init(core))
> +		return -ENODEV;
> +
> +	inst->codec_info =3D kzalloc_obj(*inst->codec_info);

[Severity: Medium]
Can inst->codec_info be sized to struct enc_info and allocated before taking
core->hw_lock?

Because struct vpu_instance puts the ~896-byte struct enc_info in a union
with the ~20.8 KiB struct dec_info, kzalloc_obj(*inst->codec_info) performs=
 a
GFP_KERNEL order-3 (32 KiB) contiguous allocation for every encoder instanc=
e,
wasting ~31 KiB per instance.  Doing this while holding core->hw_lock means
direct reclaim or compaction under memory pressure stalls active streams on
the same core, since wave6_vpu_core_irq_thread() and per-frame submission
both contend on core->hw_lock, risking frame drops or W6_VPU_TIMEOUT_MS
timeouts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796632836.gi=
t.nas.chung@chipsnmedia.com?part=3D6
