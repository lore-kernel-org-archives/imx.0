Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692143;
	b=GM7eA1LZDB/XOF3in5DfC5olXZnUPRjuofoO6BzFQzTlVxva5QTwf1k5ILLE54BYLXQ9
	 QoIjUDF7xlTn5pAolHgSpm9HqDHtxWKSIcn84Fs+KGV2kxNgMzPnlyT2UbNG+7f7ozPo5
	 JnKO0f3cxIA/xndaXGYwNTMi4TDTy+25jKlpZ0NHd9fAiy8wUp0O+cd0RwS75lR7+6K+d
	 RNcEEb6m/f1yyMchq/A2MJ8vEiyMn2AEupaZWr6l+f6r/JphjNKmX2Qkb+iQhDmxcis3T
	 OZJnNcYlLhLT5vaw5H32V6H5IA0QZ0iRyaX9fdXOpTOtBe82rYFSpF92AIXe+LxC1dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692143;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/uFWf5j+qOWWHtAlhVIbxju5NntBaq/n25ZaSgFZUds=;
	b=tnMjEEgDvzaKGUXWcqYfJnZfRIiQrdEaiv2RMGxpOhpfPjvTXMtHysqGKvP7ejECVnGW
	 9c9OcmyKMAtnTfReP9Cw9LKtZR0EQ5hr16vN3CwkRn7gD9gNVQY6K91Ln1UhINaz85yQh
	 9lbVirWPoqTbX+spCbv28fArFNnYZ8OMPht7SDcMR6SEzBbImDw3gN7NaWS+JGndXVvEG
	 KbP3KsCc/RM78IueU5T1t4qhi2U4femspZh5Sm+qb/OXYULDV7H5c+bZ+Ni5aJJZYqqH+
	 Rn/DiKBUGwS1eZO4wwU+bX6WL7liXuYZWg5YVELLbM8NtxIaODsGCHZWqXla6TlVkqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Mry/w3Er";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE780606A31D;
	Tue,  8 Dec 2026 01:09:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mry/w3Er
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 112E61F0092B;
	Tue,  8 Dec 2026 01:09:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692143;
	bh=/uFWf5j+qOWWHtAlhVIbxju5NntBaq/n25ZaSgFZUds=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Mry/w3Er69ScKdApEDUdeqKt0/uYmMjPmtd4SPN0A/oX5TQFA/hmS91tQPNIy9yXF
	 lsOCyqmehNdZjD4HhMFRfZWZ0MV91pk6xde0dMve1RQWHwu+Efb42Z+ujpiaryhBsc
	 s2ZXZb3lFE4VhaIhtADpOQDERZTJnbU9su9e1pwuYc58vkbAyLm5GJlN0JU0SAtHuG
	 /SgWfG1fJVBvfuIVYk3HVKw1kS+lqY7fMOpgRA9BxZHUpQddqUCjebQ4sIbKIKY0FQ
	 h5Mw2yBqojXyiCFS9JCSvmbP9Ps3qBQJ0cOjamosPofQ1iFameyzErYoLQFuPf+2tV
	 wHTtybLEp1OvA==
Message-ID: <sashiko-outbox-255512@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 04/11] media: chips-media: wave6: Add Wave6 decoder
 firmware interface
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nas Chung" <nas.chung@chipsnmedia.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <a194a42985639eef254459cab29b12d0d74a5b3b.1796632836.git.nas.chung@chipsnmedia.com>
References: <cover.1796632836.git.nas.chung@chipsnmedia.com>
 <a194a42985639eef254459cab29b12d0d74a5b3b.1796632836.git.nas.chung@chipsnmedia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 01:09:02 +0000
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] media: wave6: get_chroma_format_idc() maps
  FORMAT_YUV444_24BIT to YUV400
- [Medium] media: wave6: order-3 GFP_KERNEL alloc under hw_lock in
  wave6_vpu_dec_open()
- [Low] media: wave6: stale disp_pic_width/height in
  wave6_vpu_dec_get_output_info()
- [Low] media: wave6: duplicate POC branches in
  wave6_vpu_dec_get_output_info()
