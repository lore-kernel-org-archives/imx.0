Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796699814;
	b=GFgaJ9dzvmyKTm+/XMDsyjKrDYlbSuqkXwPgHbQ7+Dkr5z0U0hjlemc/t/Wx56frzaUa
	 2KZODZVEv8gmmTSbDwEXPwPHATxw4oKahRCr16424ne402p7vdir9jbXwIpx+UgKqP8sl
	 m8SxQnvukwFOVRyISS9RPGYRrFjGf5szwFHrbOhGh1j0GaMjDMq2s0mls6hWs5RzUzodF
	 twDWPspu8ilTfoAF+JnCn0pCNjbhuPxaC1pqzQFikYfXIE78/gvUZzHMVP0ipoAHdlJUv
	 Gkic7oX7rWSSucpLTv1piGw2YSLT55/EbfW4K7VuS7PRpSmipHfM9r+zMqTdgip96QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796699814;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9+wAsdTItK1Vn/7eufzdBfMdkeZcQsLmkazA7hxBl9o=;
	b=TQHbnFU/QLzu/YuwuzHibJSa0CSZOfrFld/EbGPLl7aUXVVkDhf4AFnNhFSAyuWPlpJ9
	 n6MptHVxWOs3aESk4zz2uqAdgNolCyLsMKNduz4mNVEflH05+ErriBmSvtYdLptKabZDs
	 H99UgN2V8dCHZ18fFNt4UigHWGkfqEYxJWHXn/KClKHEaO+v95nWJqZmfhCi3iKRHAXzY
	 btJzCn/3E2uaUpuMiwSoSb0AHKI/LlWrfMHh4LolhYFVuUoXParCioQRBFt5mW40p50ru
	 qExJ/lTGl/7ISovol5K+fRvERM/zbyUXohrc31qA3kwsUYz/yTn4ajVHzLYk0p6M2Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQ4Lfbxd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A6F606A31D;
	Tue,  8 Dec 2026 03:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQ4Lfbxd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C71721F0092B;
	Tue,  8 Dec 2026 03:16:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796699813;
	bh=9+wAsdTItK1Vn/7eufzdBfMdkeZcQsLmkazA7hxBl9o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RQ4LfbxdFOHEm+3lpzqabDdeVX7KiybdpXrC0H1GWGiuXQKGsYvcYRbia3hyFx9TV
	 Z1cYZQAXli1Ne04mHw6D3Rrq/Qsk7vefl5bWwepbyRXLWX0HEHBUMZJZnPUJRGIZBw
	 OADHsE9MhNCDZ5LLdHp2hyirENNhhdQr4VsQ6BHH8BWSoUuM78JNwJIFiQX/ahmdnF
	 7nLg50k7ywPSOehihv0NhEv6a1CpA7LIJ9Vx/A8s1rziNeB5QY8ctPDm54sbCujma1
	 oTSmV0UJwV9HV9YgVU1XJg3RX8A0gbaf3WV2OA7wCmYbdARNJJA9CYJrlVCMw/QDke
	 cfITpN/8T38ag==
Message-ID: <sashiko-outbox-255688@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 08/11] media: chips-media: wave6: Add trace and
 debugfs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nas Chung" <nas.chung@chipsnmedia.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <7b852aa799f4cf0d42f83029f8762147a3556788.1796632836.git.nas.chung@chipsnmedia.com>
References: <cover.1796632836.git.nas.chung@chipsnmedia.com>
 <7b852aa799f4cf0d42f83029f8762147a3556788.1796632836.git.nas.chung@chipsnmedia.com>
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
Date: Tue, 08 Dec 2026 03:16:50 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] media: wave6: unprotected V4L2 M2M ready queue traversal
  without rdy_spinlock
- [High] media: wave6: race between device_run_timeout() and
  wave6_vpu_finish_job()
- [Medium] media: wave6: debugfs root dir leak and probe race in
  wave6_vpu_core_probe()
- [Medium] media: wave6: unlocked vb2_get_num_buffers() UAF in
  wave6_vpu_dbg_instance()
- [Medium] media: wave6: unlocked format and crop updates in source
  change handler
- [Medium] media: wave6: wave6_update_pix_fmt() skips compressed
  sizeimage update
- [Medium] media: wave6: encoder start error path pops queue heads
  instead of failed bufs
- [Medium] media: wave6: decoder g_selection() returns crop for
  CROP_BOUNDS target
