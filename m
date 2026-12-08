Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698699;
	b=lSzmJsjJ2ViLKDlZG6tGdiPBWySZ9PsadaAora5nkNwNem5Kt/LNG7netI0u4PDzLmK8
	 907H0Go+UI5RXVJqtsS/figbAnfIcQ7jXAylymyCNF71L8fwQ6850q5H357Ea6zycTk0G
	 /0LjT5OMO7sBOiOOUgexI0UnTfX9BWqC3G3Da5ue+YCYdt0UaNJJhJoBANvNAF5uypD/F
	 BuhXciHrZ9gMqMxg50FJySf8mY4+jV9n4JQeeGmpviEnvo/Uq5BA/ftZmnWzlqri1wiZd
	 ymNhl0hyQFnM2aTE6Tf3U4wL1ieTNlQ9ogojWu4fHw90Z6NqkJ1YDg/tTTLDaMVAGfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698699;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=a3LuuTxJ0zXsYMN+kgI8eQIznnCIFqx07C2syNzt7Zc=;
	b=KjvgxU6Q3ZuQ3kvezk1mtnwabqW9iVaSromY7lm2w7u/xZks/5WA/Y0k72B9RFZzYkpA
	 gHyB50hYiR8ZLzb1CYn0uxLpdr3f1onrdShQGTLzklz0BTb4lv7N0jQuw/Y6kJ+1iLaWI
	 WeAhx6FQ0dYJKmSorV124GP1omY3rkrfbVDS+bUDeesHU5wmVmOTVfXpowLv/FPmXF47x
	 pGY07DeXZQENW4BMV6RIOIw8G0VTh2W7lwoDUvI6uzHZ0ZhbI58rCmm/GusE75gwLOnyI
	 ij19MrAIteqDy7wS8ACRobQYLI52+cs/DxR0gIicFnipmBc5Gjvw1ZaoJWe++CeSClg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSH8oPrJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2406B606A31D;
	Tue,  8 Dec 2026 02:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSH8oPrJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 959D91F0092B;
	Tue,  8 Dec 2026 02:58:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796698698;
	bh=a3LuuTxJ0zXsYMN+kgI8eQIznnCIFqx07C2syNzt7Zc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CSH8oPrJFMV2HuLhvg/5M59ZuDNTYZfDj/6Y2A6C6BCG+NcTL6uZAZlRXL0V7yP9S
	 1ze2iQ45xAs8ZWwcxX/zl29i03XDrVGssT4ZvYLz5xD+KZ4lKRmi095lFjsNHuOHEe
	 R9f/WXlfZ7YgBlM4sSKxApoD1SA55XZcgQBpftDOZtfG95c2+6U5Wx96tRGhEh2OZv
	 ENodJ/zpMIms5psnSwQ9b0dsaTqjuyADQnvLdRew5GEJcOiqBzl7ViJeq6YmKjTBsx
	 ak3yWo/+o32w3Rq4ExcsGkVQfc9ipXqxmqL2+m8lnZ9j88kz5DWquN/vbDj3pAOxZE
	 N0w+Ie0vSTBkA==
Message-ID: <sashiko-outbox-255665@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 07/11] media: chips-media: wave6: Add Wave6 m2m
 encoder
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nas Chung" <nas.chung@chipsnmedia.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <2a79d537856c65d03f4cfffc0be33446854a4a83.1796632836.git.nas.chung@chipsnmedia.com>
References: <cover.1796632836.git.nas.chung@chipsnmedia.com>
 <2a79d537856c65d03f4cfffc0be33446854a4a83.1796632836.git.nas.chung@chipsnmedia.com>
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
Date: Tue, 08 Dec 2026 02:58:18 +0000

Thank you for your contribution! Sashiko AI review found 22 potential
issues to consider:
- [High] media: wave6: unclamped CAPTURE size in
  wave6_vpu_enc_try_fmt_cap()
- [High] media: wave6: stale CAPTURE sizeimage after OUTPUT format or
  crop change
- [High] media: wave6: asymmetric instance lifecycle allows OOB DMA and
  stale state
- [High] media: wave6: stranded buffers and m2m job stall in encoder
  start/finish
- [High] media: wave6: unlocked m2m rdy_queue traversal in encoder
  buffer lookup
- [High] media: wave6: race between wave6_vpu_device_run_timeout() and
  job finish
- [High] media: wave6: lockless cap_q_ctx.rdy_queue traversal in V4L2
  helpers
- [Medium] media: wave6: zero pixelformat matches padding in decoder
  wave6_find_vpu_fmt()
- [Medium] media: wave6: v4l2_ctrl_handler_free() before v4l2_fh_exit()
  in dec release
- [Medium] media: wave6: per-frame stack copies and double hw_lock in
  encode hot path
