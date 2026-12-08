Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749104;
	b=eoF3lRZ/2wRxRiKNcEbD4BrrLN8DsxwYaDEkR/JTDtFoYG3ycOXgq8o1K3zyzVLHksVJ
	 SaQeImLotWG+DJpuq5wyxUHe9QiR+UfAZd6rSddzD4uEdCBmaSL/J3NZnhwWheTMMv09I
	 YykVuQyUyrnO9go/7H2pmApIo9xZ/M8h7K7qFv5RzcFxrdQ2VUfCSKW7sRE2+MW3FT4Wv
	 eix/VyktVK804sDdDZlVQfGcRxgvJQE00OnyBdEj7cN/0VtReG1z/KAymhd++5b8mpg+J
	 /BPdgZkPFmi6J3uGg7qpOgg5gH8W8E4kWdOrSSUVGj5xuVD4YyizrqGb1kePvBH9WWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749104;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MzE0THUZ+bVYwMrLU+qoWceZBUpT4njUeQSznjtQm48=;
	b=rqRs/ydIxo6ksbtZUv9aAoatDOXTESMqbGwcU+2VL3q1e2OMLzRpJ3Asyby49AkqnuPt
	 XB7oUAIGiaXgxdgYODEOii5fgqsgMvQxGSyjgqCEsTa8FU7qMGRYjsmP3tcAP9S+9qI6e
	 9wAqmBZ+JgJ81AgiLyT5+9jnCPTqr0BL/QHOu7Xk8z6vSofnejlbvdBZ0Us1Ba8/FFSzx
	 HQpadE+ijAQGfrjMXmVxuCw7TPoorOsl/vpfP+qTI6WCjGtqB4iYDSydCF84mZzDpoG6a
	 2Fll+HQ0flfwHOZockSyMZ3OKwDFrD+4x6bF6Lpq+vWV4ktHz/nX+2aTdwHnImlizRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=fCPKLH7o;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 863BE606A334
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 16:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 863BE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=fCPKLH7o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796749101;
	bh=Q/FMdFvpmFp8vxUbO5w+WqYhtRmc+mEkEDpXUANiLtY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=fCPKLH7oGwUpUCQ0mjTPiGWdxZRxg68EgyowUrBHI75h7V0HykET78t3MvDWTpGUz
	 OZGeQ+dVtby/6P0Ey3JCFytKbAKWIn1C6N1Eem62JEAKSSFc9iOPecfRDGywxVsZKS
	 7hRwRRPqKvnvjLUPf5SXoLkt5p/brbfgDDbtSpsdPw16P/EvwBZsijrTSlWmN1mbJr
	 6wt2iq7BVVnvAZhVgBZZIlo1F5NlziRdVcXa5sd/hSmQmCeoOYl/yuLwRcMxRzwwa6
	 TnNCS4RBFVTzODOjWeO844SmL6jfRDkQGxZl9mTdrB2Y6rD5qPr0EGK2iiSbUaViit
	 0koLa34eikGbg==