- [Low] media: wave6: unqueried W6_RET_DEC_BS_RD_PTR read in
  wave6_vpu_dec_get_rd_ptr()
- [Low] media: wave6: dec_output_info ctu_size bitfield truncates CTU
  size to 0
- [Low] media: wave6: wave6_dec_get_display_buffer() matches empty slots
  on zero addr
- [Low] media: wave6: signed int size in
  wave6_vpu_dec_update_bitstream_buffer()
--

commit 5bf9eb29072dec318b3afd956399986323d78935
Author: Nas Chung <nas.chung@chipsnmedia.com>

media: chips-media: wave6: Add Wave6 decoder firmware interface

This commit adds the low-level firmware interface layer for the Wave6 video
decoder, including MMIO register definitions, error codes, and helper
functions for instance lifecycle, sequence initialization, frame buffer
registration, and picture decoding.

> diff --git a/drivers/media/platform/chips-media/wave6/wave6-hw.c b/driver=
s/media/platform/chips-media/wave6/wave6-hw.c
> index 1c6ac5292d9a5..847ec409c3d10 100644
> --- a/drivers/media/platform/chips-media/wave6/wave6-hw.c
> +++ b/drivers/media/platform/chips-media/wave6/wave6-hw.c

[ ... ]

> +static int wave6_dec_get_display_buffer(struct vpu_instance *inst, dma_a=
ddr_t addr)
> +{
> +	struct dec_info *p_dec_info =3D &inst->codec_info->dec_info;
> +
> +	for (int i =3D 0; i < WAVE6_MAX_FBS; i++) {
> +		if (p_dec_info->disp_buf[i].buf_y =3D=3D addr)
> +			return i;
> +	}
> +
> +	return -1;
> +}

[Severity: Low]
Can wave6_dec_get_display_buffer() return an empty slot when addr is 0?

wave6_dec_set_display_buffer() and wave6_dec_remove_display_buffer() use
buf_y =3D=3D 0 as the empty-slot sentinel.  If W6_RET_DEC_DECODED_ADDR or
W6_RET_DEC_DISPLAY_ADDR is 0 while its flag is set (for example on a decode
error), this matches the first unused slot instead of returning -1 and
overwrites or reads stale metadata in dec_out_info[].  Returning -1 when
!addr avoids the collision.

[ ... ]

> +	case FORMAT_444:
> +	case FORMAT_444_P10_16BIT_MSB:
> +	case FORMAT_444_P10_16BIT_LSB:
> +	case FORMAT_444_P10_32BIT_MSB:
> +	case FORMAT_444_P10_32BIT_LSB:
> +		return C_FMT_IDC_YUV444;
> +	case FORMAT_400:
> +	case FORMAT_400_P10_16BIT_MSB:
> +	case FORMAT_400_P10_16BIT_LSB:
> +	case FORMAT_400_P10_32BIT_MSB:
> +	case FORMAT_400_P10_32BIT_LSB:
> +	case FORMAT_YUV444_24BIT:
> +		return C_FMT_IDC_YUV400;

[Severity: Medium]
Should FORMAT_YUV444_24BIT return C_FMT_IDC_YUV444 instead of
C_FMT_IDC_YUV400?

In commit "media: chips-media: wave6: Add Wave6 m2m encoder", V4L2_PIX_FMT_=
NV24
and V4L2_PIX_FMT_NV42 both use FORMAT_YUV444_24BIT.  In commit "media:
chips-media: wave6: Add Wave6 encoder firmware interface",
wave6_gen_enc_pic_reg() relies on get_chroma_format_idc() returning
C_FMT_IDC_YUV444 to double stride_c when downsampling to 4:2:0 and to progr=
am
ENC_PIC_SRC_FMT_C_FMT_IDC.

Returning C_FMT_IDC_YUV400 skips that stride_c adjustment and programs the
source chroma format as monochrome unless the firmware specifically expects
C_FMT_IDC_YUV400 for this format.

[ ... ]

