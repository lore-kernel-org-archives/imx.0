Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796695454;
	b=a0yB0c0mUkLANnYDrolHsi/SXutCm+W9y/KM2H5u2KHq8CkXN1FSHH7sN+61NKI7cfCv
	 CivzsIdF6C7zF+/B01PYjb9LkLYYNGDjn58wRt/ac/vwnXQKCQuLe1W8TJ25zIeZS9rb6
	 m3+xO/eOyQu9I7bQX9CjP2jgozlHLK7CCOKbAqzEev7umA1BMy0HnHAfH/VDZgMw3Rp1q
	 r0giDql3his3zHV18DwTqUghMmQWg8z+Y/Vi422A6n+Dod/N9lfnZJqlOH8+EK93TTVnr
	 T2DItjNhS2VBUk/cH77WIc8hEDIMFJuuYAWgeLXgycxjJ2TEE/kI+5WG+K894vG/94w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695454;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x+1sSoKeQKNIE+bFY7k+pa7ZdB1waNXbhX0NAe17rYM=;
	b=RfcJfHKewyWIPmiVW6pouA1Qd02WTfjSOU9Ch9DdynXftRURCQ10c1mY4174bOzXYhl6
	 ArIh1jLoFYx9dERm6pJvm6CqAKdhnPolvRDxt6gR7hD5jypjUGhsQY/wxfGBViOEfSqVH
	 QuCGEMlKM4JrWMtRbByjcOYLYv+6lC/nH8Ivu96PkCS9OG8No0FpgTuzfW4DwuwIYtV7/
	 PY08tWVZ7wJgdJwrCO9euhUwszlppeilRfBi3jHmNqMsoRyO6H7ZYi4V6tecDMhklQA7s
	 gFq7VbVTZu4nOuYhcy3UZRaHRIIGJ32dioZpc11cEy31K4rh0InTbQyB1loEZDbcm4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WY4V40Hi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 180FA606A685;
	Tue,  8 Dec 2026 02:04:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WY4V40Hi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BBA51F0092B;
	Tue,  8 Dec 2026 02:04:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796695453;
	bh=x+1sSoKeQKNIE+bFY7k+pa7ZdB1waNXbhX0NAe17rYM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WY4V40HifYKmN4Rw25WkaZ2mJEK3limdtDXzMw18IGW1NYuwa9zi1ZjC7mm3nB0OW
	 QQvoBjTOweXICZD3hzZcsqfDWol3yy4cZuhYWzfSidQoyOhqWxCpSR3phG7i8RqnkS
	 XmFw0FlENB56xhgoodadMsir9RX/24HiKizqz9VxHNGXu1cpHApvt1q0Rn7x8to4MO
	 ELBFDYpZRbJ1BrHtPGCY2aVcMNud/jpD31TKpO9X4+Nq+S3vLv40M9TKhS523IX8vT
	 TNPPONSTjwSesAX1XLOZenrqjtbIRID8IRPKs6bqSJ1KAKygXVXdDA6Gr9cUZf8bl8
	 aDEoxXZZ5ZMHw==
Message-ID: <sashiko-outbox-255588@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 05/11] media: chips-media: wave6: Add Wave6 m2m
 decoder
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nas Chung" <nas.chung@chipsnmedia.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <efafef86c0e71beb49e792b2144eea1610ceed61.1796632836.git.nas.chung@chipsnmedia.com>
References: <cover.1796632836.git.nas.chung@chipsnmedia.com>
 <efafef86c0e71beb49e792b2144eea1610ceed61.1796632836.git.nas.chung@chipsnmedia.com>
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
Date: Tue, 08 Dec 2026 02:04:12 +0000

Thank you for your contribution! Sashiko AI review found 33 potential
issues to consider:
- [Critical] media: wave6: missing CAPTURE plane size check allows DMA
  overflow
- [High] media: wave6: wave6_vpu_core_runtime_resume() skips VPU
  power-on if idle
- [High] media: wave6: unlocked work_buffers_avail in
  wave6_vpu_require_work_buffer()
- [High] media: wave6: use-after-free of m2m_ctx in
  wave6_vpu_dec_release()
- [High] media: wave6: unlocked cap_q_ctx.rdy_queue traversal races with
  queue ops
- [High] media: wave6: unlocked state/format updates and early event on
  source change
- [High] media: wave6: infinite job loop on failure in
  wave6_vpu_dec_seek_header()
- [High] media: wave6: decoder drain deadlocks when all CAPTURE buffers
  are used
- [High] media: wave6: scaler bounds overflow, race, and flag bugs in
  s_selection()
- [High] media: wave6: OUTPUT STREAMOFF/STREAMON after drain leaves
  decoder stalled
- [High] media: wave6: race between finish_decode() and
  device_run_timeout()
- [High] media: wave6: unlocked decrement of work_buffers_avail in
  hardirq
- [High] media: wave6: unlocked INIT_SEQ update before format in source
  change
- [Medium] media: wave6: wave6_vpu_core_irq() drops co-pending IRQs on
  REQ_WORK_BUF
- [Medium] media: wave6: wave6_vpu_dec_s_selection() races with display
  buffer setup
- [Medium] media: wave6: zero pixelformat matched in
  wave6_find_vpu_fmt()
- [Medium] media: wave6: stale instance state after
  wave6_vpu_dec_destroy_instance()
- [Medium] media: wave6: wave6_vpu_dec_s_fmt_out() mutates dst_fmt while
  CAPTURE is busy
- [Medium] media: wave6: ignored buffer registration errors in
  prepare_decode()
- [Medium] media: wave6: skipped FBC setup in
  wave6_vpu_dec_start_streaming() after seek
- [Medium] media: wave6: inconsistent OUTPUT colorspace handling in
  try_fmt and s_fmt
- [Medium] media: wave6: wave6_vpu_dec_s_fmt_out() mutates dst_fmt while
  CAPTURE is busy
- [Medium] media: wave6: wave6_vpu_dec_g_selection() returns visible
  crop for CROP_BOUNDS
- [Medium] media: wave6: wave6_vpu_dec_try_fmt_cap() mishandles
  VPU_INST_STATE_SEEK
- [Medium] media: wave6: wave6_vpu_dec_release() frees ctrl handler
  before v4l2_fh_exit()
- [Medium] media: wave6: missing reinit_completion() before
  W6_CMD_INIT_SEQ
- [Medium] media: wave6: unhandled query error in
  wave6_vpu_dec_finish_decode()