Received: from benjamin-XPS-13-9310.home (unknown [100.64.1.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: benjamin.gaignard)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 86FE317E11E0;
	Tue, 08 Dec 2026 17:58:21 +0100 (CET)
From: Benjamin Gaignard <benjamin.gaignard@collabora.com>
To: nicolas.dufresne@collabora.com,
	p.zabel@pengutronix.de,
	mchehab@kernel.org,
	Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com
Cc: linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kernel@collaboar.com,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>
Subject: [PATCH v1 2/4] media: verisilicon: g1: rework h264 codec
Date: Tue,  8 Dec 2026 17:58:08 +0100
Message-ID: <20261208165810.58657-3-benjamin.gaignard@collabora.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208165810.58657-1-benjamin.gaignard@collabora.com>
References: <20261208165810.58657-1-benjamin.gaignard@collabora.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The codecs implemented for G1 hardware do not use the `hantro_reg`
structure to describe registers bitflieds, unlike the codecs
developed later for G2.
This patch changes how hardware bitfields are described to unify
the coding style across the Verisilicon driver.
It also introduces a new way of programming the hardware: all values
are first written to memory and then copied to the hardware in a
single operation.
This new approach will be used in the next generation of hardware
to improve performance.

Fluster scores remains identicals:
h264 baseline 4/7
h264 constrained baseline 32/33
h264 extended 2/6
h264 main 37/89
total: 75/135

Signed-off-by: Benjamin Gaignard <benjamin.gaignard@collabora.com>
---
 .../media/platform/verisilicon/hantro_g1.c    |   2 +-
 .../platform/verisilicon/hantro_g1_h264_dec.c | 294 ++++++++++--------
 .../platform/verisilicon/hantro_g1_regs.h     | 193 +++++++++---
 3 files changed, 312 insertions(+), 177 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro_g1.c b/drivers/media/platform/verisilicon/hantro_g1.c
index 82d6c532cbb92..06e9877ab1d33 100644
--- a/drivers/media/platform/verisilicon/hantro_g1.c
+++ b/drivers/media/platform/verisilicon/hantro_g1.c
@@ -47,7 +47,7 @@ int g1_dec_apply_config(struct hantro_ctx *ctx)
 {
 	struct hantro_dev *vpu = ctx->dev;
 
-	__iowrite32_copy(vpu->dec_base, ctx->regs_mem, 50);
+	__iowrite32_copy(vpu->dec_base, ctx->regs_mem, 56);
 
 	vdpu_write(vpu, G1_REG_INTERRUPT_DEC_E, G1_REG_INTERRUPT);
 
diff --git a/drivers/media/platform/verisilicon/hantro_g1_h264_dec.c b/drivers/media/platform/verisilicon/hantro_g1_h264_dec.c
index 9d1cf1d182861..bb6c02ad809cd 100644
--- a/drivers/media/platform/verisilicon/hantro_g1_h264_dec.c
+++ b/drivers/media/platform/verisilicon/hantro_g1_h264_dec.c
@@ -15,6 +15,7 @@
 
 #include <media/v4l2-mem2mem.h>
 
+#include "hantro.h"
 #include "hantro_g1_regs.h"
 #include "hantro_hw.h"
 #include "hantro_v4l2.h"
@@ -25,180 +26,202 @@ static void set_params(struct hantro_ctx *ctx, struct vb2_v4l2_buffer *src_buf)
 	const struct v4l2_ctrl_h264_decode_params *dec_param = ctrls->decode;
 	const struct v4l2_ctrl_h264_sps *sps = ctrls->sps;
 	const struct v4l2_ctrl_h264_pps *pps = ctrls->pps;
-	struct hantro_dev *vpu = ctx->dev;
-	u32 reg;
 
 	/* Decoder control register 0. */
-	reg = G1_REG_DEC_CTRL0_DEC_AXI_AUTO;
+	vsi_write_reg(ctx, &g1_dec_axi_wr_id, 0xff);
 	if (sps->flags & V4L2_H264_SPS_FLAG_MB_ADAPTIVE_FRAME_FIELD)
-		reg |= G1_REG_DEC_CTRL0_SEQ_MBAFF_E;
+		vsi_write_reg(ctx, &g1_seq_mbaff_e, 1);
 	if (sps->profile_idc > 66) {
-		reg |= G1_REG_DEC_CTRL0_PICORD_COUNT_E;
+		vsi_write_reg(ctx, &g1_picord_count_e, 1);
 		if (dec_param->nal_ref_idc)
-			reg |= G1_REG_DEC_CTRL0_WRITE_MVS_E;
+			vsi_write_reg(ctx, &g1_write_mvs_e, 1);
 	}
 
 	if (!(sps->flags & V4L2_H264_SPS_FLAG_FRAME_MBS_ONLY) &&
 	    (sps->flags & V4L2_H264_SPS_FLAG_MB_ADAPTIVE_FRAME_FIELD ||
 	     dec_param->flags & V4L2_H264_DECODE_PARAM_FLAG_FIELD_PIC))
-		reg |= G1_REG_DEC_CTRL0_PIC_INTERLACE_E;
+		vsi_write_reg(ctx, &g1_pic_interlace_e, 1);
 	if (dec_param->flags & V4L2_H264_DECODE_PARAM_FLAG_FIELD_PIC)
-		reg |= G1_REG_DEC_CTRL0_PIC_FIELDMODE_E;
+		vsi_write_reg(ctx, &g1_pic_fieldmode_e, 1);
+
 	if (!(dec_param->flags & V4L2_H264_DECODE_PARAM_FLAG_BOTTOM_FIELD))
-		reg |= G1_REG_DEC_CTRL0_PIC_TOPFIELD_E;
-	vdpu_write_relaxed(vpu, reg, G1_REG_DEC_CTRL0);
+		vsi_write_reg(ctx, &g1_pic_topfield_e, 1);
 
 	/* Decoder control register 1. */
-	reg = G1_REG_DEC_CTRL1_PIC_MB_WIDTH(MB_WIDTH(ctx->src_fmt.width)) |
-	      G1_REG_DEC_CTRL1_PIC_MB_HEIGHT_P(MB_HEIGHT(ctx->src_fmt.height)) |
-	      G1_REG_DEC_CTRL1_REF_FRAMES(sps->max_num_ref_frames);
-	vdpu_write_relaxed(vpu, reg, G1_REG_DEC_CTRL1);
+	vsi_write_reg(ctx, &h264_pic_mb_width, MB_WIDTH(ctx->src_fmt.width));
+	vsi_write_reg(ctx, &h264_pic_mb_height_p, MB_HEIGHT(ctx->src_fmt.height));
+	vsi_write_reg(ctx, &h264_ref_frames, sps->max_num_ref_frames);
 
 	/* Decoder control register 2. */
-	reg = G1_REG_DEC_CTRL2_CH_QP_OFFSET(pps->chroma_qp_index_offset) |
-	      G1_REG_DEC_CTRL2_CH_QP_OFFSET2(pps->second_chroma_qp_index_offset);
+	vsi_write_reg(ctx, &h264_ch_qp_offset, pps->chroma_qp_index_offset);
+	vsi_write_reg(ctx, &h264_ch_qp_offset_2, pps->second_chroma_qp_index_offset);
 
 	if (pps->flags & V4L2_H264_PPS_FLAG_SCALING_MATRIX_PRESENT)
-		reg |= G1_REG_DEC_CTRL2_TYPE1_QUANT_E;
+		vsi_write_reg(ctx, &h264_type1_quant_e, 1);
 	if (!(sps->flags & V4L2_H264_SPS_FLAG_FRAME_MBS_ONLY))
-		reg |= G1_REG_DEC_CTRL2_FIELDPIC_FLAG_E;
-	vdpu_write_relaxed(vpu, reg, G1_REG_DEC_CTRL2);
+		vsi_write_reg(ctx, &h264_fieldpic_flag_e, 1);
 
 	/* Decoder control register 3. */
-	reg = G1_REG_DEC_CTRL3_START_CODE_E |
-	      G1_REG_DEC_CTRL3_INIT_QP(pps->pic_init_qp_minus26 + 26) |
-	      G1_REG_DEC_CTRL3_STREAM_LEN(vb2_get_plane_payload(&src_buf->vb2_buf, 0));
-	vdpu_write_relaxed(vpu, reg, G1_REG_DEC_CTRL3);
+	vsi_write_reg(ctx, &h264_start_code_e, 1);
+	vsi_write_reg(ctx, &h264_init_qp, pps->pic_init_qp_minus26 + 26);
+	vsi_write_reg(ctx, &h264_stream_len, vb2_get_plane_payload(&src_buf->vb2_buf, 0));
 
 	/* Decoder control register 4. */
-	reg = G1_REG_DEC_CTRL4_FRAMENUM_LEN(sps->log2_max_frame_num_minus4 + 4) |
-	      G1_REG_DEC_CTRL4_FRAMENUM(dec_param->frame_num) |
-	      G1_REG_DEC_CTRL4_WEIGHT_BIPR_IDC(pps->weighted_bipred_idc);
+	vsi_write_reg(ctx, &h264_framenum_len, sps->log2_max_frame_num_minus4 + 4);
+	vsi_write_reg(ctx, &h264_framenum, dec_param->frame_num);
+	vsi_write_reg(ctx, &h264_weight_bipr_idc, pps->weighted_bipred_idc);
+
 	if (pps->flags & V4L2_H264_PPS_FLAG_ENTROPY_CODING_MODE)
-		reg |= G1_REG_DEC_CTRL4_CABAC_E;
+		vsi_write_reg(ctx, &h264_cabac_e, 1);
 	if (sps->flags & V4L2_H264_SPS_FLAG_DIRECT_8X8_INFERENCE)
-		reg |= G1_REG_DEC_CTRL4_DIR_8X8_INFER_E;
+		vsi_write_reg(ctx, &h264_dir_8x8_infer_e, 1);
 	if (sps->profile_idc >= 100 && sps->chroma_format_idc == 0)
-		reg |= G1_REG_DEC_CTRL4_BLACKWHITE_E;
+		vsi_write_reg(ctx, &h264_blackwith_e, 1);
 	if (pps->flags & V4L2_H264_PPS_FLAG_WEIGHTED_PRED)
-		reg |= G1_REG_DEC_CTRL4_WEIGHT_PRED_E;
-	vdpu_write_relaxed(vpu, reg, G1_REG_DEC_CTRL4);
+		vsi_write_reg(ctx, &h264_weight_pred_e, 1);
 
 	/* Decoder control register 5. */
-	reg = G1_REG_DEC_CTRL5_REFPIC_MK_LEN(dec_param->dec_ref_pic_marking_bit_size) |
-	      G1_REG_DEC_CTRL5_IDR_PIC_ID(dec_param->idr_pic_id);
+	vsi_write_reg(ctx, &h264_refpic_mk_len, dec_param->dec_ref_pic_marking_bit_size);
+	vsi_write_reg(ctx, &h264_idr_pic_id, dec_param->idr_pic_id);
+
 	if (pps->flags & V4L2_H264_PPS_FLAG_CONSTRAINED_INTRA_PRED)
-		reg |= G1_REG_DEC_CTRL5_CONST_INTRA_E;
+		vsi_write_reg(ctx, &h264_const_intra_e, 1);
 	if (pps->flags & V4L2_H264_PPS_FLAG_DEBLOCKING_FILTER_CONTROL_PRESENT)
-		reg |= G1_REG_DEC_CTRL5_FILT_CTRL_PRES;
+		vsi_write_reg(ctx, &h264_filt_ctrl_pres, 1);
 	if (pps->flags & V4L2_H264_PPS_FLAG_REDUNDANT_PIC_CNT_PRESENT)
-		reg |= G1_REG_DEC_CTRL5_RDPIC_CNT_PRES;
+		vsi_write_reg(ctx, &h264_rdpic_cnt_pres, 1);
 	if (pps->flags & V4L2_H264_PPS_FLAG_TRANSFORM_8X8_MODE)
-		reg |= G1_REG_DEC_CTRL5_8X8TRANS_FLAG_E;
+		vsi_write_reg(ctx, &h264_8x8trans_flag_e, 1);
 	if (dec_param->flags & V4L2_H264_DECODE_PARAM_FLAG_IDR_PIC)
-		reg |= G1_REG_DEC_CTRL5_IDR_PIC_E;
-	vdpu_write_relaxed(vpu, reg, G1_REG_DEC_CTRL5);
+		vsi_write_reg(ctx, &h264_idr_pic_e, 1);
 
 	/* Decoder control register 6. */
-	reg = G1_REG_DEC_CTRL6_PPS_ID(pps->pic_parameter_set_id) |
-	      G1_REG_DEC_CTRL6_REFIDX0_ACTIVE(pps->num_ref_idx_l0_default_active_minus1 + 1) |
-	      G1_REG_DEC_CTRL6_REFIDX1_ACTIVE(pps->num_ref_idx_l1_default_active_minus1 + 1) |
-	      G1_REG_DEC_CTRL6_POC_LENGTH(dec_param->pic_order_cnt_bit_size);
-	vdpu_write_relaxed(vpu, reg, G1_REG_DEC_CTRL6);
-
-	/* Error concealment register. */
-	vdpu_write_relaxed(vpu, 0, G1_REG_ERR_CONC);
+	vsi_write_reg(ctx, &h264_pps_id, pps->pic_parameter_set_id);
+	vsi_write_reg(ctx, &h264_refidx0_active, pps->num_ref_idx_l0_default_active_minus1 + 1);
+	vsi_write_reg(ctx, &h264_refidx1_active, pps->num_ref_idx_l1_default_active_minus1 + 1);
+	vsi_write_reg(ctx, &h264_poc_length, dec_param->pic_order_cnt_bit_size);
 
 	/* Prediction filter tap register. */
-	vdpu_write_relaxed(vpu,
-			   G1_REG_PRED_FLT_PRED_BC_TAP_0_0(1) |
-			   G1_REG_PRED_FLT_PRED_BC_TAP_0_1(-5 & 0x3ff) |
-			   G1_REG_PRED_FLT_PRED_BC_TAP_0_2(20),
-			   G1_REG_PRED_FLT);
-
-	/* Reference picture buffer control register. */
-	vdpu_write_relaxed(vpu, 0, G1_REG_REF_BUF_CTRL);
+	vsi_write_reg(ctx, &h264_pred_bc_tap_0_0, 1);
+	vsi_write_reg(ctx, &h264_pred_bc_tap_0_1, -5 & 0x3ff);
+	vsi_write_reg(ctx, &h264_pred_bc_tap_0_2, 20);
 
 	/* Reference picture buffer control register 2. */
-	vdpu_write_relaxed(vpu, G1_REG_REF_BUF_CTRL2_APF_THRESHOLD(8),
-			   G1_REG_REF_BUF_CTRL2);
+	vsi_write_reg(ctx, &h264_apf_threshold, 8);
 }
 
 static void set_ref(struct hantro_ctx *ctx)
 {
 	const struct v4l2_h264_reference *b0_reflist, *b1_reflist, *p_reflist;
-	struct hantro_dev *vpu = ctx->dev;
-	int reg_num;
-	u32 reg;
+	static const struct hantro_reg h264_refers_nbr[] = {
+		h264_refer0_nbr,
+		h264_refer1_nbr,
+		h264_refer2_nbr,
+		h264_refer3_nbr,
+		h264_refer4_nbr,
+		h264_refer5_nbr,
+		h264_refer6_nbr,
+		h264_refer7_nbr,
+		h264_refer8_nbr,
+		h264_refer9_nbr,
+		h264_refer10_nbr,
+		h264_refer11_nbr,
+		h264_refer12_nbr,
+		h264_refer13_nbr,
+		h264_refer14_nbr,
+		h264_refer15_nbr,
+	};
+	static const struct hantro_reg h264_rlist_f[] = {
+		h264_binit_rlist_f0,
+		h264_binit_rlist_f1,
+		h264_binit_rlist_f2,
+		h264_binit_rlist_f3,
+		h264_binit_rlist_f4,
+		h264_binit_rlist_f5,
+		h264_binit_rlist_f6,
+		h264_binit_rlist_f7,
+		h264_binit_rlist_f8,
+		h264_binit_rlist_f9,
+		h264_binit_rlist_f10,
+		h264_binit_rlist_f11,
+		h264_binit_rlist_f12,
+		h264_binit_rlist_f13,
+		h264_binit_rlist_f14,
+		h264_binit_rlist_f15,
+	};
+	static const struct hantro_reg h264_rlist_b[] = {
+		h264_binit_rlist_b0,
+		h264_binit_rlist_b1,
+		h264_binit_rlist_b2,
+		h264_binit_rlist_b3,
+		h264_binit_rlist_b4,
+		h264_binit_rlist_b5,
+		h264_binit_rlist_b6,
+		h264_binit_rlist_b7,
+		h264_binit_rlist_b8,
+		h264_binit_rlist_b9,
+		h264_binit_rlist_b10,
+		h264_binit_rlist_b11,
+		h264_binit_rlist_b12,
+		h264_binit_rlist_b13,
+		h264_binit_rlist_b14,
+		h264_binit_rlist_b15,
+	};
+	static const struct hantro_reg h264_plist_f[] = {
+		h264_pinit_rlist_f0,
+		h264_pinit_rlist_f1,
+		h264_pinit_rlist_f2,
+		h264_pinit_rlist_f3,
+		h264_pinit_rlist_f4,
+		h264_pinit_rlist_f5,
+		h264_pinit_rlist_f6,
+		h264_pinit_rlist_f7,
+		h264_pinit_rlist_f8,
+		h264_pinit_rlist_f9,
+		h264_pinit_rlist_f10,
+		h264_pinit_rlist_f11,
+		h264_pinit_rlist_f12,
+		h264_pinit_rlist_f13,
+		h264_pinit_rlist_f14,
+		h264_pinit_rlist_f15,
+	};
+	static const struct hantro_reg h264_refs[] = {
+		g1_refer0_base,
+		g1_refer1_base,
+		g1_refer2_base,
+		g1_refer3_base,
+		g1_refer4_base,
+		g1_refer5_base,
+		g1_refer6_base,
+		g1_refer7_base,
+		g1_refer8_base,
+		g1_refer9_base,
+		g1_refer10_base,
+		g1_refer11_base,
+		g1_refer12_base,
+		g1_refer13_base,
+		g1_refer14_base,
+		g1_refer15_base,
+	};
 	int i;
 
-	vdpu_write_relaxed(vpu, ctx->h264_dec.dpb_valid, G1_REG_VALID_REF);
-	vdpu_write_relaxed(vpu, ctx->h264_dec.dpb_longterm, G1_REG_LT_REF);
-
-	/*
-	 * Set up reference frame picture numbers.
-	 *
-	 * Each G1_REG_REF_PIC(x) register contains numbers of two
-	 * subsequential reference pictures.
-	 */
-	for (i = 0; i < HANTRO_H264_DPB_SIZE; i += 2) {
-		reg = G1_REG_REF_PIC_REFER0_NBR(hantro_h264_get_ref_nbr(ctx, i)) |
-		      G1_REG_REF_PIC_REFER1_NBR(hantro_h264_get_ref_nbr(ctx, i + 1));
-		vdpu_write_relaxed(vpu, reg, G1_REG_REF_PIC(i / 2));
-	}
+	vsi_write_reg(ctx, &h264_refer_valid_e, ctx->h264_dec.dpb_valid);
+	vsi_write_reg(ctx, &h264_refer_lterm_e, ctx->h264_dec.dpb_longterm);
 
 	b0_reflist = ctx->h264_dec.reflists.b0;
 	b1_reflist = ctx->h264_dec.reflists.b1;
 	p_reflist = ctx->h264_dec.reflists.p;
 
 	/*
-	 * Each G1_REG_BD_REF_PIC(x) register contains three entries
-	 * of each forward and backward picture list.
-	 */
-	reg_num = 0;
-	for (i = 0; i < 15; i += 3) {
-		reg = G1_REG_BD_REF_PIC_BINIT_RLIST_F0(b0_reflist[i].index) |
-		      G1_REG_BD_REF_PIC_BINIT_RLIST_F1(b0_reflist[i + 1].index) |
-		      G1_REG_BD_REF_PIC_BINIT_RLIST_F2(b0_reflist[i + 2].index) |
-		      G1_REG_BD_REF_PIC_BINIT_RLIST_B0(b1_reflist[i].index) |
-		      G1_REG_BD_REF_PIC_BINIT_RLIST_B1(b1_reflist[i + 1].index) |
-		      G1_REG_BD_REF_PIC_BINIT_RLIST_B2(b1_reflist[i + 2].index);
-		vdpu_write_relaxed(vpu, reg, G1_REG_BD_REF_PIC(reg_num++));
-	}
-
-	/*
-	 * G1_REG_BD_P_REF_PIC register contains last entries (index 15)
-	 * of forward and backward reference picture lists and first 4 entries
-	 * of P forward picture list.
-	 */
-	reg = G1_REG_BD_P_REF_PIC_BINIT_RLIST_F15(b0_reflist[15].index) |
-	      G1_REG_BD_P_REF_PIC_BINIT_RLIST_B15(b1_reflist[15].index) |
-	      G1_REG_BD_P_REF_PIC_PINIT_RLIST_F0(p_reflist[0].index) |
-	      G1_REG_BD_P_REF_PIC_PINIT_RLIST_F1(p_reflist[1].index) |
-	      G1_REG_BD_P_REF_PIC_PINIT_RLIST_F2(p_reflist[2].index) |
-	      G1_REG_BD_P_REF_PIC_PINIT_RLIST_F3(p_reflist[3].index);
-	vdpu_write_relaxed(vpu, reg, G1_REG_BD_P_REF_PIC);
-
-	/*
-	 * Each G1_REG_FWD_PIC(x) register contains six consecutive
-	 * entries of P forward picture list, starting from index 4.
+	 * Set up reference frame picture numbers.
 	 */
-	reg_num = 0;
-	for (i = 4; i < HANTRO_H264_DPB_SIZE; i += 6) {
-		reg = G1_REG_FWD_PIC_PINIT_RLIST_F0(p_reflist[i].index) |
-		      G1_REG_FWD_PIC_PINIT_RLIST_F1(p_reflist[i + 1].index) |
-		      G1_REG_FWD_PIC_PINIT_RLIST_F2(p_reflist[i + 2].index) |
-		      G1_REG_FWD_PIC_PINIT_RLIST_F3(p_reflist[i + 3].index) |
-		      G1_REG_FWD_PIC_PINIT_RLIST_F4(p_reflist[i + 4].index) |
-		      G1_REG_FWD_PIC_PINIT_RLIST_F5(p_reflist[i + 5].index);
-		vdpu_write_relaxed(vpu, reg, G1_REG_FWD_PIC(reg_num++));
-	}
-
-	/* Set up addresses of DPB buffers. */
 	for (i = 0; i < HANTRO_H264_DPB_SIZE; i++) {
 		dma_addr_t dma_addr = hantro_h264_get_ref_buf(ctx, i);
-
-		vdpu_write_relaxed(vpu, dma_addr, G1_REG_ADDR_REF(i));
+		vsi_write_reg(ctx, &h264_refers_nbr[i], hantro_h264_get_ref_nbr(ctx, i));
+		vsi_write_reg(ctx, &h264_rlist_f[i], b0_reflist[i].index);
+		vsi_write_reg(ctx, &h264_rlist_b[i], b1_reflist[i].index);
+		vsi_write_reg(ctx, &h264_plist_f[i], p_reflist[i].index);
+		vsi_write_reg(ctx, &h264_refs[i], dma_addr);
 	}
 }
 
@@ -207,13 +230,12 @@ static void set_buffers(struct hantro_ctx *ctx, struct vb2_v4l2_buffer *src_buf)
 	const struct hantro_h264_dec_ctrls *ctrls = &ctx->h264_dec.ctrls;
 	struct vb2_v4l2_buffer *dst_buf;
 	struct hantro_decoded_buffer *dst;
-	struct hantro_dev *vpu = ctx->dev;
 	dma_addr_t src_dma, dst_dma, mv_dma;
 	size_t offset = 0;
 
 	/* Source (stream) buffer. */
 	src_dma = vb2_dma_contig_plane_dma_addr(&src_buf->vb2_buf, 0);
-	vdpu_write_relaxed(vpu, src_dma, G1_REG_ADDR_STR);
+	vsi_write_reg(ctx, &h264_strm_base, src_dma);
 
 	/* Destination (decoded frame) buffer. */
 	dst_buf = hantro_get_dst_buf(ctx);
@@ -222,7 +244,7 @@ static void set_buffers(struct hantro_ctx *ctx, struct vb2_v4l2_buffer *src_buf)
 	/* Adjust dma addr to start at second line for bottom field */
 	if (ctrls->decode->flags & V4L2_H264_DECODE_PARAM_FLAG_BOTTOM_FIELD)
 		offset = ALIGN(ctx->src_fmt.width, MB_DIM);
-	vdpu_write_relaxed(vpu, dst_dma + offset, G1_REG_ADDR_DST);
+	vsi_write_reg(ctx, &g1_dec_out_base, dst_dma + offset);
 
 	/* Higher profiles require DMV buffer appended to reference frames. */
 	if (ctrls->sps->profile_idc > 66 && ctrls->decode->nal_ref_idc) {
@@ -235,16 +257,15 @@ static void set_buffers(struct hantro_ctx *ctx, struct vb2_v4l2_buffer *src_buf)
 		if (ctrls->decode->flags & V4L2_H264_DECODE_PARAM_FLAG_BOTTOM_FIELD)
 			offset += 32 * MB_WIDTH(ctx->src_fmt.width) *
 				  MB_HEIGHT(ctx->src_fmt.height);
-		vdpu_write_relaxed(vpu, mv_dma + offset, G1_REG_ADDR_DIR_MV);
+		vsi_write_reg(ctx, &g1_dir_mv_base, mv_dma + offset);
 	}
 
 	/* Auxiliary buffer prepared in hantro_h264_dec_init(). */
-	vdpu_write_relaxed(vpu, ctx->h264_dec.priv.dma, G1_REG_ADDR_QTABLE);
+	vsi_write_reg(ctx, &g1_qtable_base, ctx->h264_dec.priv.dma);
 }
 
 int hantro_g1_h264_dec_run(struct hantro_ctx *ctx)
 {
-	struct hantro_dev *vpu = ctx->dev;
 	struct vb2_v4l2_buffer *src_buf;
 	int ret;
 
@@ -255,6 +276,8 @@ int hantro_g1_h264_dec_run(struct hantro_ctx *ctx)
 		return ret;
 	}
 