- [Medium] media: wave6: start_encode() error path pops queue head
  buffers
- [Medium] media: wave6: zeroed RGB CSC matrix and colorspace mismatch
  in wave6_set_csc()
- [Medium] media: wave6: CABAC enabled for H.264 Extended profile in
  set_enc_h264_param()
- [Medium] media: wave6: GOP size overwrites HEVC refresh controls in
  set_enc_hevc_param()
- [Medium] media: wave6: zero pixelformat matches empty entry and
  corrupts inst->std
- [Medium] media: wave6: ctrl handler freed before v4l2_fh_exit() in
  enc_release()
- [Medium] media: wave6: missing reinit_completion() before
  W6_CMD_ENC_SET_PARAM
- [Medium] media: wave6: unlocked multi-read TOCTOU on
  inst->enc_ctrls.bitrate
- [Low] media: wave6: missing timeperframe writeback in
  wave6_vpu_enc_s_parm()
- [Low] media: wave6: u32 overflow in DIV_ROUND_CLOSEST() in
  wave6_vpu_enc_s_parm()
- [Low] media: wave6: wave6_vpu_enc_adjust_crop() ignores pos
  constraints on GE|LE
- [Low] media: wave6: unlocked drain-state read in
  wave6_vpu_enc_buf_queue()
--

commit b2d6251600bcc9892d82b8735589883923040819
Author: Nas Chung <nas.chung@chipsnmedia.com>

media: chips-media: wave6: Add Wave6 m2m encoder

This commit adds the V4L2 mem2mem stateful encoder driver for the
Chips&Media Wave6 codec IP, supporting H.264 and HEVC encoding with crop,
rotation/flip, color space conversion, and V4L2 encoder controls.

> diff --git a/drivers/media/platform/chips-media/wave6/wave6-vpu-enc.c b/d=
rivers/media/platform/chips-media/wave6/wave6-vpu-enc.c
> new file mode 100644
> index 0000000000000..f27bed2a20658
> --- /dev/null
> +++ b/drivers/media/platform/chips-media/wave6/wave6-vpu-enc.c
> @@ -0,0 +1,2769 @@

[ ... ]

> +static const struct vpu_format *wave6_find_vpu_fmt(unsigned int v4l2_pix=
_fmt,
> +						   enum vpu_fmt_type type)
> +{
> +	for (int i =3D 0; i < ARRAY_SIZE(wave6_vpu_enc_fmt_list[type]); i++) {
> +		if (wave6_vpu_enc_fmt_list[type][i].v4l2_pix_fmt =3D=3D v4l2_pix_fmt)
> +			return &wave6_vpu_enc_fmt_list[type][i];
> +	}
> +
> +	return NULL;
> +}

[Severity: Medium]
Can passing pixelformat =3D=3D 0 from userspace match the zero-initialized
padding entries in wave6_vpu_enc_fmt_list[VPU_FMT_TYPE_CODEC]?

Only two entries are populated in the codec row of
wave6_vpu_enc_fmt_list[2][23], leaving the remaining entries zeroed.
Passing pixelformat =3D=3D 0 makes wave6_vpu_enc_enum_framesizes() succeed =
with
0x0 bounds, makes wave6_vpu_enc_try_fmt_cap() return pixelformat =3D 0 and
num_planes =3D 0, and causes wave6_vpu_enc_s_fmt_cap() to overwrite inst->s=
td
with STD_UNKNOWN before returning -EINVAL, corrupting the open instance.
Rejecting !v4l2_pix_fmt in wave6_find_vpu_fmt() and checking the return of
wave6_to_codec_std() in a local variable before assigning inst->std avoids
this.

[Severity: Medium]
Does wave6_find_vpu_fmt() in drivers/media/platform/chips-media/wave6/wave6=
-vpu-dec.c
(added in commit "media: chips-media: wave6: Add Wave6 m2m decoder") have
the same zero-pixelformat match against padding entries?

wave6_vpu_dec_fmt_list[2][6] leaves indices 2..5 zeroed in
VPU_FMT_TYPE_CODEC, so VIDIOC_S_FMT(OUTPUT) with pixelformat =3D=3D 0 commi=
ts
inst->src_fmt.num_planes =3D 0 and a subsequent VIDIOC_REQBUFS(OUTPUT) hits
WARN_ON(!num_planes) in vb2_core_reqbufs().

[ ... ]