- [Medium] media: wave6: duplicate disp_buf entries exhaust buffer
  tracking
- [Medium] media: wave6: infinite job reschedule loop on
  DEC_NOTI_FLAG_NO_FB
- [Medium] media: wave6: wave6_handle_bitstream_buffer() treats 0-byte
  DMABUF as EOS
- [Medium] media: wave6: race updating m2m drain state outside
  inst->lock
- [Medium] media: wave6: core->dev_lock serializes all instances across
  blocking waits
- [Low] media: wave6: wave6_vpu_dec_try_fmt_cap() locks dimensions in
  SEEK from OPEN
--

commit 730a84c3410e6bae2f1b22c6bd1c7410299d578f
Author: Nas Chung <nas.chung@chipsnmedia.com>

media: chips-media: wave6: Add Wave6 m2m decoder

This commit adds the V4L2 stateful m2m decoder driver for the Chips&Media
Wave6 video codec IP (supporting H.264 and HEVC) and registers the decoder
video device during core probe.

> diff --git a/drivers/media/platform/chips-media/wave6/wave6-vpu-core.c b/=
drivers/media/platform/chips-media/wave6/wave6-vpu-core.c
> index 31b1174d515d3..d9d98ec1da3fb 100644
> --- a/drivers/media/platform/chips-media/wave6/wave6-vpu-core.c
> +++ b/drivers/media/platform/chips-media/wave6/wave6-vpu-core.c

[ ... ]