+	g1_dec_prepare_config(ctx);
+
 	/* Configure hardware registers. */
 	src_buf = hantro_get_src_buf(ctx);
 	set_params(ctx, src_buf);
@@ -264,18 +287,17 @@ int hantro_g1_h264_dec_run(struct hantro_ctx *ctx)
 	hantro_end_prepare_run(ctx);
 
 	/* Start decoding! */
-	vdpu_write_relaxed(vpu,
-			   G1_REG_CONFIG_DEC_AXI_RD_ID(0xffu) |
-			   G1_REG_CONFIG_DEC_TIMEOUT_E |
-			   G1_REG_CONFIG_DEC_OUT_ENDIAN |
-			   G1_REG_CONFIG_DEC_STRENDIAN_E |
-			   G1_REG_CONFIG_DEC_MAX_BURST(16) |
-			   G1_REG_CONFIG_DEC_OUTSWAP32_E |
-			   G1_REG_CONFIG_DEC_INSWAP32_E |
-			   G1_REG_CONFIG_DEC_STRSWAP32_E |
-			   G1_REG_CONFIG_DEC_CLK_GATE_E,
-			   G1_REG_CONFIG);
-	vdpu_write(vpu, G1_REG_INTERRUPT_DEC_E, G1_REG_INTERRUPT);
+	vsi_write_reg(ctx, &g1_axi_rd_id, 0xffu);
+	vsi_write_reg(ctx, &g1_timeout_e, 1);
+	vsi_write_reg(ctx, &g1_out_endian, 1);
+	vsi_write_reg(ctx, &g1_strendian_e, 1);
+	vsi_write_reg(ctx, &g1_max_burst, 16);
+	vsi_write_reg(ctx, &g1_outswap32_e, 1);
+	vsi_write_reg(ctx, &g1_inswap32_e, 1);
+	vsi_write_reg(ctx, &g1_strswap32_e, 1);
+	vsi_write_reg(ctx, &g1_clk_gate_e, 1);
+
+	g1_dec_apply_config(ctx);
 
 	return 0;
 }