> +static struct vb2_v4l2_buffer *wave6_get_valid_src_buf(struct vpu_instan=
ce *inst)
> +{
> +	struct vb2_v4l2_buffer *vb2_v4l2_buf;
> +	struct v4l2_m2m_buffer *v4l2_m2m_buf;
> +	struct vpu_buffer *vpu_buf =3D NULL;
> +
> +	v4l2_m2m_for_each_src_buf(inst->v4l2_fh.m2m_ctx, v4l2_m2m_buf) {
> +		vb2_v4l2_buf =3D &v4l2_m2m_buf->vb;
> +		vpu_buf =3D wave6_to_vpu_buf(vb2_v4l2_buf);
> +
> +		if (!vpu_buf->consumed) {
> +			dev_dbg(inst->dev->dev, "no consumed src idx : %d\n",
> +				vb2_v4l2_buf->vb2_buf.index);
> +			return vb2_v4l2_buf;
> +		}
> +	}
> +
> +	return NULL;
> +}
> +
> +static struct vb2_v4l2_buffer *wave6_get_valid_dst_buf(struct vpu_instan=
ce *inst)
> +{
> +	struct vb2_v4l2_buffer *vb2_v4l2_buf;
> +	struct v4l2_m2m_buffer *v4l2_m2m_buf;
> +	struct vpu_buffer *vpu_buf;
> +
> +	v4l2_m2m_for_each_dst_buf(inst->v4l2_fh.m2m_ctx, v4l2_m2m_buf) {
> +		vb2_v4l2_buf =3D &v4l2_m2m_buf->vb;
> +		vpu_buf =3D wave6_to_vpu_buf(vb2_v4l2_buf);
> +
> +		if (!vpu_buf->consumed) {
> +			dev_dbg(inst->dev->dev, "no consumed dst idx : %d\n",
> +				vb2_v4l2_buf->vb2_buf.index);
> +			return vb2_v4l2_buf;
> +		}
> +	}
> +
> +	return NULL;
> +}

[Severity: High]
Can wave6_get_valid_src_buf() and wave6_get_valid_dst_buf() crash while
walking rdy_queue without holding q_ctx->rdy_spinlock?

CPU0 (v4l2_m2m_device_run_work)   CPU1 (VIDIOC_ENCODER_CMD(STOP))
-------------------------------   -------------------------------
wave6_vpu_device_run()
  wave6_vpu_enc_start_encode()
    wave6_get_valid_dst_buf()
      v4l2_m2m_for_each_dst_buf()
                                  wave6_vpu_enc_encoder_cmd()
                                    v4l2_m2m_dst_buf_remove()
                                      spin_lock(&rdy_spinlock)
                                      list_del(&b->list)
                                      spin_unlock(&rdy_spinlock)
      /* reads b->list.next */    <-- LIST_POISON1 dereference

v4l2_m2m_for_each_src_buf() and v4l2_m2m_for_each_dst_buf() expand to plain
list_for_each_entry() without taking rdy_spinlock, and
v4l2_m2m_device_run_work() holds neither core->dev_lock nor inst->lock.
Concurrent VIDIOC_QBUF (list_add_tail()) or VIDIOC_ENCODER_CMD(STOP)
(list_del()) can therefore corrupt the traversal and oops.

[ ... ]