> +	if (inst->std =3D=3D W_HEVC_DEC) {
> +		info->decoded_poc =3D -1;
> +		info->display_poc =3D -1;
> +		if (decoded_idx >=3D 0)
> +			info->decoded_poc =3D vpu_read_reg_relaxed(inst->dev, W6_RET_DEC_PIC_=
POC);
> +	} else if (inst->std =3D=3D W_AVC_DEC) {
> +		info->decoded_poc =3D -1;
> +		info->display_poc =3D -1;
> +		if (decoded_idx >=3D 0)
> +			info->decoded_poc =3D vpu_read_reg_relaxed(inst->dev, W6_RET_DEC_PIC_=
POC);
> +	}

[Severity: Low]
This isn't a bug, but both branches here are identical and can be combined
into a single check for W_HEVC_DEC or W_AVC_DEC.

[ ... ]

> +	if (decoded_idx >=3D 0 && decoded_idx < WAVE6_MAX_FBS)
> +		p_dec_info->dec_out_info[decoded_idx].decoded_poc =3D info->decoded_po=
c;
> +
> +	if (disp_idx >=3D 0 && disp_idx < WAVE6_MAX_FBS) {
> +		info->display_poc =3D p_dec_info->dec_out_info[disp_idx].decoded_poc;
> +		info->disp_pic_width =3D p_dec_info->dec_out_info[disp_idx].dec_pic_wi=
dth;
> +		info->disp_pic_height =3D p_dec_info->dec_out_info[disp_idx].dec_pic_h=
eight;
> +	}
> +
> +	info->sequence_no =3D p_dec_info->seq_info.sequence_no;
> +	if (decoded_idx >=3D 0 && decoded_idx < WAVE6_MAX_FBS)
> +		p_dec_info->dec_out_info[decoded_idx] =3D *info;

[Severity: Low]
Are info->disp_pic_width and info->disp_pic_height stale when disp_idx equa=
ls
decoded_idx?

When a frame is decoded and displayed immediately (such as an initial IDR or
zero-reorder stream), p_dec_info->dec_out_info[decoded_idx] only has
decoded_poc updated before disp_idx is read, so dec_pic_width and
dec_pic_height are still 0 or left over from a prior frame.  Those values a=
re
then copied into info and cached back into dec_out_info[decoded_idx].

In addition, wave6_vpu_dec_reset_frame_buffer_info() clears disp_buf[] with=
out
clearing dec_out_info[], leaving stale dimensions across resolution changes.

> diff --git a/drivers/media/platform/chips-media/wave6/wave6-vpuapi.c b/dr=
ivers/media/platform/chips-media/wave6/wave6-vpuapi.c
> new file mode 100644
> index 0000000000000..e5e67a0a42afc
> --- /dev/null
> +++ b/drivers/media/platform/chips-media/wave6/wave6-vpuapi.c

[ ... ]