diff --git a/drivers/media/platform/verisilicon/hantro_g1_regs.h b/drivers/media/platform/verisilicon/hantro_g1_regs.h
index f2ab5f0528aae..46dea0d63626f 100644
--- a/drivers/media/platform/verisilicon/hantro_g1_regs.h
+++ b/drivers/media/platform/verisilicon/hantro_g1_regs.h
@@ -82,14 +82,29 @@ int g1_dec_apply_config(struct hantro_ctx *ctx);
 #define vp8_pic_mb_w_ext		G1_DEC_REG(4,  3, 0x07)
 #define vp8_pic_mb_h_ext		G1_DEC_REG(4,  0, 0x07)
 
+#define h264_pic_mb_width		G1_DEC_REG(4, 23, 0x1ff)
+#define h264_pic_mb_height_p		G1_DEC_REG(4, 11, 0xff)
+#define h264_ref_frames			G1_DEC_REG(4,  0, 0x1f)
+
 #define vp8_strm_start_bit		G1_DEC_REG(5, 26, 0x3f)
 #define vp8_strm1_start_bit		G1_DEC_REG(5, 18, 0x3f)
 #define vp8_boolean_value		G1_DEC_REG(5,  8, 0xff)
 #define vp8_boolean_range		G1_DEC_REG(5,  0, 0xff)
 