- [Medium] media: wave6: stale completion in wave6_vpu_wait_interrupt()
  after timeout
- [Low] media: wave6: signed tracepoint fields declared as u32 in
  wave6-trace.h
- [Low] media: wave6: start_streaming trace logs uninitialized or stale
  inst->id
--

commit d39481548008568bb253f286f055bd2d2bf52d4e
Author: Nas Chung <nas.chung@chipsnmedia.com>

media: chips-media: wave6: Add trace and debugfs

This commit adds ftrace events and per-instance debugfs status files for
the Wave6 codec driver, along with readable error strings for known
firmware system errors.

[ ... ]

> diff --git a/drivers/media/platform/chips-media/wave6/wave6-trace.h b/dri=
vers/media/platform/chips-media/wave6/wave6-trace.h
> new file mode 100644
> index 0000000000000..430f0847310d4
> --- /dev/null
> +++ b/drivers/media/platform/chips-media/wave6/wave6-trace.h
> @@ -0,0 +1,284 @@

[ ... ]

> +TRACE_EVENT(wave6_vpu_dec_pic,
> +	    TP_PROTO(struct vpu_instance *inst, u32 srcidx, u32 size),
> +	    TP_ARGS(inst, srcidx, size),
> +	    TP_STRUCT__entry(__string(name, dev_name(inst->dev->dev))
> +			     __field(u32, id)
> +			     __field(u32, srcidx)
> +			     __field(u32, start)
> +			     __field(u32, size)),

[ ... ]

[Severity: Low]
Should signed fields that carry negative values in wave6-trace.h be
declared as s32 (or int) instead of u32?

wave6_handle_bitstream_buffer() passes -1 for srcidx when src_buf is NULL,
wave6_vpu_dec_done's dec_poc is -1 when no frame is decoded,
wave6_vpu_enc_done's srcidx and frmidx hold negative RECON_IDX_FLAG_*
sentinels, and wave6_vpu_s_ctrl's val comes from s32 ctrl->val where
encoder controls allow negative ranges.  Declaring them u32 makes ftrace
export signed:0, so filter expressions like val < 0 use unsigned math and
binary trace readers decode negative values as large unsigned integers.

> diff --git a/drivers/media/platform/chips-media/wave6/wave6-vpu-core.c b/=
drivers/media/platform/chips-media/wave6/wave6-vpu-core.c
> index 023d1485524fa..9bb72afab9296 100644
> --- a/drivers/media/platform/chips-media/wave6/wave6-vpu-core.c
> +++ b/drivers/media/platform/chips-media/wave6/wave6-vpu-core.c

[ ... ]

> @@ -272,6 +280,12 @@ static int wave6_vpu_core_probe(struct platform_devi=
ce *pdev)
>  	if (ret)
>  		return ret;
> =20
> +	core->debugfs =3D debugfs_lookup(WAVE6_VPU_DEBUGFS_DIR, NULL);
> +	if (!IS_ERR_OR_NULL(core->debugfs))
> +		dput(core->debugfs);
> +	else
> +		core->debugfs =3D debugfs_create_dir(WAVE6_VPU_DEBUGFS_DIR, NULL);
> +
>  	ret =3D devm_pm_runtime_enable(&pdev->dev);
>  	if (ret)
>  		return ret;

[Severity: Medium]
Does this leak the /sys/kernel/debug/wave6 directory on probe failure,
device removal, or module unload?  No devm action, .remove callback, or
wave6_vpu_exit() call ever invokes debugfs_remove() on core->debugfs, and
debugfs does not clean up directories automatically on module unload.

Two concurrent core probes (for example with driver_async_probe enabled)
can also race between debugfs_lookup() and debugfs_create_dir(), leaving
the losing core with ERR_PTR(-EEXIST) in core->debugfs so
wave6_vpu_create_dbgfs_file() silently skips all debugfs files for it.

In addition, calling dput() immediately after debugfs_lookup() leaves
sibling cores holding an unreferenced dentry pointer, and flat
instance.<id> names under one global directory collide with -EEXIST across
independent Wave6 VPU devices.  Creating the top-level directory once in
wave6_vpu_init() and removing it with debugfs_remove_recursive() in
wave6_vpu_exit(), with per-core subdirectories cleaned up via devm, would
avoid both the leak and the race.

> diff --git a/drivers/media/platform/chips-media/wave6/wave6-vpu-dbg.c b/d=
rivers/media/platform/chips-media/wave6/wave6-vpu-dbg.c
> new file mode 100644
> index 0000000000000..2d894d94c4269
> --- /dev/null
> +++ b/drivers/media/platform/chips-media/wave6/wave6-vpu-dbg.c
> @@ -0,0 +1,147 @@

[ ... ]

> +	vq =3D v4l2_m2m_get_src_vq(inst->v4l2_fh.m2m_ctx);
> +	seq_printf(s, "output (%2d, %2d): fmt =3D %c%c%c%c %d x %d, %d;\n",
> +		   vb2_is_streaming(vq),
> +		   vb2_get_num_buffers(vq),

[ ... ]

> +	vq =3D v4l2_m2m_get_dst_vq(inst->v4l2_fh.m2m_ctx);
> +	seq_printf(s, "capture(%2d, %2d): fmt =3D %c%c%c%c %d x %d, %d;\n",
> +		   vb2_is_streaming(vq),
> +		   vb2_get_num_buffers(vq),

[ ... ]

[Severity: Medium]
Can calling vb2_get_num_buffers() without holding core->dev_lock cause a
use-after-free or NULL pointer dereference?

vb2_get_num_buffers() checks q->bufs_bitmap and passes it to
bitmap_weight() without locking, expecting the caller to hold vq->lock
(core->dev_lock).  While the debugfs file is active, a failing
VIDIOC_REQBUFS on a non-streaming queue frees q->bufs_bitmap:

CPU0                                CPU1
wave6_vpu_dbg_instance()            vb2_core_reqbufs() [holds dev_lock]
  vb2_get_num_buffers(vq)             vb2_core_allocated_buffers_storage()
    if (q->bufs_bitmap)               __vb2_queue_alloc() fails
                                      vb2_core_free_buffers_storage()
                                        bitmap_free(q->bufs_bitmap)
                                        q->bufs_bitmap =3D NULL
    bitmap_weight(q->bufs_bitmap, ...)  <-- use-after-free

Note that simply taking inst->dev->dev_lock in wave6_vpu_dbg_instance()
would cause an ABBA deadlock because wave6_vpu_enc_stop_streaming(),
wave6_vpu_dec_queue_setup(), and wave6_vpu_enc_start_streaming() call
debugfs_remove() while holding core->dev_lock, and debugfs_remove() waits
for active debugfs readers to finish.  Removing the debugfs file outside
core->dev_lock or using a non-deadlocking synchronization mechanism avoids
both issues.

> diff --git a/drivers/media/platform/chips-media/wave6/wave6-vpu-dec.c b/d=
rivers/media/platform/chips-media/wave6/wave6-vpu-dec.c
> index 87372bce47496..3b8562feba3e1 100644
> --- a/drivers/media/platform/chips-media/wave6/wave6-vpu-dec.c
> +++ b/drivers/media/platform/chips-media/wave6/wave6-vpu-dec.c

[ ... ]

> @@ -769,6 +776,8 @@ static void wave6_vpu_dec_handle_source_change(struct=
 vpu_instance *inst)
>  				 info->pic_width, info->pic_height,
>  				 true);
> =20
> +	trace_wave6_vpu_source_change(inst, info);
> +
>  	v4l2_event_queue_fh(&inst->v4l2_fh, &vpu_event_src_ch);
>  }

[Severity: Medium]
Can wave6_vpu_dec_handle_source_change() race with userspace ioctls when
updating inst->src_fmt, inst->dst_fmt, inst->crop, inst->scaler_info, and
colorimetry fields?

This function runs from wave6_vpu_core_irq_thread() and M2M device_run()
without holding inst->dev->dev_lock, while ioctls such as
wave6_vpu_dec_g_fmt_cap(), wave6_vpu_dec_s_fmt_cap(), and
wave6_vpu_dec_g_selection() access those fields serialized only by
core->dev_lock.  Concurrent format or selection ioctls during sequence
header parsing or dynamic resolution change can observe torn reads or
clobbered updates.

[ ... ]

[Severity: Medium]
Should V4L2_SEL_TGT_CROP_BOUNDS in wave6_vpu_dec_g_selection() return the
full coded frame dimensions instead of inst->crop?

drivers/media/platform/chips-media/wave6/wave6-vpu-dec.c:wave6_vpu_dec_g_se=
lection() {
	...
	case V4L2_SEL_TGT_CROP:
	case V4L2_SEL_TGT_CROP_DEFAULT:
	case V4L2_SEL_TGT_CROP_BOUNDS:
	case V4L2_SEL_TGT_COMPOSE_DEFAULT:
		s->r.left =3D 0;
		s->r.top =3D 0;
		s->r.width =3D inst->src_fmt.width;
		s->r.height =3D inst->src_fmt.height;
		if (inst->crop.width && inst->crop.height)
			s->r =3D inst->crop;
		break;
	...
}

Per Documentation/userspace-api/media/v4l/dev-decoder.rst,
V4L2_SEL_TGT_CROP_BOUNDS on CAPTURE must report the coded resolution
(0, 0, src_fmt.width, src_fmt.height).  Overwriting s->r with inst->crop
breaks V4L2 stateful decoder UAPI compliance for any stream with a
conformance crop window, such as 1920x1080 coded as 1920x1088.

[ ... ]

> @@ -1604,6 +1618,8 @@ static int wave6_vpu_dec_start_streaming(struct vb2=
_queue *q, unsigned int count
>  	struct v4l2_pix_format_mplane *fmt;
>  	int ret =3D 0;
> =20
> +	trace_wave6_vpu_start_streaming(inst, V4L2_TYPE_IS_OUTPUT(q->type));
> +
>  	if (V4L2_TYPE_IS_OUTPUT(q->type)) {
>  		fmt =3D &inst->src_fmt;
>  		if (inst->state =3D=3D VPU_INST_STATE_NONE) {

[Severity: Low]
Does trace_wave6_vpu_start_streaming() record an uninitialized or stale
inst->id here and in wave6_vpu_enc_start_streaming()?

inst->id is only populated from W6_RET_INSTANCE_ID inside
wave6_vpu_dec_create_instance() and wave6_vpu_enc_create_instance(), and
is not cleared on destroy.  Emitting the event at function entry logs
inst[0] on the first STREAMON or a stale previous ID on restart,
misattributing events to another active instance.

> diff --git a/drivers/media/platform/chips-media/wave6/wave6-vpu-enc.c b/d=
rivers/media/platform/chips-media/wave6/wave6-vpu-enc.c
> index f27bed2a20658..9f7a573d03afc 100644
> --- a/drivers/media/platform/chips-media/wave6/wave6-vpu-enc.c
> +++ b/drivers/media/platform/chips-media/wave6/wave6-vpu-enc.c

[ ... ]

> @@ -817,6 +822,8 @@ static int wave6_vpu_enc_start_encode(struct vpu_inst=
ance *inst)
>  	}
>  	wave6_set_csc(inst, &pic_param);
> =20
> +	trace_wave6_vpu_enc_pic(inst, &pic_param);
> +
>  	ret =3D wave6_vpu_enc_start_one_frame(inst, &pic_param, &fail_res);
>  	if (ret) {
>  		dev_err(inst->dev->dev, "[%d] %s: fail %d\n", inst->id, __func__, ret);

[Severity: Medium]
When wave6_vpu_enc_start_one_frame() fails in wave6_vpu_enc_start_encode(),
does the error path pop the wrong buffers from the ready queues?

src_buf and dst_buf are chosen via wave6_get_valid_src_buf() and
wave6_get_valid_dst_buf(), which skip earlier consumed buffers still
queued for reordering in firmware.  Calling v4l2_m2m_dst_buf_remove() and
v4l2_m2m_src_buf_remove() pops the queue heads instead of removing the
failed dst_buf and src_buf with v4l2_m2m_*_buf_remove_by_buf(), stranding
the failed buffers while prematurely returning an in-flight buffer that
firmware may still reference for DMA.

> diff --git a/drivers/media/platform/chips-media/wave6/wave6-vpu-v4l2.c b/=
drivers/media/platform/chips-media/wave6/wave6-vpu-v4l2.c
> index 81bc79891bae1..7f6b017e2786a 100644
> --- a/drivers/media/platform/chips-media/wave6/wave6-vpu-v4l2.c
> +++ b/drivers/media/platform/chips-media/wave6/wave6-vpu-v4l2.c
> @@ -7,6 +7,7 @@
> =20
>  #include "wave6-vpu.h"
>  #include "wave6-vpu-core.h"
> +#include "wave6-trace.h"
> =20
>  void wave6_update_pix_fmt(struct v4l2_pix_format_mplane *pix_mp,
>  			  unsigned int width,

[Severity: Medium]
Does wave6_update_pix_fmt() leave compressed CAPTURE buffers undersized
after an encoder OUTPUT resolution increase?

For compressed formats where v4l2_format_info() returns NULL,
wave6_update_pix_fmt() only computes sizeimage =3D width * height when
sizeimage is 0.  Because wave6_vpu_open_enc() initializes inst->dst_fmt
to 416x240 (99840 bytes), a later VIDIOC_S_FMT on OUTPUT for a larger
resolution such as 3840x2160 leaves dst_fmt sizeimage stuck at 99840 bytes,
causing W6_INT_BIT_BSBUF_ERROR failures during encoding.
wave6_vpu_enc_try_fmt_cap() also accepts arbitrarily small non-zero
sizeimage values without minimum clamping.

> @@ -217,6 +218,8 @@ void wave6_vpu_set_instance_state(struct vpu_instance=
 *inst,
>  	if (!wave6_vpu_valid_instance_transition(inst, state))
>  		return;
> =20
> +	trace_wave6_vpu_set_state(inst, state);
> +
>  	dev_dbg(inst->dev->dev, "[%d] %s -> %s\n",
>  		inst->id,
>  		wave6_vpu_instance_state_name(inst->state),

[Severity: High]
Can the unlocked v4l2_m2m_for_each_dst_buf() and
v4l2_m2m_for_each_src_buf() loops traverse a ready queue while VIDIOC_QBUF
modifies it?

Those macros expand directly to list_for_each_entry() without taking
rdy_spinlock, whereas v4l2_m2m_buf_queue() appends entries under
rdy_spinlock.  wave6_get_dst_buf_by_addr() (from the IRQ thread),
wave6_vpu_check_fb_available() (from job_ready()),
wave6_vpu_get_consumed_fb_num(), wave6_vpu_dec_handle_dst_buffer() (which
also sleeps on hardware registration inside the loop),
wave6_get_valid_src_buf(), and wave6_get_valid_dst_buf() all traverse
rdy_queue without holding rdy_spinlock or dev_lock, which can observe torn
list pointers and cause list corruption or a kernel oops.

[Severity: Medium]
Can a late interrupt after a timeout in wave6_vpu_wait_interrupt() leave a
stale completion in inst->irq_done?

wave6_vpu_wait_interrupt() only calls reinit_completion(&inst->irq_done)
on the success path, and none of its callers (wave6_update_seq_param(),
wave6_vpu_dec_seek_header(), or wave6_vpu_enc_initialize_instance())
reinitialize inst->irq_done before issuing a command:

CPU0                                CPU1 (irq_thread)
wave6_update_seq_param()
  wave6_vpu_enc_issue_seq_change()
  wave6_vpu_wait_interrupt()
    wait_for_completion_timeout()
    returns -ETIMEDOUT
                                    wave6_vpu_core_irq_thread()
                                      complete(&inst->irq_done)
wave6_update_seq_param() [next job]
  wave6_vpu_enc_issue_seq_change()
  wave6_vpu_wait_interrupt()
    consumes stale completion       <-- reads stale HW registers

The next wait returns immediately before the new command completes,
causing wave6_vpu_dec_complete_seq_init() or
wave6_vpu_enc_complete_seq_init() to read stale or inconsistent hardware
result registers.  Calling reinit_completion(&inst->irq_done) before
issuing each command avoids stale completions.

[Severity: High]
Can wave6_vpu_device_run_timeout() race with wave6_vpu_finish_job() and
call v4l2_m2m_job_finish() twice?

wave6_vpu_finish_job() uses asynchronous cancel_delayed_work() without
checking whether wave6_vpu_device_run_timeout() is already running, and
the timeout worker finishes the job without aborting hardware or
synchronizing with the IRQ completion path:

CPU0 (irq_thread)                   CPU1 (kworker)
finish_process()                    wave6_vpu_device_run_timeout()
  wave6_vpu_finish_job()              removes src/dst bufs (ERROR)
    cancel_delayed_work()             vb2_queue_error()
    v4l2_m2m_job_finish()
    [next M2M job starts]
                                      v4l2_m2m_job_finish()  <-- duplicate

The second v4l2_m2m_job_finish() can prematurely finish a newly started
job while hardware is still executing it; conversely, if the timeout runs
first, buffers are returned while hardware is still active and a late
interrupt later runs finish_process(), risking M2M state corruption or DMA
use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796632836.gi=
t.nas.chung@chipsnmedia.com?part=3D8