> @@ -265,6 +270,22 @@ static int wave6_vpu_core_probe(struct platform_devi=
ce *pdev)
>  	if (ret)
>  		return ret;
> =20
> +	if (core->res->codec_types & WAVE6_IS_DEC) {
> +		ret =3D wave6_vpu_dec_register_device(core);
> +		if (ret) {
> +			dev_err(&pdev->dev,
> +				"failed to register video_dev_dec: %d\n", ret);
> +			return ret;
> +		}
> +
> +		ret =3D devm_add_action_or_reset(&pdev->dev, wave6_vpu_core_unregister=
_dec, core);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Now that decoder instances are reachable on a core, can wave6_vpu_core_irq()
silently drop co-pending completion interrupts when W6_INT_BIT_REQ_WORK_BUF
is also set?

drivers/media/platform/chips-media/wave6/wave6-vpu-core.c:wave6_vpu_core_ir=
q() {
	vpu_write_reg(core, W6_VPU_VINT_REASON_CLEAR, irq_info.status);
	vpu_write_reg(core, W6_VPU_VINT_CLEAR, VINT_CLEAR);

	if (irq_info.status & BIT(W6_INT_BIT_REQ_WORK_BUF)) {
		wave6_vpu_require_work_buffer(core->vpu, core->reg_base);

		return IRQ_HANDLED;
	}
}

Because all set bits in irq_info.status are cleared in hardware before the
early return, a W6_INT_BIT_DEC_PIC or W6_INT_BIT_INIT_SEQ from another
in-flight instance on the same core is lost if it coalesces with
W6_INT_BIT_REQ_WORK_BUF, causing that instance to stall until the 6-second
timeout aborts the session.  Masking off BIT(W6_INT_BIT_REQ_WORK_BUF) and
continuing to queue any remaining status bits to core->irq_fifo would avoid
dropping co-pending interrupts.

[Severity: High]
Can concurrent W6_INT_BIT_REQ_WORK_BUF interrupts across multiple Wave6
cores race on vpu->work_buffers_avail in wave6_vpu_require_work_buffer()?

drivers/media/platform/chips-media/wave6/wave6-vpu.c:wave6_vpu_require_work=
_buffer() {
	if (WARN_ON(vpu->work_buffers_avail =3D=3D 0))
		goto exit;

	vpu->work_buffers_avail--;
	vb =3D &vpu->work_buffers[vpu->work_buffers_avail];

	wave6_vdi_writel(core_base, W6_CMD_SET_WORK_BUF_ADDR, vb->daddr);
}

Up to four VPU cores share one parent struct wave6_vpu_device, each with its
own IRQ line invoking wave6_vpu_require_work_buffer() in hardirq context
with no lock or atomic operation.  Two cores racing here can assign the same
DMA work buffer to both cores, or double-decrement from 1 to 0xffffffff and
read out of bounds from vpu->work_buffers[] in hardirq context.

[Severity: High]
Is vpu->work_buffers_avail also unsynchronized between hardirq decrements in
wave6_vpu_require_work_buffer() and resets in wave6_vpu_init_work_buf()?

wave6_vpu_init_work_buf() resets vpu->work_buffers_avail under vpu->lock
with interrupts enabled while wave6_vpu_core_irq() decrements and indexes
vpu->work_buffers[] directly in hardirq without a spinlock.  Protecting
vpu->work_buffers_avail with a raw_spinlock or spin_lock_irqsave() would
serialize both multi-core hardirqs and work-buffer initialization.

> diff --git a/drivers/media/platform/chips-media/wave6/wave6-vpu-dec.c b/d=
rivers/media/platform/chips-media/wave6/wave6-vpu-dec.c
> new file mode 100644
> index 0000000000000..87372bce47496
> --- /dev/null
> +++ b/drivers/media/platform/chips-media/wave6/wave6-vpu-dec.c
> @@ -0,0 +1,1935 @@

[ ... ]

> +static const struct vpu_format *wave6_find_vpu_fmt(unsigned int v4l2_pix=
_fmt,
> +						   enum vpu_fmt_type type)
> +{
> +	for (int i =3D 0; i < ARRAY_SIZE(wave6_vpu_dec_fmt_list[type]); i++) {
> +		if (wave6_vpu_dec_fmt_list[type][i].v4l2_pix_fmt =3D=3D v4l2_pix_fmt)
> +			return &wave6_vpu_dec_fmt_list[type][i];
> +	}
> +
> +	return NULL;
> +}

[Severity: Medium]
Can wave6_find_vpu_fmt() match the zero-initialized unused entries in
wave6_vpu_dec_fmt_list[VPU_FMT_TYPE_CODEC] when userspace passes
pixelformat =3D=3D 0?

VPU_FMT_TYPE_CODEC only populates 2 of the 6 slots, leaving slots 2..5 zero=
ed.
Calling VIDIOC_S_FMT(OUTPUT) with pixelformat =3D=3D 0 commits a 0x0, 0-pla=
ne
format into inst->src_fmt and inst->dst_fmt, which then triggers WARN_ON()
splats in vb2_core_reqbufs() and inverted clamp() bounds in
wave6_vpu_dec_try_fmt_cap() and wave6_vpu_dec_s_selection().  Rejecting
!v4l2_pix_fmt before the loop (matching wave6_find_vpu_fmt_by_idx()) avoids
this.

[ ... ]

> +static void wave6_vpu_dec_destroy_instance(struct vpu_instance *inst)
> +{
> +	u32 fail_res =3D 0;
> +	int ret;
> +
> +	wave6_vpu_disable_instance(inst);
> +
> +	ret =3D wave6_vpu_dec_close(inst, &fail_res);
> +	if (ret) {
> +		dev_err(inst->dev->dev, "failed destroy instance: %d (%d)\n",
> +			ret, fail_res);
> +	}
> +
> +	scoped_guard(spinlock, &inst->dev->inst_lock)
> +		list_del_init(&inst->list);
> +	wave6_vpu_dec_release_fb(inst);
> +	wave6_vpu_set_instance_state(inst, VPU_INST_STATE_NONE);
> +
> +	pm_runtime_put_sync(inst->dev->dev);
> +	wave6_vpu_core_deactivate(inst->dev);
> +}

[Severity: Medium]
When wave6_vpu_dec_queue_setup() calls wave6_vpu_dec_destroy_instance() in
VPU_INST_STATE_SEEK and the file handle is later reused, does stale state
remain on inst?

wave6_vpu_dec_destroy_instance() does not reset inst->fbc_buf_registered,
inst->crop, inst->scaler_info, inst->irq_done, or vpu_buf->consumed/used on
still-queued capture buffers.  After restarting output streaming on the same
fd, inst->fbc_buf_registered =3D=3D true breaks early drain in
wave6_vpu_dec_prepare_decode(), and already-queued capture buffers with
consumed =3D=3D true are skipped by wave6_vpu_dec_handle_dst_buffer().  Cal=
ling
wave6_vpu_dec_destroy_instance() inside queue_setup() also tears down a seek
instance on VIDIOC_CREATE_BUFS or before buffer allocation succeeds.

[ ... ]

> +static void wave6_handle_bitstream_buffer(struct vpu_instance *inst,
> +					  bool stream_end)
> +{
> +	struct vb2_v4l2_buffer *src_buf =3D NULL;
> +	u32 src_size =3D 0;
> +	int ret;
> +
> +	if (!stream_end)
> +		src_buf =3D v4l2_m2m_next_src_buf(inst->v4l2_fh.m2m_ctx);
> +	if (src_buf) {
> +		struct vpu_buffer *vpu_buf =3D wave6_to_vpu_buf(src_buf);
> +		dma_addr_t rd_ptr =3D wave6_get_dma_addr(src_buf, 0);
> +
> +		if (vpu_buf->consumed) {
> +			dev_dbg(inst->dev->dev, "%s: Already consumed buffer\n",
> +				__func__);
> +			return;
> +		}
> +
> +		vpu_buf->consumed =3D true;
> +		wave6_vpu_dec_set_rd_ptr(inst, rd_ptr, true);
> +
> +		src_size =3D vb2_get_plane_payload(&src_buf->vb2_buf, 0) -
> +			   src_buf->planes[0].data_offset;
> +	}
> +
> +	if (!src_size) {
> +		dma_addr_t rd =3D 0, wr =3D 0;
> +
> +		wave6_vpu_dec_get_bitstream_buffer(inst, &rd, &wr);
> +		wave6_vpu_dec_set_rd_ptr(inst, wr, true);
> +	}
> +
> +	ret =3D wave6_vpu_dec_update_bitstream_buffer(inst, src_size);

[Severity: Medium]
Can a zero-payload DMABUF output buffer trigger a spurious end-of-stream
drain here even when stream_end is false?

If userspace queues a V4L2_MEMORY_DMABUF output buffer with length =3D=3D 0=
 and
bytesused =3D=3D 0, vb2_fill_vb2_v4l2_buffer() leaves bytesused =3D=3D 0 wh=
ile
__prepare_dmabuf() fills length from dbuf->size, and
wave6_vpu_dec_buf_prepare() skips output validation.  src_size then evaluat=
es
to 0 and wave6_vpu_dec_update_bitstream_buffer(inst, 0) sets
p_dec_info->stream_end =3D true, causing the firmware to report stream_end =
and
prematurely mark the m2m context stopped with V4L2_BUF_FLAG_LAST.

[ ... ]

> +	v4l2_m2m_for_each_dst_buf(inst->v4l2_fh.m2m_ctx, v4l2_m2m_buf) {
> +		dst_buf =3D &v4l2_m2m_buf->vb;
> +		vpu_buf =3D wave6_to_vpu_buf(dst_buf);
> +
> +		if (vpu_buf->consumed)
> +			continue;
> +
> +		if (consumed_num >=3D WAVE6_MAX_FBS)
> +			break;

[Severity: High]
Is cap_q_ctx.rdy_queue traversed safely across the driver without holding
cap_q_ctx.rdy_spinlock?

v4l2_m2m_for_each_dst_buf() walks m2m_ctx->cap_q_ctx.rdy_queue unlocked,
while v4l2_m2m_buf_queue() (from VIDIOC_QBUF) and
v4l2_m2m_dst_buf_remove*() (from wave6_vpu_core_irq_thread() and
wave6_vpu_device_run_timeout()) mutate it under cap_q_ctx.rdy_spinlock
without a common mutex:

CPU0 (VIDIOC_DECODER_CMD)          CPU1 (wave6_vpu_core_irq_thread)
wave6_vpu_dec_cmd_start()
  v4l2_m2m_for_each_dst_buf()
                                   wave6_handle_last_frame()
                                     v4l2_m2m_dst_buf_remove()
                                       list_del(&b->list)  /* LIST_POISON1 =
*/
    b =3D list_next_entry(b, list)   <-- dereferences LIST_POISON1

The same unlocked traversal occurs in wave6_vpu_dec_handle_dst_buffer()
(which sleeps inside the loop), wave6_get_dst_buf_by_addr(), and
wave6_vpu_check_fb_available(), racing with concurrent QBUF and removals and
risking LIST_POISON1 crashes on weakly-ordered ARM64.

[ ... ]

> +		ret =3D wave6_vpu_dec_register_display_buffer(inst, disp_buffer);
> +		if (ret) {
> +			dev_err(inst->dev->dev, "fail register display buffer %d", ret);
> +			break;
> +		}
> +
> +		vpu_buf->consumed =3D true;
> +		consumed_num++;
> +	}
> +
> +	if (!inst->fbc_buf_registered) {
> +		ret =3D wave6_vpu_dec_register_frame_buffer(inst);
> +		if (ret)
> +			dev_err(inst->dev->dev, "register frame buffer fail %d\n", ret);
> +		else
> +			inst->fbc_buf_registered =3D true;
> +	}

[Severity: Medium]
Does re-queuing displayed capture buffers exhaust p_dec_info->disp_buf[]
after 31 frames?

Each VIDIOC_QBUF clears vpu_buf->consumed so wave6_vpu_dec_handle_dst_buffe=
r()
calls wave6_vpu_dec_register_display_buffer() -> wave6_dec_set_display_buff=
er(),
which inserts into the first empty slot without checking for duplicates, and
wave6_vpu_dec_get_output_info() never removes displayed buffers returned via
W6_RET_DEC_DISP_IDC.  Once all 31 WAVE6_MAX_FBS slots fill with duplicates,
new capture buffers cannot be tracked and wave6_dec_get_display_buffer()
returns -1, leaving output metadata unpopulated.

[Severity: Medium]
Should wave6_vpu_dec_handle_dst_buffer() propagate errors from
wave6_vpu_dec_register_display_buffer() and
wave6_vpu_dec_register_frame_buffer()?

Because this helper returns void, wave6_vpu_dec_prepare_decode() always
returns 0 and wave6_vpu_device_run() proceeds to arm inst->task_timer and
issue W6_CMD_DEC_PIC even when FBC reference or display buffer registration
failed.

[ ... ]

> +static void wave6_vpu_dec_handle_source_change(struct vpu_instance *inst)
> +{
> +	static const struct v4l2_event vpu_event_src_ch =3D {
> +		.type =3D V4L2_EVENT_SOURCE_CHANGE,
> +		.u.src_change.changes =3D V4L2_EVENT_SRC_CH_RESOLUTION,
> +	};
> +	struct dec_seq_info *info =3D &inst->codec_info->dec_info.seq_info;
> +
> +	dev_dbg(inst->dev->dev, "pic size %dx%d profile %d, min_fb_cnt : %d | m=
in_disp_cnt : %d\n",
> +		info->pic_width, info->pic_height,
> +		info->profile, info->min_frame_buffer_count, info->frame_buf_delay);
> +
> +	wave6_vpu_dec_retry_one_frame(inst);
> +	wave6_vpu_dec_reset_frame_buffer_info(inst);
> +	inst->fbc_buf_registered =3D false;
> +
> +	wave6_vpu_set_instance_state(inst, VPU_INST_STATE_INIT_SEQ);
> +
> +	inst->scaler_info.enable =3D false;
> +	inst->crop.left =3D info->pic_crop_rect.left;
> +	inst->crop.top =3D info->pic_crop_rect.top;
> +	inst->crop.width =3D info->pic_crop_rect.right - inst->crop.left;
> +	inst->crop.height =3D info->pic_crop_rect.bottom - inst->crop.top;
> +
> +	wave6_update_v4l2_ctrls(inst, info);
> +	wave6_update_color_info(inst, info);
> +	wave6_update_pix_fmt(&inst->src_fmt, info->pic_width, info->pic_height);
> +	wave6_update_pix_fmt_cap(&inst->dst_fmt,
> +				 info->pic_width, info->pic_height,
> +				 true);
> +
> +	v4l2_event_queue_fh(&inst->v4l2_fh, &vpu_event_src_ch);
> +}

[Severity: High]
Can queuing V4L2_EVENT_SOURCE_CHANGE here before callers complete
last-frame and streaming-state teardown race with userspace ioctls?

wave6_vpu_dec_handle_source_change() runs without core->dev_lock or
inst->lock and wakes userspace before wave6_vpu_dec_seek_header() clears
ignore_cap_streaming/dst_buffered or calls wave6_handle_last_frame(), and
before wave6_vpu_dec_finish_decode() calls wave6_handle_last_frame():

CPU0 (wave6_vpu_dec_seek_header)   CPU1 (userspace)
wave6_vpu_dec_handle_source_change()
  v4l2_event_queue_fh(SRC_CH)
                                   poll() wakes on EPOLLPRI
                                   REQBUFS + QBUF + STREAMON(CAPTURE)
if (vb2_is_streaming(dst_vq))
  wave6_handle_last_frame()        <-- marks newly queued buffer LAST

In wave6_vpu_dec_finish_decode(), a racing V4L2_DEC_CMD_START can likewise
resume decoding before wave6_handle_last_frame() runs and injects a spurious
V4L2_BUF_FLAG_LAST.  Updating formats and state before setting
VPU_INST_STATE_INIT_SEQ, and queuing V4L2_EVENT_SOURCE_CHANGE only after
wave6_handle_last_frame(), would close this window.

[Severity: High]
Can setting inst->state to VPU_INST_STATE_INIT_SEQ before updating
inst->src_fmt and inst->dst_fmt cause VPU hardware DMA writes past
undersized FBC, auxiliary, and capture buffers?

seq_info already holds the new larger resolution when
wave6_vpu_dec_handle_source_change() publishes VPU_INST_STATE_INIT_SEQ
without locking, and wave6_update_v4l2_ctrls() widens the window before
src_fmt and dst_fmt are updated:

CPU0 (irq_thread / job_work)       CPU1 (V4L2_DEC_CMD_START)
wave6_vpu_dec_handle_source_change()
  set state =3D INIT_SEQ
  wave6_update_v4l2_ctrls()
                                   wave6_vpu_dec_cmd_start()
                                     sees state =3D=3D INIT_SEQ
                                     validates dst bufs vs old dst_fmt
                                     wave6_vpu_dec_prepare_fb()
                                       allocs FBC/aux vs old src_fmt
                                       set state =3D PIC_RUN
  update src_fmt, dst_fmt (larger)
wave6_vpu_finish_job()             <-- schedules decode with undersized bufs

When the next job runs, wave6_vpu_dec_register_frame_buffer() and
wave6_vpu_dec_register_display_buffer() program the larger seq_info
dimensions with the smaller allocated FBC/aux and capture buffers, allowing
DMA out-of-bounds writes into adjacent memory.

[ ... ]

> +static void wave6_vpu_dec_finish_decode(struct vpu_instance *inst, bool =
error)
> +{
> +	struct dec_output_info info;
> +	int ret;
> +
> +	memset(&info, 0, sizeof(info));
> +
> +	ret =3D wave6_vpu_dec_get_output_info(inst, &info);
> +	if (ret)
> +		goto finish_decode;
> +
> +	dev_dbg(inst->dev->dev, "dec %d dis %d noti_flag %d stream_end %d\n",
> +		info.frame_decoded, info.frame_display,
> +		info.notification_flags, info.stream_end);
> +
> +	if (info.notification_flags & DEC_NOTI_FLAG_NO_FB) {
> +		wave6_vpu_dec_retry_one_frame(inst);
> +		goto finish_decode;
> +	}

[Severity: High]
Can wave6_vpu_dec_finish_decode() race with wave6_vpu_device_run_timeout()
to remove and complete the same vb2 buffers twice?

wave6_vpu_dec_finish_decode() neither cancels inst->task_timer on entry nor
shares a lock with wave6_vpu_device_run_timeout(), and wave6_vpu_finish_job=
()
only calls non-synchronous cancel_delayed_work() at the end:

CPU0 (task_timer workqueue)        CPU1 (wave6_vpu_core_irq_thread)
                                   wave6_handle_decoded_frame()
                                     src_buf =3D v4l2_m2m_next_src_buf()
wave6_vpu_device_run_timeout()
  v4l2_m2m_src_buf_remove()
  v4l2_m2m_buf_done(src_buf, ERR)
                                     v4l2_m2m_src_buf_remove_by_buf()
                                       <-- double list_del (LIST_POISON)
                                     v4l2_m2m_buf_done(src_buf, state)

The same double removal and double v4l2_m2m_buf_done() occur for dst_buf,
and both paths call v4l2_m2m_job_finish(), which can also prematurely finish
a subsequent job or race against VIDIOC_STREAMOFF.

[Severity: Medium]
When wave6_vpu_dec_get_output_info() fails, does jumping directly to
finish_decode leave the consumed head output buffer queued and keep
rescheduling decoding with stale stream pointers?

Unlike wave6_vpu_dec_start_decode(), this error path neither removes and
completes src_buf with VB2_BUF_STATE_ERROR, nor calls vb2_queue_error(), nor
transitions inst->state to VPU_INST_STATE_ERROR.  The next scheduled job
then sees vpu_buf->consumed =3D=3D true in wave6_handle_bitstream_buffer(),
returns early, and re-issues W6_CMD_DEC_PIC with stale pointers.

[Severity: Medium]
Does DEC_NOTI_FLAG_NO_FB cause an immediate infinite job-rescheduling loop
between m2m_dev->job_work and wave6_vpu_core_irq_thread()?

wave6_vpu_job_ready() checks wave6_vpu_check_fb_available(), which returns
true whenever any queued capture buffer has !vpu_buf->used.  Because
wave6_vpu_dec_handle_dst_buffer() only sets vpu_buf->consumed (not used) and
DEC_NOTI_FLAG_NO_FB jumps straight to wave6_vpu_finish_job(),
v4l2_m2m_job_finish() immediately reschedules the identical W6_CMD_DEC_PIC
job in a tight loop until userspace queues more buffers or stops streaming.

[ ... ]

> +	if (inst->state >=3D VPU_INST_STATE_INIT_SEQ) {
> +		width =3D inst->dst_fmt.width;
> +		height =3D inst->dst_fmt.height;
> +	}

[Severity: Low]
Does inst->state >=3D VPU_INST_STATE_INIT_SEQ erroneously lock capture
dimensions when output streaming was stopped while still in
VPU_INST_STATE_OPEN?

VPU_INST_STATE_SEEK has a higher enum value than VPU_INST_STATE_INIT_SEQ, so
stopping output streaming before any sequence header is parsed causes
wave6_vpu_dec_try_fmt_cap() to refuse width and height adjustments.

[Severity: Medium]
Because enum vpu_instance_state places VPU_INST_STATE_SEEK (4) after
VPU_INST_STATE_INIT_SEQ (2), should wave6_vpu_dec_try_fmt_cap() check the
effective pre-seek state (inst->state_in_seek) or explicit states instead of
a numeric >=3D comparison?

Entering VPU_INST_STATE_SEEK from VPU_INST_STATE_OPEN makes
inst->state >=3D VPU_INST_STATE_INIT_SEQ true even though no sequence info =
has
been obtained, preventing VIDIOC_TRY_FMT and VIDIOC_S_FMT on capture from
updating dimensions.

[ ... ]

> +	wave6_update_pix_fmt(pix_mp, width, height);
> +	pix_mp->colorspace =3D inst->colorspace;
> +	pix_mp->ycbcr_enc =3D inst->ycbcr_enc;
> +	pix_mp->quantization =3D inst->quantization;
> +	pix_mp->xfer_func =3D inst->xfer_func;
> +
> +	return 0;
> +}
> +
> +static int wave6_vpu_dec_s_fmt_out(struct file *file, void *fh, struct v=
4l2_format *f)
> +{
> +	struct vpu_instance *inst =3D wave6_file_to_vpu_inst(file);
> +	struct v4l2_pix_format_mplane in_pix_mp =3D f->fmt.pix_mp;
> +	struct v4l2_pix_format_mplane *pix_mp =3D &f->fmt.pix_mp;
> +	struct vb2_queue *q;
> +	int ret;
> +
> +	dev_dbg(inst->dev->dev, "%s: 4cc %d w %d h %d plane %d colorspace %d\n",
> +		__func__, pix_mp->pixelformat, pix_mp->width, pix_mp->height,
> +		pix_mp->num_planes, pix_mp->colorspace);
> +
> +	q =3D v4l2_m2m_get_vq(inst->v4l2_fh.m2m_ctx, f->type);
> +	if (vb2_is_busy(q))
> +		return -EBUSY;
> +
> +	ret =3D wave6_vpu_dec_try_fmt_out(file, fh, f);
> +	if (ret)
> +		return ret;
> +
> +	pix_mp->colorspace =3D in_pix_mp.colorspace;
> +	pix_mp->ycbcr_enc =3D in_pix_mp.ycbcr_enc;
> +	pix_mp->quantization =3D in_pix_mp.quantization;
> +	pix_mp->xfer_func =3D in_pix_mp.xfer_func;

[Severity: Medium]
Why do wave6_vpu_dec_try_fmt_out() and wave6_vpu_dec_s_fmt_out() disagree on
output colorspace fields?

wave6_vpu_dec_try_fmt_out() overwrites the caller's colorspace, ycbcr_enc,
quantization, and xfer_func with inst->*, whereas wave6_vpu_dec_s_fmt_out()
restores and stores the unvalidated caller values verbatim.  This breaks
TRY_FMT/S_FMT equivalence required by V4L2 and allows invalid enum values to
be stored and echoed back by G_FMT on both queues.

[Severity: Medium]
Should wave6_vpu_dec_s_fmt_out() also check vb2_is_busy() on the capture
queue before updating inst->dst_fmt?

Calling VIDIOC_S_FMT(OUTPUT) while capture buffers are already allocated or
streaming overwrites inst->dst_fmt dimensions and sizeimage without
reallocating those buffers, causing G_FMT(CAPTURE) to misreport the active
format and wave6_vpu_dec_buf_prepare() to reject valid capture buffers on
future QBUF calls.

[ ... ]

> +	wave6_update_pix_fmt_cap(&inst->dst_fmt,
> +				 pix_mp->width, pix_mp->height,
> +				 true);

[Severity: Medium]
If the capture queue already has buffers allocated at a smaller resolution,
can this unconditional wave6_update_pix_fmt_cap() leave inst->dst_fmt larger
than the allocated capture buffers?

wave6_vpu_dec_handle_dst_buffer() computes luma_size and chroma_size plane
offsets from inst->dst_fmt, so mutating inst->dst_fmt while capture is busy
breaks vb2 queue invariants and produces out-of-bounds plane offsets for
already-queued capture buffers.

[ ... ]

> +	case V4L2_SEL_TGT_CROP:
> +	case V4L2_SEL_TGT_CROP_DEFAULT:
> +	case V4L2_SEL_TGT_CROP_BOUNDS:
> +	case V4L2_SEL_TGT_COMPOSE_DEFAULT:
> +		s->r.left =3D 0;
> +		s->r.top =3D 0;
> +		s->r.width =3D inst->src_fmt.width;
> +		s->r.height =3D inst->src_fmt.height;
> +		if (inst->crop.width && inst->crop.height)
> +			s->r =3D inst->crop;
> +		break;

[Severity: Medium]
Should V4L2_SEL_TGT_CROP_BOUNDS return the coded resolution (src_fmt) rather
than the visible crop rectangle (inst->crop)?

Per the V4L2 stateful decoder specification, V4L2_SEL_TGT_CROP_BOUNDS on
capture must report the coded frame size; sharing this branch overwrites it
with inst->crop whenever a stream has non-zero cropping (such as 1920x1080
coded as 1920x1088).

[ ... ]

> +	if (!(s->flags & (V4L2_SEL_FLAG_GE | V4L2_SEL_FLAG_LE)))
> +		s->flags |=3D V4L2_SEL_FLAG_LE;
> +
> +	scale_width =3D clamp(s->r.width, W6_MIN_DEC_PIC_WIDTH,
> +			    inst->src_fmt.width);
> +	scale_height =3D clamp(s->r.height, W6_MIN_DEC_PIC_HEIGHT,
> +			     inst->src_fmt.height);
> +	if (s->flags & V4L2_SEL_FLAG_GE) {
> +		scale_width =3D round_up(scale_width, step);
> +		scale_height =3D round_up(scale_height, step);
> +	}
> +	if (s->flags & V4L2_SEL_FLAG_LE) {
> +		scale_width =3D round_down(scale_width, step);
> +		scale_height =3D round_down(scale_height, step);
> +	}
> +
> +	inst->scaler_info.enable =3D scale_width < inst->src_fmt.width ||
> +				   scale_height < inst->src_fmt.height;

[Severity: High]
Can wave6_vpu_dec_s_selection() program scaler dimensions larger than the
source frame and capture buffer when V4L2_SEL_FLAG_GE is set?

round_up(..., 4) runs after clamp(), so for a 640x362 frame with
V4L2_SEL_FLAG_GE and a 320x362 request, scale_height rounds up to 364 while
scale_width < 640 enables the scaler, programming 364 lines into
W6_CMD_DEC_SET_DISP_SCL_PIC_SIZE for a 362-line capture buffer.  In additio=
n,
s_selection() clamps against src_fmt instead of dst_fmt,
wave6_vpu_dec_s_fmt_cap() never clears inst->scaler_info.enable, and
s_selection() mutates s->flags instead of returning -ERANGE when GE/LE or
minimum-scale constraints cannot be met.

[Severity: Medium]
Can wave6_vpu_dec_s_selection() race with
wave6_vpu_dec_register_display_buffer() on inst->scaler_info during
streaming?

s_selection() does not check vb2_is_busy() on the capture queue and writes
inst->scaler_info.enable =3D true before setting width and height, while
wave6_vpu_dec_register_display_buffer() runs on job_work without
core->dev_lock and reads all three fields directly into
W6_CMD_DEC_SET_DISP_SCL_PARAM and W6_CMD_DEC_SET_DISP_SCL_PIC_SIZE.

[ ... ]

> +		inst->drain =3D true;
> +	}
> +
> +	v4l2_m2m_set_src_buffered(m2m_ctx, true);
> +	v4l2_m2m_try_schedule(m2m_ctx);
> +
> +	return 0;
> +}

[Severity: Medium]
Can calling v4l2_m2m_set_src_buffered() and v4l2_m2m_clear_state() outside
inst->lock race with wave6_vpu_dec_finish_drain() in the IRQ thread?

CPU0 (wave6_vpu_dec_cmd_stop)      CPU1 (wave6_vpu_dec_finish_drain)
lock(&inst->lock)
  inst->drain =3D true
unlock(&inst->lock)
                                   v4l2_m2m_set_src_buffered(ctx, false)
                                   lock(&inst->lock)
                                     v4l2_m2m_mark_stopped(ctx)
                                     inst->drain =3D false
                                   unlock(&inst->lock)
v4l2_m2m_set_src_buffered(ctx, true)  <-- stuck true after drain

On a subsequent V4L2_DEC_CMD_START, out_q_ctx.buffered remaining true causes
an empty stream-end decode and spurious V4L2_BUF_FLAG_LAST.  Similarly,
wave6_vpu_dec_cmd_start() calls v4l2_m2m_clear_state() after dropping
inst->lock, racing with v4l2_m2m_mark_stopped() and wave6_handle_last_frame=
().

[Severity: High]
Does draining via V4L2_DEC_CMD_STOP deadlock when all queued capture buffers
hold decoded frames awaiting display (vpu_buf->used =3D=3D true)?

Once drain_src_buf_num reaches 0, wave6_vpu_dec_prepare_decode() sets
stream_end =3D true and skips wave6_vpu_dec_handle_dst_buffer() because
flushing the DPB needs no new unused capture buffers.  However,
wave6_vpu_job_ready() unconditionally calls wave6_vpu_check_fb_available(),
which returns false unless a queued capture buffer has !vpu_buf->used, so
W6_CMD_DEC_PIC with stream_end is never scheduled and userspace blocks
forever waiting for the remaining frames and V4L2_BUF_FLAG_LAST.

[ ... ]

> +static int wave6_vpu_dec_create_instance(struct vpu_instance *inst)
> +{
> +	struct dec_open_param open_param;
> +	int ret;
> +
> +	memset(&open_param, 0, sizeof(struct dec_open_param));
> +
> +	wave6_vpu_core_activate(inst->dev);
> +	ret =3D pm_runtime_resume_and_get(inst->dev->dev);
> +	if (ret) {
> +		dev_err(inst->dev->dev, "runtime_resume failed %d\n", ret);
> +		goto error_deactivate;
> +	}
> +
> +	inst->std =3D wave6_to_codec_std(inst->type, inst->src_fmt.pixelformat);
> +	if (inst->std =3D=3D STD_UNKNOWN) {
> +		dev_err(inst->dev->dev, "unsupported pixelformat: %.4s\n",
> +			(char *)&inst->src_fmt.pixelformat);
> +		ret =3D -EINVAL;
> +		goto error_pm;
> +	}
> +
> +	wave6_set_dec_openparam(&open_param, inst);
> +
> +	ret =3D wave6_vpu_dec_open(inst, &open_param);

[Severity: High]
Can wave6_vpu_dec_open() read unclocked MMIO registers if the core device
was already runtime-resumed while active_count was 0?

drivers/media/platform/chips-media/wave6/wave6-vpu-core.c:wave6_vpu_core_ru=
ntime_resume() {
	if (atomic_read(&core->active_count)) {
		ret =3D wave6_vpu_get(core->vpu, core->reg_base);
		if (ret)
			return ret;

		core->vpu_held =3D true;
	}
}

If userspace writes "on" to the core device's power/control sysfs attribute
before any stream starts, wave6_vpu_core_runtime_resume() skips
wave6_vpu_get() and transitions core->dev to RPM_ACTIVE with parent VPU
clocks off and firmware unbooted.  pm_runtime_resume_and_get() here then
returns 0 without invoking wave6_vpu_core_runtime_resume(), and
wave6_vpu_dec_open() -> wave6_vpu_is_init() reads W6_VPU_VCPU_CUR_PC while
unclocked, causing an external abort/bus hang or permanent -ENODEV.

[ ... ]

> +static int wave6_vpu_dec_seek_header(struct vpu_instance *inst)
> +{
> +	struct dec_seq_info seq_info;
> +	int ret;
> +
> +	memset(&seq_info, 0, sizeof(struct dec_seq_info));
> +
> +	ret =3D wave6_vpu_dec_issue_seq_init(inst);
> +	if (ret) {
> +		dev_err(inst->dev->dev, "failed wave6_vpu_dec_issue_seq_init %d\n", re=
t);
> +		return ret;
> +	}
> +
> +	ret =3D wave6_vpu_wait_interrupt(inst, W6_VPU_TIMEOUT_MS);

[Severity: Medium]
Should reinit_completion(&inst->irq_done) be called before
wave6_vpu_dec_issue_seq_init() rather than after wait_for_completion_timeou=
t()
in wave6_vpu_wait_interrupt()?

If an earlier W6_CMD_INIT_SEQ times out and a late W6_INT_BIT_INIT_SEQ
interrupt signals inst->irq_done, recovering via output STREAMOFF/STREAMON
re-enters wave6_vpu_dec_seek_header() with irq_done already completed, so
wave6_vpu_wait_interrupt() returns 0 immediately before firmware finishes t=
he
new command.

[ ... ]

> +	if (inst->state < VPU_INST_STATE_PIC_RUN) {
> +		if (inst->state =3D=3D VPU_INST_STATE_OPEN &&
> +		    wave6_vpu_dec_seek_header(inst)) {
> +			vb2_queue_error(v4l2_m2m_get_src_vq(inst->v4l2_fh.m2m_ctx));
> +			vb2_queue_error(v4l2_m2m_get_dst_vq(inst->v4l2_fh.m2m_ctx));
> +		}
> +
> +		return -EAGAIN;
> +	}

[Severity: High]
Does a failure in wave6_vpu_dec_seek_header() (such as an unsupported 10-bit
stream or corrupt SPS) trigger an infinite job-rescheduling loop on
m2m_dev->job_work?

vb2_queue_error() only sets q->error without clearing q->streaming or
removing src_buf, inst->state remains VPU_INST_STATE_OPEN (which
wave6_vpu_valid_instance_transition() does not even allow to transition to
VPU_INST_STATE_ERROR), and wave6_vpu_job_ready() unconditionally returns 1
in VPU_INST_STATE_OPEN.  Returning -EAGAIN calls v4l2_m2m_job_finish(),
which immediately re-schedules the same failing W6_CMD_INIT_SEQ forever,
flooding dmesg and starving other instances on the core.  Similarly,
wave6_vpu_device_run_timeout() calls v4l2_m2m_job_finish() without setting
VPU_INST_STATE_ERROR.

[ ... ]

> +		if (inst->state =3D=3D VPU_INST_STATE_SEEK)
> +			wave6_vpu_set_instance_state(inst, inst->state_in_seek);
> +	} else {
> +		fmt =3D &inst->dst_fmt;
> +		if (inst->state =3D=3D VPU_INST_STATE_INIT_SEQ) {
> +			ret =3D wave6_vpu_dec_prepare_fb(inst);
> +			if (ret)
> +				goto exit;
> +		}
> +	}

[Severity: Medium]
If output streaming is stopped while in VPU_INST_STATE_INIT_SEQ, followed by
STREAMON(CAPTURE) and then STREAMON(OUTPUT), does wave6_vpu_dec_prepare_fb()
get skipped permanently?

STREAMOFF(OUTPUT) moves inst->state to VPU_INST_STATE_SEEK with
state_in_seek =3D VPU_INST_STATE_INIT_SEQ, so STREAMON(CAPTURE) skips
wave6_vpu_dec_prepare_fb(), and STREAMON(OUTPUT) restores
VPU_INST_STATE_INIT_SEQ without checking if capture is already streaming.
Both queues then remain stuck in VPU_INST_STATE_INIT_SEQ where
wave6_vpu_job_ready() returns 0 forever.

[Severity: Critical]
Can undersized capture buffers bypass wave6_vpu_dec_buf_prepare() and cause
the VPU to DMA-write past the end of allocated capture buffers?

If userspace queues small capture buffers (for example 64x64) before
STREAMON(CAPTURE) or pre-prepares them via VIDIOC_PREPARE_BUF, vb2 marks
vb->prepared =3D 1 and skips buf_prepare() when inst->dst_fmt later grows up
to 4096x4096 via S_FMT(OUTPUT) or wave6_vpu_dec_handle_source_change().
Unlike wave6_vpu_dec_cmd_start(), wave6_vpu_dec_start_streaming() transitio=
ns
to VPU_INST_STATE_PIC_RUN without checking vb2_plane_size() against
inst->dst_fmt.plane_fmt[i].sizeimage, so wave6_vpu_dec_handle_dst_buffer()
programs out-of-bounds plane offsets into hardware and corrupts adjacent
memory.  Validating plane sizes in wave6_vpu_dec_start_streaming() and
wave6_vpu_dec_handle_dst_buffer() would prevent the overflow.

[ ... ]

> +	if (V4L2_TYPE_IS_OUTPUT(q->type)) {
> +		inst->queued_src_buf_num =3D 0;
> +		inst->processed_buf_num =3D 0;
> +		inst->error_buf_num =3D 0;
> +		inst->state_in_seek =3D inst->state;
> +		wave6_vpu_dec_cancel_drain(inst);
> +		wave6_vpu_set_instance_state(inst, VPU_INST_STATE_SEEK);
> +		inst->sequence =3D 0;
> +	} else {

[Severity: High]
Does seeking after a completed drain via STREAMOFF(OUTPUT) followed by
STREAMON(OUTPUT) leave the decoder permanently stalled?

wave6_vpu_dec_finish_drain() sets m2m_ctx->has_stopped and marks the last
buffer, but output stop_streaming() and start_streaming() never call
v4l2_m2m_clear_state(m2m_ctx), vb2_clear_last_buffer_dequeued(), or clear
inst->next_dst_buf_last.  __v4l2_m2m_try_queue() then sees
m2m_ctx->has_stopped =3D=3D true and refuses to schedule any new jobs.

[ ... ]

> +static int wave6_vpu_dec_release(struct file *filp)
> +{
> +	struct vpu_instance *inst =3D wave6_file_to_vpu_inst(filp);
> +
> +	v4l2_m2m_ctx_release(inst->v4l2_fh.m2m_ctx);
> +
> +	if (inst->state !=3D VPU_INST_STATE_NONE)
> +		wave6_vpu_dec_destroy_instance(inst);
> +
> +	v4l2_ctrl_handler_free(&inst->v4l2_ctrl_hdl);
> +	v4l2_fh_del(&inst->v4l2_fh, filp);
> +	v4l2_fh_exit(&inst->v4l2_fh);
> +	mutex_destroy(&inst->lock);
> +	kfree(inst);
> +
> +	return 0;
> +}

[Severity: High]
Can calling v4l2_m2m_ctx_release() before wave6_vpu_dec_destroy_instance()
cause a use-after-free of m2m_ctx in the timeout worker or IRQ thread?

v4l2_m2m_ctx_release() only waits for TRANS_RUNNING to clear before freeing
m2m_ctx, while wave6_vpu_disable_instance() (which disables IRQ delivery and
runs synchronize_irq() and cancel_delayed_work_sync(&inst->task_timer)) is
only called afterward:

CPU0 (close)                       CPU1 (wave6_vpu_device_run_timeout)
                                   /* timeout starts while finish_job()
                                    * only called cancel_delayed_work() */
wave6_vpu_dec_release()
  v4l2_m2m_ctx_release(m2m_ctx)
    kfree(m2m_ctx)
                                     v4l2_m2m_src_buf_remove(m2m_ctx)
                                       <-- use-after-free
  wave6_vpu_dec_destroy_instance()
    wave6_vpu_disable_instance()

A late IRQ arriving after a timeout has cleared TRANS_RUNNING similarly
matches inst in wave6_vpu_core_irq_thread() and invokes
wave6_vpu_dec_finish_decode() on the freed m2m_ctx, and a W6_INT_BIT_BSBUF_=
ERROR
during seek_header() can clear TRANS_RUNNING while seek_header() is still
waiting on inst->irq_done.

[Severity: Medium]
Does calling v4l2_ctrl_handler_free() before v4l2_fh_exit() destroy
v4l2_ctrl_hdl._lock while V4L2_EVENT_CTRL subscriptions are still attached?

When a client closes the fd without unsubscribing from a control event,
v4l2_fh_exit() -> v4l2_event_unsubscribe_all() -> v4l2_ctrl_del_event() ->
v4l2_ctrl_find() locks the already-destroyed mutex, triggering lockdep and
DEBUG_LOCKS_WARN_ON splats.  Calling v4l2_fh_del() and v4l2_fh_exit() before
v4l2_ctrl_handler_free() avoids this.

[ ... ]

> +	vdev_dec->lock =3D &core->dev_lock;

[Severity: Medium]
Is sharing core->dev_lock across vdev_dec->lock and all instances' vb2
queues causing multi-second head-of-line blocking between unrelated decoder
instances on the same core?

With core->dev_lock held across VIDIOC_QBUF/STREAMON (which can run
wave6_vpu_dec_seek_header() waiting up to 6 seconds in
wave6_vpu_wait_interrupt()), wave6_vpu_dec_prepare_fb() (up to 124
dma_alloc_coherent() calls), and VIDIOC_STREAMOFF (waiting in
v4l2_m2m_cancel_job()), up to 32 unrelated instances on the core are blocked
from calling poll(), QBUF, DQBUF, or any other ioctl.  Because core-wide
shared state already has dedicated locks (inst_lock, hw_lock, job_spinlock),
using a per-instance mutex for queue and ioctl locking would avoid
serializing unrelated instances.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796632836.gi=
t.nas.chung@chipsnmedia.com?part=3D5