+#define h264_strm_start_bit		G1_DEC_REG(5, 26, 0x3f)
+#define h264_type1_quant_e		G1_DEC_REG(5, 24, 0x01)
+#define h264_ch_qp_offset		G1_DEC_REG(5, 19, 0x1f)
+#define h264_ch_qp_offset_2		G1_DEC_REG(5, 14, 0x1f)
+#define h264_fieldpic_flag_e		G1_DEC_REG(5,  0, 0x01)
+
 #define vp8_stream_len_ext		G1_DEC_REG(6, 24, 0xff)
 #define vp8_stream_len			G1_DEC_REG(6,  0, 0xffffff)
 
+#define h264_start_code_e		G1_DEC_REG(6, 31, 0x01)
+#define h264_init_qp			G1_DEC_REG(6, 25, 0x3f)
+#define h264_ch_8pix_ileav_e		G1_DEC_REG(6, 24, 0x01)
+#define h264_stream_len			G1_DEC_REG(6,  0, 0xffffff)
+
 #define vp8_dct1_start_bit		G1_DEC_REG(7, 26, 0x3f)
 #define vp8_dct2_start_bit		G1_DEC_REG(7, 20, 0x3f)
 #define vp8_ch_mv_res			G1_DEC_REG(7, 13, 0x01)
@@ -97,20 +112,57 @@ int g1_dec_apply_config(struct hantro_ctx *ctx);
 #define vp8_init_dc_match0		G1_DEC_REG(7,  9, 0x07)
 #define vp8_init_dc_match1		G1_DEC_REG(7,  6, 0x07)
 
+#define h264_cabac_e			G1_DEC_REG(7, 31, 0x01)
+#define h264_blackwith_e		G1_DEC_REG(7, 30, 0x01)
+#define h264_dir_8x8_infer_e		G1_DEC_REG(7, 29, 0x01)
+#define h264_weight_pred_e		G1_DEC_REG(7, 28, 0x01)
+#define h264_weight_bipr_idc		G1_DEC_REG(7, 26, 0x03)
+#define h264_avs_h264_h_ext		G1_DEC_REG(7, 25, 0x01)
+#define h264_framenum_len		G1_DEC_REG(7, 16, 0x1f)
+#define h264_framenum			G1_DEC_REG(7,  0, 0xffff)
+
+#define h264_const_intra_e		G1_DEC_REG(8, 31, 0x01)
+#define h264_filt_ctrl_pres		G1_DEC_REG(8, 30, 0x01)
+#define h264_rdpic_cnt_pres		G1_DEC_REG(8, 29, 0x01)
+#define h264_8x8trans_flag_e		G1_DEC_REG(8, 28, 0x01)
+#define h264_refpic_mk_len		G1_DEC_REG(8, 17, 0x7ff)
+#define h264_idr_pic_e			G1_DEC_REG(8, 16, 0x01)
+#define h264_idr_pic_id			G1_DEC_REG(8,  0, 0xffff)
+
 #define vp8_coeffs_part_am		G1_DEC_REG(9, 24, 0x0f)
 #define vp8_stream1_len			G1_DEC_REG(9,  0, 0xffffff)
 
+#define h264_pps_id			G1_DEC_REG(9, 24, 0xff)
+#define h264_refidx1_active		G1_DEC_REG(9, 19, 0x1f)
+#define h264_refidx0_active		G1_DEC_REG(9, 14, 0x1f)
+#define h264_poc_length			G1_DEC_REG(9,  0, 0xff)
+
 #define vp8_segment_base		G1_DEC_REG(10, 0, 0xffffffff)
 #define vp8_segment_upd_e		G1_DEC_REG(10, 1, 0x01)
 #define vp8_segment_e			G1_DEC_REG(10, 0, 0x01)
 