> +int wave6_vpu_dec_open(struct vpu_instance *inst, struct dec_open_param =
*pop)
> +{
> +	struct vpu_core_device *core =3D inst->dev;
> +	struct dec_info *p_dec_info;
> +	int ret;
> +
> +	guard(mutex)(&core->hw_lock);
> +
> +	if (!wave6_vpu_is_init(core))
> +		return -ENODEV;
> +
> +	inst->codec_info =3D kzalloc_obj(*inst->codec_info);
> +	if (!inst->codec_info)
> +		return -ENOMEM;

[Severity: Medium]
Can this kzalloc_obj() under core->hw_lock stall active streams and the
threaded IRQ handler?

Because struct dec_info embeds dec_out_info[WAVE6_MAX_FBS] (31 full 616-byte
struct dec_output_info entries), sizeof(*inst->codec_info) is around 20 KB =
on
64-bit platforms, requiring an order-3 physically contiguous GFP_KERNEL
allocation.  Under memory pressure or fragmentation, direct reclaim and
compaction while holding core->hw_lock blocks all active instances on that
core as well as wave6_vpu_core_irq_thread(), risking frame drops and watchd=
og
timeouts.

Only decoded_poc, dec_pic_width, and dec_pic_height are ever read back from
dec_out_info[], so storing just those fields per slot or allocating outside
core->hw_lock avoids both the order-3 allocation and holding the lock across
reclaim.

[ ... ]

> +void wave6_vpu_dec_get_bitstream_buffer(struct vpu_instance *inst,
> +					dma_addr_t *p_rd_ptr,
> +					dma_addr_t *p_wr_ptr)
> +{
> +	struct dec_info *p_dec_info =3D &inst->codec_info->dec_info;
> +	dma_addr_t rd_ptr;
> +	dma_addr_t wr_ptr;
> +
> +	guard(mutex)(&inst->dev->hw_lock);
> +
> +	rd_ptr =3D wave6_vpu_dec_get_rd_ptr(inst);
> +	wr_ptr =3D p_dec_info->stream_wr_ptr;
> +
> +	if (p_rd_ptr)
> +		*p_rd_ptr =3D rd_ptr;
> +	if (p_wr_ptr)
> +		*p_wr_ptr =3D wr_ptr;
> +}

[Severity: Low]
Could wave6_vpu_dec_get_bitstream_buffer() return clobbered register data in
*p_rd_ptr?

wave6_vpu_dec_get_rd_ptr() reads W6_RET_DEC_BS_RD_PTR (offset 0x30C) direct=
ly
without issuing a W6_QUERY_OPT_GET_RESULT query for inst.  Offset 0x30C is
shared with other commands and instances (such as W6_CMD_DEC_SET_DISP_Y_BASE
and W6_CMD_DEC_PIC_SEC_AXI), so calling this outside a GET_RESULT query
returns unrelated register contents.

Similarly, wave6_vpu_dec_complete_seq_init() still calls
wave6_vpu_dec_get_rd_ptr() and overwrites p_dec_info->seq_info even when
wave6_vpu_dec_get_seq_info() fails before completing the query.

> +
> +int wave6_vpu_dec_update_bitstream_buffer(struct vpu_instance *inst, int=
 size)
> +{
> +	struct dec_info *p_dec_info =3D &inst->codec_info->dec_info;
> +	dma_addr_t wr_ptr;
> +	dma_addr_t rd_ptr;
> +
> +	wr_ptr =3D p_dec_info->stream_wr_ptr;
> +	rd_ptr =3D p_dec_info->stream_rd_ptr;
> +
> +	if (size > 0) {
> +		if (wr_ptr < rd_ptr && rd_ptr <=3D wr_ptr + size)
> +			return -EINVAL;
> +
> +		wr_ptr +=3D size;
> +
> +		p_dec_info->stream_wr_ptr =3D wr_ptr;
> +		p_dec_info->stream_rd_ptr =3D rd_ptr;
> +	}
> +
> +	p_dec_info->stream_end =3D size =3D=3D 0;
> +
> +	return 0;
> +}

[Severity: Low]
Should the size parameter be unsigned (such as size_t or u32) instead of in=
t?

Because wave6_update_pix_fmt() does not cap plane_fmt[0].sizeimage for
compressed OUTPUT formats, an unsigned payload larger than INT_MAX passed
from wave6_handle_bitstream_buffer() wraps to a negative size here.  That
skips advancing stream_wr_ptr, clears stream_end, and silently returns 0 so
firmware receives an empty range.

> diff --git a/drivers/media/platform/chips-media/wave6/wave6-vpuapi.h b/dr=
ivers/media/platform/chips-media/wave6/wave6-vpuapi.h
> index ea3ebdbb69eb3..d01b714f572bc 100644
> --- a/drivers/media/platform/chips-media/wave6/wave6-vpuapi.h
> +++ b/drivers/media/platform/chips-media/wave6/wave6-vpuapi.h

[ ... ]

> +	u32 release_disp_frame_num: 5;
> +	u32 disp_frame_num: 5;
> +	u32 ctu_size: 2;

[Severity: Low]
Does the 2-bit ctu_size bitfield unconditionally truncate info->ctu_size to=
 0?

DEC_PIC_TYPE_CTU_SIZE() in wave6-regdefine.h shifts 16 left by a 2-bit fiel=
d,
producing 16, 32, 64, or 128, all of which have 0 in their low 2 bits.
Assigning that value to ctu_size in wave6_vpu_dec_get_output_info() always
stores 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796632836.gi=
t.nas.chung@chipsnmedia.com?part=3D4