> +	if (inst->ycbcr_enc =3D=3D V4L2_YCBCR_ENC_DEFAULT ||
> +	    inst->ycbcr_enc =3D=3D V4L2_YCBCR_ENC_601) {

[ ... ]

> +	} else if (inst->ycbcr_enc =3D=3D V4L2_YCBCR_ENC_XV601) {
> +		if (inst->quantization =3D=3D V4L2_QUANTIZATION_LIM_RANGE) {

[ ... ]

> +	} else if (inst->ycbcr_enc =3D=3D V4L2_YCBCR_ENC_XV709) {
> +		if (inst->quantization =3D=3D V4L2_QUANTIZATION_LIM_RANGE) {

[Severity: Medium]
Can wave6_set_csc() leave pic_param.csc all zeros for RGB inputs?

wave6_vpu_enc_try_fmt_out() only coerces V4L2_QUANTIZATION_FULL_RANGE to
V4L2_QUANTIZATION_LIM_RANGE for XV601/XV709, leaving
V4L2_QUANTIZATION_DEFAULT untouched, and does not sanitize unsupported
ycbcr_enc values such as V4L2_YCBCR_ENC_SYCC.  Because the XV601 and XV709
branches only populate coefficients for V4L2_QUANTIZATION_LIM_RANGE and
there is no fallback branch, all CSC coefficients and offsets remain zeroed,
producing corrupted frames.

In addition, wave6_set_csc() maps V4L2_YCBCR_ENC_DEFAULT directly to BT.601
regardless of inst->colorspace, which disagrees with to_matrix_coeffs()
using V4L2_MAP_YCBCR_ENC_DEFAULT(colorspace) for the bitstream VUI.

[ ... ]

> +static int wave6_update_seq_param(struct vpu_instance *inst)
> +{
> +	struct enc_seq_info seq_info;
> +	bool changed =3D false;
> +	int ret;
> +
> +	ret =3D wave6_vpu_enc_issue_seq_change(inst, &changed);
> +	if (ret) {
> +		dev_err(inst->dev->dev, "seq change fail %d\n", ret);
> +		return ret;
> +	}
> +
> +	if (!changed)
> +		return 0;
> +
> +	ret =3D wave6_vpu_wait_interrupt(inst, W6_VPU_TIMEOUT_MS);

[Severity: Medium]
Does wiring wave6_update_seq_param() as .prepare_process add unnecessary
core-wide hw_lock contention and ~1.5 KB stack copies on every encoded
frame?

wave6_vpu_enc_issue_seq_change() acquires core->hw_lock on every frame just
to compare two bitrate values right before wave6_vpu_enc_start_one_frame()
takes hw_lock a second time.  Inside start_one_frame, wave6_gen_enc_pic_reg=
()
in wave6-hw.c copies struct enc_open_param (~800 bytes) and struct
enc_codec_param (~740 bytes) by value onto the stack even though it only
reads a handful of fields; using const pointers avoids the stack frame bloat
and per-frame copy.

[Severity: Medium]
Can a late W6_INT_BIT_ENC_SET_PARAM interrupt after a timeout leave
inst->irq_done permanently signalled for the next SET_PARAM command?

Neither wave6_update_seq_param() nor wave6_vpu_enc_initialize_instance()
calls reinit_completion(&inst->irq_done) before issuing W6_CMD_ENC_SET_PARA=
M,
and wave6_vpu_wait_interrupt() returns -ETIMEDOUT without reinitializing
irq_done.  If a delayed interrupt arrives after a timeout, the next dynamic
bitrate update or VIDIOC_STREAMON consumes the stale completion and queries
W6_QUERY_OPT_GET_RESULT before hardware finishes the new command.

[ ... ]

> +	src_buf =3D wave6_get_valid_src_buf(inst);
> +	dst_buf =3D wave6_get_valid_dst_buf(inst);
> +
> +	if (!src_buf || !dst_buf) {
> +		dev_dbg(inst->dev->dev, "no valid src or dst buf\n");
> +		return 0;
> +	}

[Severity: High]
Can returning 0 here without issuing a hardware command stall core->m2m_dev
for the full W6_VPU_TIMEOUT_MS watchdog period?

wave6_vpu_enc_finish_encode() skips wave6_handle_encoded_frame() when error
is true, wave6_vpu_enc_get_output_info() fails, or info.recon_frame_index <=
 0
(such as a skipped frame under V4L2_CID_MPEG_VIDEO_FRAME_SKIP_MODE), leaving
consumed src_buf and dst_buf stranded on the ready queues.  Early returns in
wave6_handle_encoded_frame() similarly strand dst_buf.

Because wave6_vpu_job_ready() only checks for an unused dst_buf and never
checks for an unconsumed src_buf, wave6_vpu_device_run() arms
inst->task_timer and calls wave6_vpu_enc_start_encode(), which returns 0
without starting hardware or calling wave6_vpu_finish_job(), blocking all
encoder and decoder instances sharing core->m2m_dev until the watchdog fire=
s.

[ ... ]

> +		dst_buf =3D v4l2_m2m_dst_buf_remove(inst->v4l2_fh.m2m_ctx);
> +		if (dst_buf) {
> +			dst_buf->sequence =3D inst->sequence;
> +			v4l2_m2m_buf_done(dst_buf, VB2_BUF_STATE_ERROR);
> +		}
> +
> +		src_buf =3D v4l2_m2m_src_buf_remove(inst->v4l2_fh.m2m_ctx);

[Severity: Medium]
Can this error path complete the wrong buffers when
wave6_vpu_enc_start_one_frame() fails?

wave6_vpu_enc_start_encode() selects the first unconsumed src_buf and
dst_buf, skipping any earlier consumed buffers still at the head of the
ready queues (for example after RECON_IDX_FLAG_ENC_DELAY).  Popping the
queue heads with v4l2_m2m_dst_buf_remove() and v4l2_m2m_src_buf_remove()
returns those earlier buffers with VB2_BUF_STATE_ERROR while leaving the
failed buffers stranded until STREAMOFF; removing the selected buffers with
v4l2_m2m_*_buf_remove_by_buf() avoids this.

[ ... ]

> +	dst_buf =3D wave6_get_dst_buf_by_addr(inst, info->bitstream_buffer);

[Severity: High]
Can wave6_get_dst_buf_by_addr() and wave6_vpu_check_fb_available()
dereference poisoned list pointers while iterating cap_q_ctx.rdy_queue
without cap_q_ctx.rdy_spinlock?

CPU0 (wave6_vpu_core_irq_thread)  CPU1 (VIDIOC_ENCODER_CMD(STOP))
--------------------------------  -------------------------------
wave6_handle_encoded_frame()
  mutex_lock(&inst->lock)
  wave6_get_dst_buf_by_addr()
    v4l2_m2m_for_each_dst_buf()
                                  wave6_vpu_enc_encoder_cmd()
                                    v4l2_m2m_dst_buf_remove()
                                      spin_lock(&rdy_spinlock)
                                      list_del(&b->list)
                                      spin_unlock(&rdy_spinlock)
    /* reads b->list.next */      <-- LIST_POISON1 dereference

Both helpers in wave6-vpu-v4l2.c (from commit "media: chips-media: wave6:
Add Wave6 core driver") walk cap_q_ctx.rdy_queue via
v4l2_m2m_for_each_dst_buf() without acquiring cap_q_ctx.rdy_spinlock
(wave6_vpu_check_fb_available() holds only job_spinlock, and
wave6_handle_encoded_frame() holds only inst->lock).  Concurrent
list_add_tail() from VIDIOC_QBUF or list_del() from
VIDIOC_ENCODER_CMD(STOP) or timeout handling can crash the kernel.

[ ... ]

> +	v4l2_m2m_dst_buf_remove_by_buf(inst->v4l2_fh.m2m_ctx, dst_buf);
> +	if (state =3D=3D VB2_BUF_STATE_ERROR) {
> +		dev_dbg(inst->dev->dev, "[%d] error frame %d\n", inst->id, inst->seque=
nce);
> +		inst->error_recovery =3D true;
> +		inst->error_buf_num++;
> +	}
> +	v4l2_m2m_buf_done(dst_buf, state);
> +	inst->processed_buf_num++;
> +}
> +
> +static void wave6_vpu_enc_finish_encode(struct vpu_instance *inst, bool =
error)
> +{
> +	struct enc_output_info info;
> +	int ret;
> +
> +	if (error) {
> +		vb2_queue_error(v4l2_m2m_get_src_vq(inst->v4l2_fh.m2m_ctx));
> +		vb2_queue_error(v4l2_m2m_get_dst_vq(inst->v4l2_fh.m2m_ctx));
> +
> +		wave6_vpu_set_instance_state(inst, VPU_INST_STATE_ERROR);
> +
> +		goto finish_encode;
> +	}
> +
> +	memset(&info, 0, sizeof(info));
> +
> +	ret =3D wave6_vpu_enc_get_output_info(inst, &info);
> +	if (ret) {
> +		dev_dbg(inst->dev->dev, "vpu_enc_get_output_info fail %d\n", ret);
> +		goto finish_encode;
> +	}
> +
> +	if (info.enc_src_idx >=3D 0 && info.recon_frame_index >=3D 0)
> +		wave6_handle_encoded_frame(inst, &info);
> +
> +finish_encode:
> +	wave6_vpu_finish_job(inst);
> +}

[Severity: High]
Can wave6_vpu_device_run_timeout() race with wave6_handle_encoded_frame()
and wave6_vpu_finish_job(), causing double list_del(), double buffer
completion, or use-after-free?

CPU0 (wave6_vpu_core_irq_thread)  CPU1 (kworker: task_timer)
--------------------------------  --------------------------
wave6_handle_encoded_frame()
  dst_buf =3D wave6_get_dst_buf_by_addr(...)
                                  wave6_vpu_device_run_timeout()
                                    dst_buf =3D v4l2_m2m_dst_buf_remove(...)
                                    v4l2_m2m_buf_done(dst_buf, ERROR)
                                    v4l2_m2m_job_finish(...)
  v4l2_m2m_dst_buf_remove_by_buf(dst_buf)  <-- double list_del()
  v4l2_m2m_buf_done(dst_buf, state)        <-- double buf_done()
wave6_vpu_finish_job()
  cancel_delayed_work(&inst->task_timer)
  v4l2_m2m_job_finish(...)                 <-- double job_finish()

wave6_vpu_device_run_timeout() runs without locking against finish_process
and without setting VPU_INST_STATE_ERROR or aborting hardware, while
wave6_vpu_finish_job() uses non-synchronous cancel_delayed_work() after
finish_process and unconditionally calls v4l2_m2m_job_finish().  If
wave6_vpu_finish_job() clears TRANS_RUNNING while the timeout worker is
still running, OUTPUT streamoff (which does not cancel task_timer) or
wave6_vpu_dec_release() (which frees m2m_ctx before
wave6_vpu_dec_destroy_instance() calls cancel_delayed_work_sync()) can also
cause a use-after-free of m2m_ctx or vb2 buffers.

[ ... ]

> +	vpu_fmt =3D wave6_find_vpu_fmt(pix_mp->pixelformat, VPU_FMT_TYPE_CODEC);
> +	if (!vpu_fmt) {
> +		width =3D inst->dst_fmt.width;
> +		height =3D inst->dst_fmt.height;
> +		pix_mp->pixelformat =3D inst->dst_fmt.pixelformat;
> +		pix_mp->num_planes =3D inst->dst_fmt.num_planes;
> +	} else {
> +		width =3D pix_mp->width;
> +		height =3D pix_mp->height;
> +		pix_mp->pixelformat =3D vpu_fmt->v4l2_pix_fmt;
> +		pix_mp->num_planes =3D vpu_fmt->num_planes;
> +	}
> +
> +	wave6_update_pix_fmt(pix_mp, width, height);

[Severity: High]
Can userspace trigger WARN_ON(!plane_sizes[i]) in vb2_core_reqbufs() by
passing width=3D0, height=3D0, sizeimage=3D0 to VIDIOC_S_FMT(CAPTURE)?

When pix_mp->pixelformat matches HEVC or H264, wave6_vpu_enc_try_fmt_cap()
copies userspace width and height directly instead of keeping the coded
dimensions from inst->dst_fmt or clamping to [min, max].
wave6_update_pix_fmt() then computes sizeimage =3D width * height in 32-bit
unsigned arithmetic only when sizeimage =3D=3D 0, so 0x0 (or 65536x65536
overflowing to 0) commits sizeimage =3D 0 into inst->dst_fmt and
wave6_vpu_enc_queue_setup() returns sizes[0] =3D 0 to vb2_core_reqbufs().

Non-zero user-provided sizeimage values are also accepted without minimum
or maximum clamping, allowing arbitrarily small bitstream buffers or values
above INT_MAX that truncate into signed int pic_param.pic_stream_buffer_siz=
e.

[ ... ]

> +	wave6_update_pix_fmt(&inst->dst_fmt, pix_mp->width, pix_mp->height);
> +	wave6_update_crop_info(inst, 0, 0, pix_mp->width, pix_mp->height);

[Severity: High]
Does inst->dst_fmt.plane_fmt[0].sizeimage remain stuck at the default
416x240 size (99,840 bytes) after VIDIOC_S_FMT(OUTPUT) or
VIDIOC_S_SELECTION(CROP)?

wave6_update_pix_fmt() only calculates sizeimage for compressed formats
when pix_mp->plane_fmt[0].sizeimage is 0, and neither
wave6_vpu_enc_s_fmt_out() nor wave6_vpu_enc_s_selection() clears it before
calling wave6_update_pix_fmt().  For larger resolutions such as 1080p or 4K,
CAPTURE buffers are allocated severely undersized and
wave6_set_enc_open_param() caps max_intra_pic_bit and max_inter_pic_bit to
99,840 * 8 bits, causing bitstream buffer overflows or degraded rate contro=
l.

[ ... ]

> +	default: /* V4L2_SEL_FLAG_GE | V4L2_SEL_FLAG_LE */
> +		if (!IS_ALIGNED(*size, W6_ENC_CROP_STEP) ||
> +		    *size < min_size || *size > src_size)
> +			return -ERANGE;
> +		start =3D clamp(round_down(start, W6_ENC_CROP_STEP),
> +			      0, src_size - *size);
> +		end =3D start + *size;
> +		break;

[Severity: Low]
Should this V4L2_SEL_FLAG_GE | V4L2_SEL_FLAG_LE branch return -ERANGE when
start is unaligned, negative, or pushes end past src_size?

Setting both GE and LE requires the adjusted rectangle to match the
requested rectangle in both position and size, whereas this code silently
rounds down and clamps start instead of returning -ERANGE.

[ ... ]

> +	if (a->parm.output.timeperframe.denominator &&
> +	    a->parm.output.timeperframe.numerator) {
> +		ctrls->frame_rate =3D DIV_ROUND_CLOSEST(a->parm.output.timeperframe.de=
nominator,
> +						      a->parm.output.timeperframe.numerator);
> +		ctrls->frame_rate =3D clamp(ctrls->frame_rate,
> +					  MIN_FRAME_RATE, MAX_FRAME_RATE);
> +	} else {
> +		a->parm.output.timeperframe.numerator =3D 1;
> +		a->parm.output.timeperframe.denominator =3D ctrls->frame_rate;
> +	}

[Severity: Low]
Should wave6_vpu_enc_s_parm() write the rounded and clamped 1 /
ctrls->frame_rate back to a->parm.output.timeperframe unconditionally?

Right now the writeback only runs in the else branch, so VIDIOC_S_PARM
returns the caller's unmodified fraction while an immediate VIDIOC_G_PARM
returns the clamped rate.

[Severity: Low]
Can DIV_ROUND_CLOSEST() overflow 32-bit unsigned arithmetic when userspace
passes a large denominator?

Both timeperframe fields are __u32, so denominator + numerator / 2 wraps
when denominator > U32_MAX - numerator / 2 (e.g. 0xFFFFFFFF / 2), clamping
frame_rate to MIN_FRAME_RATE instead of MAX_FRAME_RATE.  Using
DIV_ROUND_CLOSEST_ULL((u64)denominator, numerator) avoids the wraparound.

[ ... ]

> +	case V4L2_CID_MPEG_VIDEO_BITRATE:
> +		p->bitrate =3D ctrl->val;
> +		break;

[Severity: Medium]
Can a concurrent VIDIOC_S_CTRL(V4L2_CID_MPEG_VIDEO_BITRATE) cause a lost
bitrate update in wave6_gen_change_param_reg_common()?

CPU0 (v4l2_m2m_device_run_work)   CPU1 (VIDIOC_S_CTRL)
-------------------------------   --------------------
wave6_update_seq_param()
  wave6_vpu_enc_issue_seq_change()
    mutex_lock(&core->hw_lock)
    wave6_gen_change_param_reg_common()
      reg->rc_target_rate =3D bitrate (B1)
                                  mutex_lock(&core->dev_lock)
                                  wave6_vpu_enc_s_ctrl()
                                    p->bitrate =3D B2
      open_param...bitrate =3D bitrate (B2)  <-- B1 programmed, B2 cached

wave6_vpu_enc_s_ctrl() writes inst->enc_ctrls.bitrate under core->dev_lock
and v4l2_ctrl_hdl.lock without hw_lock, while
wave6_gen_change_param_reg_common() in wave6-hw.c reads it three times
under hw_lock only.  If a new bitrate B2 arrives between programming
rc_target_rate and caching open_param, hardware keeps B1 while future
frames see B2 =3D=3D B2 and never apply B2.  Snapshotting inst->enc_ctrls.b=
itrate
into a local variable (or sharing a lock) prevents the lost update.

[ ... ]

> +	if (output->profile >=3D H264_PROFILE_MP)
> +		output->en_cabac =3D ctrls->entropy_mode;

[Severity: Medium]
Does this numeric check unintentionally enable CABAC for
H264_PROFILE_EXTENDED?

In wave6-vpuapi.h, H264_PROFILE_EXTENDED (3) sits between H264_PROFILE_MP
(2) and H264_PROFILE_HP (4), and V4L2_CID_MPEG_VIDEO_H264_ENTROPY_MODE
defaults to CABAC.  H.264 Extended profile forbids CABAC and requires CAVLC,
so selecting Extended profile produces non-compliant bitstreams or firmware
parameter rejection.

[ ... ]

> +	output->intra_period =3D ctrls->refresh_period;
> +	if (output->idr_period) {
> +		output->decoding_refresh_type =3D DEC_REFRESH_TYPE_IDR;
> +		output->intra_period =3D output->idr_period;
> +		output->idr_period =3D 0;
> +	}

[Severity: Medium]
Does `if (output->idr_period)` unconditionally overwrite user-configured
V4L2_CID_MPEG_VIDEO_HEVC_REFRESH_PERIOD and
V4L2_CID_MPEG_VIDEO_HEVC_REFRESH_TYPE?

wave6_set_enc_open_param() sets output->idr_period from
V4L2_CID_MPEG_VIDEO_GOP_SIZE, which defaults to 30, so both HEVC refresh
controls are silently ignored unless GOP size is explicitly set to 0.

[ ... ]

> +		if (vb2_is_streaming(vb->vb2_queue) &&
> +		    v4l2_m2m_dst_buf_is_last(inst->v4l2_fh.m2m_ctx)) {
> +			vb2_set_plane_payload(vb, 0, 0);
> +			vbuf->field =3D V4L2_FIELD_NONE;
> +			v4l2_m2m_last_buffer_done(inst->v4l2_fh.m2m_ctx, vbuf);
> +			return;
> +		}

[Severity: Low]
Does v4l2_m2m_dst_buf_is_last() here have a data race with
v4l2_m2m_mark_stopped() in wave6_handle_encoded_frame()?

CPU0 (VIDIOC_QBUF on CAPTURE)     CPU1 (wave6_vpu_core_irq_thread)
-----------------------------     --------------------------------
mutex_lock(&core->dev_lock)
wave6_vpu_enc_buf_queue()
                                  wave6_handle_encoded_frame()
                                    mutex_lock(&inst->lock)
  v4l2_m2m_dst_buf_is_last()        v4l2_m2m_mark_stopped()
    /* reads is_draining,           /* writes is_draining,
       next_buf_last */               next_buf_last */  <-- data race

The two paths share no lock, causing a KCSAN data race on
m2m_ctx->is_draining and m2m_ctx->next_buf_last.  Guarding this drain check
with inst->lock matches wave6_vpu_enc_encoder_cmd().

[ ... ]

> +	if (inst->state =3D=3D VPU_INST_STATE_NONE) {
> +		ret =3D wave6_vpu_enc_create_instance(inst);
> +		if (ret)
> +			goto exit;
> +	}
> +
> +	if (inst->state =3D=3D VPU_INST_STATE_OPEN) {
> +		ret =3D wave6_vpu_enc_initialize_instance(inst);
> +		if (ret) {
> +			wave6_vpu_enc_destroy_instance(inst);
> +			goto exit;
> +		}
> +	}
> +
> +	if (inst->state =3D=3D VPU_INST_STATE_INIT_SEQ) {
> +		ret =3D wave6_vpu_enc_prepare_fb(inst);
> +		if (ret) {
> +			wave6_vpu_enc_destroy_instance(inst);
> +			goto exit;
> +		}
> +	}

[ ... ]

> +	if (inst->state =3D=3D VPU_INST_STATE_NONE)
> +		goto exit;
> +
> +	if (V4L2_TYPE_IS_OUTPUT(q->type)) {
> +		inst->queued_src_buf_num =3D 0;
> +		inst->processed_buf_num =3D 0;
> +		inst->error_buf_num =3D 0;
> +		inst->sequence =3D 0;
> +	} else {
> +		inst->queued_dst_buf_num =3D 0;
> +	}
> +
> +	if (V4L2_TYPE_IS_CAPTURE(q->type) && inst->state !=3D VPU_INST_STATE_NO=
NE)
> +		wave6_vpu_enc_destroy_instance(inst);

[Severity: High]
Can this asymmetric instance lifecycle allow hardware DMA out-of-bounds
reads past the source buffer?

wave6_vpu_enc_start_streaming() creates the hardware instance and locks in
source dimensions, format, and codec as soon as either queue starts, while
wave6_vpu_enc_stop_streaming() only destroys the instance on CAPTURE stop.
Because wave6_vpu_enc_s_fmt_out(), wave6_vpu_enc_s_fmt_cap(), and
wave6_vpu_enc_s_selection() do not check inst->state !=3D VPU_INST_STATE_NO=
NE,
userspace can start streaming at 4096x4096, stop OUTPUT, and shrink the
OUTPUT buffer or shift crop near the end of the buffer (advancing
buf_y/buf_cb/buf_cr in wave6_update_frame_buf_addr()) while hardware still
reads 4096x4096, triggering IOMMU faults or encoding adjacent DMA memory.

Stopping OUTPUT without CAPTURE also leaves firmware instance slots,
internal DMA buffers, and pm_runtime references pinned until close, and
stopping CAPTURE before OUTPUT takes the early goto exit and skips
resetting queued_src_buf_num, processed_buf_num, error_buf_num, and
sequence.

[ ... ]

> +	v4l2_ctrl_handler_free(&inst->v4l2_ctrl_hdl);
> +	v4l2_fh_del(&inst->v4l2_fh, filp);
> +	v4l2_fh_exit(&inst->v4l2_fh);

[Severity: Medium]
Does calling v4l2_ctrl_handler_free() before v4l2_fh_exit() lock a
destroyed mutex when closing an fd with active V4L2_EVENT_CTRL
subscriptions?

v4l2_ctrl_handler_free() calls mutex_destroy(&hdl->_lock) while
inst->v4l2_fh.ctrl_handler is still set; v4l2_fh_exit() then calls
v4l2_event_unsubscribe_all() -> v4l2_ctrl_del_event() -> v4l2_ctrl_find()
-> find_ref_lock(), which locks the destroyed mutex and triggers
debug-mutex/lockdep warnings.  Calling v4l2_fh_del() and v4l2_fh_exit()
before v4l2_ctrl_handler_free() fixes the teardown order.

[Severity: Medium]
Does wave6_vpu_dec_release() in drivers/media/platform/chips-media/wave6/wa=
ve6-vpu-dec.c
(added in commit "media: chips-media: wave6: Add Wave6 m2m decoder") have
the same teardown ordering bug?

It also calls v4l2_ctrl_handler_free() before v4l2_fh_del() and
v4l2_fh_exit(), hitting the same mutex_lock() on the destroyed control
handler mutex when closing a decoder fd with an active V4L2_EVENT_CTRL
subscription.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796632836.gi=
t.nas.chung@chipsnmedia.com?part=3D7