+#define h264_pinit_rlist_f15		G1_DEC_REG(11, 25, 0x1f)
+#define h264_pinit_rlist_f14		G1_DEC_REG(11, 20, 0x1f)
+#define h264_pinit_rlist_f13		G1_DEC_REG(11, 15, 0x1f)
+#define h264_pinit_rlist_f12		G1_DEC_REG(11, 10, 0x1f)
+#define h264_pinit_rlist_f11		G1_DEC_REG(11,  5, 0x1f)
+#define h264_pinit_rlist_f10		G1_DEC_REG(11,  0, 0x1f)
+
 #define vp8_dct3_start_bit		G1_DEC_REG(11, 24, 0x3f)
 #define vp8_dct4_start_bit		G1_DEC_REG(11, 18, 0x3f)
 #define vp8_dct5_start_bit		G1_DEC_REG(11, 12, 0x3f)
 #define vp8_dct6_start_bit		G1_DEC_REG(11,  6, 0x3f)
 #define vp8_dct7_start_bit		G1_DEC_REG(11,  0, 0x3f)
 
+#define h264_pinit_rlist_f9		G1_DEC_REG(10, 25, 0x1f)
+#define h264_pinit_rlist_f8		G1_DEC_REG(10, 20, 0x1f)
+#define h264_pinit_rlist_f7		G1_DEC_REG(10, 15, 0x1f)
+#define h264_pinit_rlist_f6		G1_DEC_REG(10, 10, 0x1f)
+#define h264_pinit_rlist_f5		G1_DEC_REG(10,  5, 0x1f)
+#define h264_pinit_rlist_f4		G1_DEC_REG(10,  0, 0x1f)
+
 #define vp8_strm_base			G1_DEC_REG(12, 0, 0xffffffff)
+#define h264_strm_base			G1_DEC_REG(12, 0, 0xffffffff)
 
 #define g1_dec_out_base			G1_DEC_REG(13, 0, 0xffffffff)
 #define g1_dpb_ilace_mode		G1_DEC_REG(13, 1, 0x01)
@@ -119,22 +171,42 @@ int g1_dec_apply_config(struct hantro_ctx *ctx);
 #define g1_refer1_base			G1_DEC_REG(15, 0, 0xffffffff)
 #define g1_refer2_base			G1_DEC_REG(16, 0, 0xffffffff)
 #define g1_refer3_base			G1_DEC_REG(17, 0, 0xffffffff)
-#define g1_refer4_base			G1_DEC_REG(18, 0, 0xffffffff)
-#define g1_refer5_base			G1_DEC_REG(19, 0, 0xffffffff)
 
+#define g1_refer4_base			G1_DEC_REG(18, 0, 0xffffffff)
 #define vp8_refer4_base			G1_DEC_REG(18, 0, 0xffffffff)
 #define vp8_gref_sign_bias		G1_DEC_REG(18, 0, 0x01)
 
+#define g1_refer5_base			G1_DEC_REG(19, 0, 0xffffffff)
 #define vp8_refer5_base			G1_DEC_REG(19, 0, 0xffffffff)
 #define vp8_aref_sign_bias		G1_DEC_REG(19, 0, 0x01)
 
+#define g1_refer6_base			G1_DEC_REG(20, 0, 0xffffffff)
+#define g1_refer7_base			G1_DEC_REG(21, 0, 0xffffffff)
+
+#define g1_refer8_base			G1_DEC_REG(22, 0, 0xffffffff)
 #define vp8_dct_strm1_base		G1_DEC_REG(22, 0, 0xffffffff)
+
+#define g1_refer9_base			G1_DEC_REG(23, 0, 0xffffffff)
 #define vp8_dct_strm2_base		G1_DEC_REG(23, 0, 0xffffffff)
+
+#define g1_refer10_base			G1_DEC_REG(24, 0, 0xffffffff)
 #define vp8_dct_strm3_base		G1_DEC_REG(24, 0, 0xffffffff)
+
+#define g1_refer11_base			G1_DEC_REG(25, 0, 0xffffffff)
 #define vp8_dct_strm4_base		G1_DEC_REG(25, 0, 0xffffffff)
+
+#define g1_refer12_base			G1_DEC_REG(26, 0, 0xffffffff)
 #define vp8_dct_strm5_base		G1_DEC_REG(26, 0, 0xffffffff)
+#define h264_refer12_base		G1_DEC_REG(26, 0, 0xffffffff)
+
+#define g1_refer13_base			G1_DEC_REG(27, 0, 0xffffffff)
 #define vp8_bitpl_ctrl_base		G1_DEC_REG(27, 0, 0xffffffff)
+#define h264_refer13_base		G1_DEC_REG(27, 0, 0xffffffff)
+
+#define g1_refer14_base			G1_DEC_REG(28, 0, 0xffffffff)
 #define vp8_dct_strm6_base		G1_DEC_REG(28, 0, 0xffffffff)
+
+#define g1_refer15_base			G1_DEC_REG(29, 0, 0xffffffff)
 #define vp8_dct_strm7_base		G1_DEC_REG(29, 0, 0xffffffff)
 
 #define vp8_filt_type			G1_DEC_REG(30, 31, 0x01)
@@ -144,45 +216,73 @@ int g1_dec_apply_config(struct hantro_ctx *ctx);
 #define vp8_filt_mb_adj_2		G1_DEC_REG(30,  7, 0x7f)
 #define vp8_filt_mb_adj_3		G1_DEC_REG(30,  0, 0x7f)
 
+#define h264_refer1_nbr			G1_DEC_REG(30, 16, 0xffff)
+#define h264_refer0_nbr			G1_DEC_REG(30,  0, 0xffff)
+
 #define vp8_filt_ref_adj_0		G1_DEC_REG(31, 21, 0x7f)
 #define vp8_filt_ref_adj_1		G1_DEC_REG(31, 14, 0x7f)
 #define vp8_filt_ref_adj_2		G1_DEC_REG(31,  7, 0x7f)
 #define vp8_filt_ref_adj_3		G1_DEC_REG(31,  0, 0x7f)
 
+#define h264_refer3_nbr			G1_DEC_REG(31, 16, 0xffff)
+#define h264_refer2_nbr			G1_DEC_REG(31,  0, 0xffff)
+
 #define vp8_filt_level_0		G1_DEC_REG(32, 18, 0x3f)
 #define vp8_filt_level_1		G1_DEC_REG(32, 12, 0x3f)
 #define vp8_filt_level_2		G1_DEC_REG(32,  6, 0x3f)
 #define vp8_filt_level_3		G1_DEC_REG(32,  0, 0x3f)
 
+#define h264_refer5_nbr			G1_DEC_REG(32, 16, 0xffff)
+#define h264_refer4_nbr			G1_DEC_REG(32,  0, 0xffff)
+
 #define vp8_quant_delta_0		G1_DEC_REG(33, 27, 0x1f)
 #define vp8_quant_delta_1		G1_DEC_REG(33, 22, 0x1f)
 #define vp8_quant_0			G1_DEC_REG(33, 11, 0x7f)
 #define vp8_quant_1			G1_DEC_REG(33,  0, 0x7f)
 
+#define h264_refer7_nbr			G1_DEC_REG(33, 16, 0xffff)
+#define h264_refer6_nbr			G1_DEC_REG(33,  0, 0xffff)
+
 #define vp8_pred_bc_tap_0_3		G1_DEC_REG(34, 22, 0x3ff)
 #define vp8_pred_bc_tap_1_0		G1_DEC_REG(34, 12, 0x3ff)
 #define vp8_pred_bc_tap_1_1		G1_DEC_REG(34,  2, 0x3ff)
 
+#define h264_refer9_nbr			G1_DEC_REG(34, 16, 0xffff)
+#define h264_refer8_nbr			G1_DEC_REG(34,  0, 0xffff)
+
 #define vp8_pred_bc_tap_1_2		G1_DEC_REG(35, 22, 0x3ff)
 #define vp8_pred_bc_tap_1_3		G1_DEC_REG(35, 12, 0x3ff)
 #define vp8_pred_bc_tap_2_0		G1_DEC_REG(35,  2, 0x3ff)
 
+#define h264_refer11_nbr		G1_DEC_REG(35, 16, 0xffff)
+#define h264_refer10_nbr		G1_DEC_REG(35,  0, 0xffff)
+
 #define vp8_pred_bc_tap_2_1		G1_DEC_REG(36, 22, 0x3ff)
 #define vp8_pred_bc_tap_2_2		G1_DEC_REG(36, 12, 0x3ff)
 #define vp8_pred_bc_tap_2_3		G1_DEC_REG(36,  2, 0x3ff)
 
+#define h264_refer13_nbr		G1_DEC_REG(36, 16, 0xffff)
+#define h264_refer12_nbr		G1_DEC_REG(36,  0, 0xffff)
+
 #define vp8_pred_bc_tap_3_0		G1_DEC_REG(37, 22, 0x3ff)
 #define vp8_pred_bc_tap_3_1		G1_DEC_REG(37, 12, 0x3ff)
 #define vp8_pred_bc_tap_3_2		G1_DEC_REG(37,  2, 0x3ff)
 
+#define h264_refer15_nbr		G1_DEC_REG(37, 16, 0xffff)
+#define h264_refer14_nbr		G1_DEC_REG(37,  0, 0xffff)
+
 #define vp8_pred_bc_tap_3_3		G1_DEC_REG(38, 22, 0x3ff)
 #define vp8_pred_bc_tap_4_0		G1_DEC_REG(38, 12, 0x3ff)
 #define vp8_pred_bc_tap_4_1		G1_DEC_REG(38,  2, 0x3ff)
 
+#define h264_refer_lterm_e		G1_DEC_REG(38, 0, 0xffffffff)
+
 #define vp8_pred_bc_tap_4_2		G1_DEC_REG(39, 22, 0x3ff)
 #define vp8_pred_bc_tap_4_3		G1_DEC_REG(39, 12, 0x3ff)
 #define vp8_pred_bc_tap_5_0		G1_DEC_REG(39,  2, 0x3ff)
 
+#define h264_refer_valid_e		G1_DEC_REG(39, 0, 0xffffffff)
+
 #define g1_qtable_base			G1_DEC_REG(40, 0, 0xffffffff)
 
 #define g1_dir_mv_base			G1_DEC_REG(41, 0, 0xffffffff)
@@ -191,14 +291,35 @@ int g1_dec_apply_config(struct hantro_ctx *ctx);
 #define vp8_pred_bc_tap_5_2		G1_DEC_REG(42, 12, 0x3ff)
 #define vp8_pred_bc_tap_5_3		G1_DEC_REG(42,  2, 0x3ff)
 
+#define h264_binit_rlist_b2		G1_DEC_REG(42, 25, 0x1f)
+#define h264_binit_rlist_f2		G1_DEC_REG(42, 20, 0x1f)
+#define h264_binit_rlist_b1		G1_DEC_REG(42, 15, 0x1f)
+#define h264_binit_rlist_f1		G1_DEC_REG(42, 10, 0x1f)
+#define h264_binit_rlist_b0		G1_DEC_REG(42,  5, 0x1f)
+#define h264_binit_rlist_f0		G1_DEC_REG(42,  0, 0x1f)
+
 #define vp8_pred_bc_tap_6_0		G1_DEC_REG(43, 22, 0x3ff)
 #define vp8_pred_bc_tap_6_1		G1_DEC_REG(43, 12, 0x3ff)
 #define vp8_pred_bc_tap_6_2		G1_DEC_REG(43,  2, 0x3ff)
 
+#define h264_binit_rlist_b5		G1_DEC_REG(43, 25, 0x1f)
+#define h264_binit_rlist_f5		G1_DEC_REG(43, 20, 0x1f)
+#define h264_binit_rlist_b4		G1_DEC_REG(43, 15, 0x1f)
+#define h264_binit_rlist_f4		G1_DEC_REG(43, 10, 0x1f)
+#define h264_binit_rlist_b3		G1_DEC_REG(43,  5, 0x1f)
+#define h264_binit_rlist_f3		G1_DEC_REG(43,  0, 0x1f)
+
 #define vp8_pred_bc_tap_6_3		G1_DEC_REG(44, 22, 0x3ff)
 #define vp8_pred_bc_tap_7_0		G1_DEC_REG(44, 12, 0x3ff)
 #define vp8_pred_bc_tap_7_1		G1_DEC_REG(44,  2, 0x3ff)
 
+#define h264_binit_rlist_b8		G1_DEC_REG(44, 25, 0x1f)
+#define h264_binit_rlist_f8		G1_DEC_REG(44, 20, 0x1f)
+#define h264_binit_rlist_b7		G1_DEC_REG(44, 15, 0x1f)
+#define h264_binit_rlist_f7		G1_DEC_REG(44, 10, 0x1f)
+#define h264_binit_rlist_b6		G1_DEC_REG(44,  5, 0x1f)
+#define h264_binit_rlist_f6		G1_DEC_REG(44,  0, 0x1f)
+
 #define vp8_pred_bc_tap_7_2		G1_DEC_REG(45, 22, 0x3ff)
 #define vp8_pred_bc_tap_7_3		G1_DEC_REG(45, 12, 0x3ff)
 #define vp8_pred_tap_2_m1		G1_DEC_REG(45, 10, 0x03)
@@ -208,19 +329,49 @@ int g1_dec_apply_config(struct hantro_ctx *ctx);
 #define vp8_pred_tap_6_m1		G1_DEC_REG(45,  2, 0x03)
 #define vp8_pred_tap_6_4		G1_DEC_REG(45,  0, 0x03)
 
+#define h264_binit_rlist_b11		G1_DEC_REG(45, 25, 0x1f)
+#define h264_binit_rlist_f11		G1_DEC_REG(45, 20, 0x1f)
+#define h264_binit_rlist_b10		G1_DEC_REG(45, 15, 0x1f)
+#define h264_binit_rlist_f10		G1_DEC_REG(45, 10, 0x1f)
+#define h264_binit_rlist_b9		G1_DEC_REG(45,  5, 0x1f)
+#define h264_binit_rlist_f9		G1_DEC_REG(45,  0, 0x1f)
+
 #define vp8_quant_delta_2		G1_DEC_REG(46, 27, 0x1f)
 #define vp8_quant_delta_3		G1_DEC_REG(46, 22, 0x1f)
 #define vp8_quant_2			G1_DEC_REG(46, 11, 0x7ff)
 #define vp8_quant_3			G1_DEC_REG(46,  0, 0x7ff)
 
+#define h264_binit_rlist_b14		G1_DEC_REG(46, 25, 0x1f)
+#define h264_binit_rlist_f14		G1_DEC_REG(46, 20, 0x1f)
+#define h264_binit_rlist_b13		G1_DEC_REG(46, 15, 0x1f)
+#define h264_binit_rlist_f13		G1_DEC_REG(46, 10, 0x1f)
+#define h264_binit_rlist_b12		G1_DEC_REG(46,  5, 0x1f)
+#define h264_binit_rlist_f12		G1_DEC_REG(46,  0, 0x1f)
+
 #define vp8_quant_delta_4		G1_DEC_REG(47, 27, 0x1f)
 #define vp8_quant_4			G1_DEC_REG(47, 11, 0x7ff)
 #define vp8_quant_5			G1_DEC_REG(47,  0, 0x7ff)
 
+#define h264_pinit_rlist_f3		G1_DEC_REG(47, 25, 0x1f)
+#define h264_pinit_rlist_f2		G1_DEC_REG(47, 20, 0x1f)
+#define h264_pinit_rlist_f1		G1_DEC_REG(47, 15, 0x1f)
+#define h264_pinit_rlist_f0		G1_DEC_REG(47, 10, 0x1f)
+#define h264_binit_rlist_b15		G1_DEC_REG(47,  5, 0x1f)
+#define h264_binit_rlist_f15		G1_DEC_REG(47,  0, 0x1f)
+
 #define vp8_pred_bc_tap_0_0		G1_DEC_REG(49, 22, 0x3ff)
 #define vp8_pred_bc_tap_0_1		G1_DEC_REG(49, 12, 0x3ff)
 #define vp8_pred_bc_tap_0_2		G1_DEC_REG(49,  2, 0x3ff)
 
+#define h264_pred_bc_tap_0_0		G1_DEC_REG(49, 22, 0x3ff)
+#define h264_pred_bc_tap_0_1		G1_DEC_REG(49, 12, 0x3ff)
+#define h264_pred_bc_tap_0_2		G1_DEC_REG(49,  2, 0x3ff)
+
+#define h264_refbuf2_buf_e		G1_DEC_REG(55, 31, 0x01)
+#define h264_refbuf2_thr		G1_DEC_REG(55, 19, 0xfff)
+#define h264_refbuf2_picid		G1_DEC_REG(55, 14, 0x1f)
+#define h264_apf_threshold		G1_DEC_REG(55,  0, 0x3fff)
+
 #define G1_REG_CONFIG					0x008
 #define     G1_REG_CONFIG_DEC_AXI_RD_ID(x)		(((x) & 0xff) << 24)
 #define     G1_REG_CONFIG_DEC_TIMEOUT_E			BIT(23)
@@ -240,44 +391,6 @@ int g1_dec_apply_config(struct hantro_ctx *ctx);
 #define     G1_REG_CONFIG_DEC_ADV_PRE_DIS		BIT(6)
 #define     G1_REG_CONFIG_DEC_SCMD_DIS			BIT(5)
 #define     G1_REG_CONFIG_DEC_MAX_BURST(x)		(((x) & 0x1f) << 0)
-#define G1_REG_DEC_CTRL0				0x00c
-#define     G1_REG_DEC_CTRL0_DEC_MODE(x)		(((x) & 0xf) << 28)
-#define     G1_REG_DEC_CTRL0_RLC_MODE_E			BIT(27)
-#define     G1_REG_DEC_CTRL0_SKIP_MODE			BIT(26)
-#define     G1_REG_DEC_CTRL0_DIVX3_E			BIT(25)
-#define     G1_REG_DEC_CTRL0_PJPEG_E			BIT(24)
-#define     G1_REG_DEC_CTRL0_PIC_INTERLACE_E		BIT(23)
-#define     G1_REG_DEC_CTRL0_PIC_FIELDMODE_E		BIT(22)
-#define     G1_REG_DEC_CTRL0_PIC_B_E			BIT(21)
-#define     G1_REG_DEC_CTRL0_PIC_INTER_E		BIT(20)
-#define     G1_REG_DEC_CTRL0_PIC_TOPFIELD_E		BIT(19)
-#define     G1_REG_DEC_CTRL0_FWD_INTERLACE_E		BIT(18)
-#define     G1_REG_DEC_CTRL0_SORENSON_E			BIT(17)
-#define     G1_REG_DEC_CTRL0_REF_TOPFIELD_E		BIT(16)
-#define     G1_REG_DEC_CTRL0_DEC_OUT_DIS		BIT(15)
-#define     G1_REG_DEC_CTRL0_FILTERING_DIS		BIT(14)
-#define     G1_REG_DEC_CTRL0_WEBP_E			BIT(13)
-#define     G1_REG_DEC_CTRL0_MVC_E			BIT(13)
-#define     G1_REG_DEC_CTRL0_PIC_FIXED_QUANT		BIT(13)
-#define     G1_REG_DEC_CTRL0_WRITE_MVS_E		BIT(12)
-#define     G1_REG_DEC_CTRL0_REFTOPFIRST_E		BIT(11)
-#define     G1_REG_DEC_CTRL0_SEQ_MBAFF_E		BIT(10)
-#define     G1_REG_DEC_CTRL0_PICORD_COUNT_E		BIT(9)
-#define     G1_REG_DEC_CTRL0_DEC_AHB_HLOCK_E		BIT(8)
-#define     G1_REG_DEC_CTRL0_DEC_AXI_WR_ID(x)		(((x) & 0xff) << 0)
-/* Setting AXI ID to 0xff to get auto generated ID to avoid possible conflicts */
-#define     G1_REG_DEC_CTRL0_DEC_AXI_AUTO		G1_REG_DEC_CTRL0_DEC_AXI_WR_ID(0xff)
-#define G1_REG_DEC_CTRL1				0x010
-#define     G1_REG_DEC_CTRL1_PIC_MB_WIDTH(x)		(((x) & 0x1ff) << 23)
-#define     G1_REG_DEC_CTRL1_MB_WIDTH_OFF(x)		(((x) & 0xf) << 19)
-#define     G1_REG_DEC_CTRL1_PIC_MB_HEIGHT_P(x)		(((x) & 0xff) << 11)
-#define     G1_REG_DEC_CTRL1_MB_HEIGHT_OFF(x)		(((x) & 0xf) << 7)
-#define     G1_REG_DEC_CTRL1_ALT_SCAN_E			BIT(6)
-#define     G1_REG_DEC_CTRL1_TOPFIELDFIRST_E		BIT(5)
-#define     G1_REG_DEC_CTRL1_REF_FRAMES(x)		(((x) & 0x1f) << 0)
-#define     G1_REG_DEC_CTRL1_PIC_MB_W_EXT(x)		(((x) & 0x7) << 3)
-#define     G1_REG_DEC_CTRL1_PIC_MB_H_EXT(x)		(((x) & 0x7) << 0)
-#define     G1_REG_DEC_CTRL1_PIC_REFER_FLAG		BIT(0)
 #define G1_REG_DEC_CTRL2				0x014
 #define     G1_REG_DEC_CTRL2_STRM_START_BIT(x)		(((x) & 0x3f) << 26)
 #define     G1_REG_DEC_CTRL2_SYNC_MARKER_E		BIT(25)
-- 
2.53.0

