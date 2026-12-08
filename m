Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749104;
	b=ipNwhCxvC8tippv7/NLrf7vSW8JoDhCryHQX0EFaCYNN4X7NL4WoQCbaFdUneqS72Mof
	 IaJZqJ0GwitKX0c8rIGpkn19UVdjGjbd+fNRT594z9Xx/lRxVGdimmffO0H0FaA9OkxqK
	 tRG6PhAhG1rimpUHx1jbZ+eBYAHBfUlS6VZ6Ui6yakrZkJb50I7XWuwVT/rnNIkxPiAy8
	 N3j8zLl76GQIDi2nmvuqIMrh+13GT6y/7Z3QDP56LyQ6UWBRRhqVQjVQHjJGNQJNi3kD7
	 Cr89mZcLlHlg0oCaV4yOKGDKLQ18ZaNjwJE1vz5OIxv024kLAJHeaU5/LHXyiGadgOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749104;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jnY8C0JgEbdpEWk7oc5VZ0zcuau/ijzbVBR6XDI1hNw=;
	b=pQ1MyKBbj4rbbc7Gg0MqyFe2S0qjxn05XS1aSdOQhVQCU6kyeysb0AztXryotazCUkwT
	 0yAem3yOaHediWjxtAii/kxTPp/RY/YtNB66v2TkDHftaWvQSACkSbsjNg0HDv2ankqrE
	 ylXLYJzgQzC5PdjxEMvWikHc7lGzOxAmpnx4k2HWA18Dw7Q4au6gcC0J/8B/4rIi0L4G2
	 x2Yc/IT4IuBxXHkGTvHGAKnYtuw+vGwjINcR3Wl1fI4E5chuAbXX37uIBIN+AlgTN824g
	 y2gZ+iNRobcE3hdc+F4gTQxQhy5lfC6QDxS+wOKXY6/ckvpgxTqmwe5T7KU3r+vtwbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=CVG+Gu6X;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E66FA606A33E
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 16:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E66FA606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=CVG+Gu6X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796749102;
	bh=GKuqGezWdec6QVcNmpGHEt3Msoo98sOAcGysfLT0WOE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=CVG+Gu6XmEaS/AcrZZIxjOt6zzF1Zs0/oh2lYEqtEhODbuufYOOfIolQa2BPn93mJ
	 8iRydP+IpusvJuq4Ko9dnXIkU3E57xyt2eO8vWH+BK5fTsMQoqo/yEAw71ZLgbcl4e
	 7liKaFfl8z0PoOVgZx3RV662PQAFY26VahrIuBztKKlDJNWdu4fI+fezn7oXwRAwLQ
	 pdW8EP7yYD9xeEM8fMmCdd5vL8hBLhmPOsQ0T991CvkvdUV0BXaCjN/imOffo9Mtb3
	 CYkO+6GdFCFcOCNQcJbgf2axh+cTKLyTy3+j6M7qtTdMeQVQoob4OLXt2M2UFYu9Vt
	 grlRH9G9WHS0Q==
Received: from benjamin-XPS-13-9310.home (unknown [100.64.1.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: benjamin.gaignard)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 13C3717E1286;
	Tue, 08 Dec 2026 17:58:22 +0100 (CET)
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
Subject: [PATCH v1 3/4] media: verisilicon: g1: rework mpeg2 codec
Date: Tue,  8 Dec 2026 17:58:09 +0100
Message-ID: <20261208165810.58657-4-benjamin.gaignard@collabora.com>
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

Signed-off-by: Benjamin Gaignard <benjamin.gaignard@collabora.com>
---
 .../verisilicon/hantro_g1_mpeg2_dec.c         | 204 ++++++------------
 .../platform/verisilicon/hantro_g1_regs.h     |  27 +++
 2 files changed, 89 insertions(+), 142 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro_g1_mpeg2_dec.c b/drivers/media/platform/verisilicon/hantro_g1_mpeg2_dec.c
index cddb8dbee1762..87932dd92728a 100644
--- a/drivers/media/platform/verisilicon/hantro_g1_mpeg2_dec.c
+++ b/drivers/media/platform/verisilicon/hantro_g1_mpeg2_dec.c
@@ -12,71 +12,6 @@
 #include "hantro_hw.h"
 #include "hantro_g1_regs.h"
 
-#define G1_SWREG(nr)			((nr) * 4)
-
-#define G1_REG_RLC_VLC_BASE		G1_SWREG(12)
-#define G1_REG_DEC_OUT_BASE		G1_SWREG(13)
-#define G1_REG_REFER0_BASE		G1_SWREG(14)
-#define G1_REG_REFER1_BASE		G1_SWREG(15)
-#define G1_REG_REFER2_BASE		G1_SWREG(16)
-#define G1_REG_REFER3_BASE		G1_SWREG(17)
-#define G1_REG_QTABLE_BASE		G1_SWREG(40)
-
-#define G1_REG_DEC_AXI_RD_ID(v)		(((v) << 24) & GENMASK(31, 24))
-#define G1_REG_DEC_TIMEOUT_E(v)		((v) ? BIT(23) : 0)
-#define G1_REG_DEC_STRSWAP32_E(v)	((v) ? BIT(22) : 0)
-#define G1_REG_DEC_STRENDIAN_E(v)	((v) ? BIT(21) : 0)
-#define G1_REG_DEC_INSWAP32_E(v)	((v) ? BIT(20) : 0)
-#define G1_REG_DEC_OUTSWAP32_E(v)	((v) ? BIT(19) : 0)
-#define G1_REG_DEC_DATA_DISC_E(v)	((v) ? BIT(18) : 0)
-#define G1_REG_DEC_LATENCY(v)		(((v) << 11) & GENMASK(16, 11))
-#define G1_REG_DEC_CLK_GATE_E(v)	((v) ? BIT(10) : 0)
-#define G1_REG_DEC_IN_ENDIAN(v)		((v) ? BIT(9) : 0)
-#define G1_REG_DEC_OUT_ENDIAN(v)	((v) ? BIT(8) : 0)
-#define G1_REG_DEC_ADV_PRE_DIS(v)	((v) ? BIT(6) : 0)
-#define G1_REG_DEC_SCMD_DIS(v)		((v) ? BIT(5) : 0)
-#define G1_REG_DEC_MAX_BURST(v)		(((v) << 0) & GENMASK(4, 0))
-
-#define G1_REG_DEC_MODE(v)		(((v) << 28) & GENMASK(31, 28))
-#define G1_REG_RLC_MODE_E(v)		((v) ? BIT(27) : 0)
-#define G1_REG_PIC_INTERLACE_E(v)	((v) ? BIT(23) : 0)
-#define G1_REG_PIC_FIELDMODE_E(v)	((v) ? BIT(22) : 0)
-#define G1_REG_PIC_B_E(v)		((v) ? BIT(21) : 0)
-#define G1_REG_PIC_INTER_E(v)		((v) ? BIT(20) : 0)
-#define G1_REG_PIC_TOPFIELD_E(v)	((v) ? BIT(19) : 0)
-#define G1_REG_FWD_INTERLACE_E(v)	((v) ? BIT(18) : 0)
-#define G1_REG_FILTERING_DIS(v)		((v) ? BIT(14) : 0)
-#define G1_REG_WRITE_MVS_E(v)		((v) ? BIT(12) : 0)
-#define G1_REG_DEC_AXI_WR_ID(v)		(((v) << 0) & GENMASK(7, 0))
-
-#define G1_REG_PIC_MB_WIDTH(v)		(((v) << 23) & GENMASK(31, 23))
-#define G1_REG_PIC_MB_HEIGHT_P(v)	(((v) << 11) & GENMASK(18, 11))
-#define G1_REG_ALT_SCAN_E(v)		((v) ? BIT(6) : 0)
-#define G1_REG_TOPFIELDFIRST_E(v)	((v) ? BIT(5) : 0)
-
-#define G1_REG_STRM_START_BIT(v)	(((v) << 26) & GENMASK(31, 26))
-#define G1_REG_QSCALE_TYPE(v)		((v) ? BIT(24) : 0)
-#define G1_REG_CON_MV_E(v)		((v) ? BIT(4) : 0)
-#define G1_REG_INTRA_DC_PREC(v)		(((v) << 2) & GENMASK(3, 2))
-#define G1_REG_INTRA_VLC_TAB(v)		((v) ? BIT(1) : 0)
-#define G1_REG_FRAME_PRED_DCT(v)	((v) ? BIT(0) : 0)
-
-#define G1_REG_INIT_QP(v)		(((v) << 25) & GENMASK(30, 25))
-#define G1_REG_STREAM_LEN(v)		(((v) << 0) & GENMASK(23, 0))
-
-#define G1_REG_ALT_SCAN_FLAG_E(v)	((v) ? BIT(19) : 0)
-#define G1_REG_FCODE_FWD_HOR(v)		(((v) << 15) & GENMASK(18, 15))
-#define G1_REG_FCODE_FWD_VER(v)		(((v) << 11) & GENMASK(14, 11))
-#define G1_REG_FCODE_BWD_HOR(v)		(((v) << 7) & GENMASK(10, 7))
-#define G1_REG_FCODE_BWD_VER(v)		(((v) << 3) & GENMASK(6, 3))
-#define G1_REG_MV_ACCURACY_FWD(v)	((v) ? BIT(2) : 0)
-#define G1_REG_MV_ACCURACY_BWD(v)	((v) ? BIT(1) : 0)
-
-#define G1_REG_STARTMB_X(v)		(((v) << 23) & GENMASK(31, 23))
-#define G1_REG_STARTMB_Y(v)		(((v) << 15) & GENMASK(22, 15))
-
-#define G1_REG_APF_THRESHOLD(v)		(((v) << 0) & GENMASK(13, 0))
-
 static void
 hantro_g1_mpeg2_dec_set_quantisation(struct hantro_dev *vpu,
 				     struct hantro_ctx *ctx)
@@ -85,7 +20,7 @@ hantro_g1_mpeg2_dec_set_quantisation(struct hantro_dev *vpu,
 
 	q = hantro_get_ctrl(ctx, V4L2_CID_STATELESS_MPEG2_QUANTISATION);
 	hantro_mpeg2_dec_copy_qtable(ctx->mpeg2_dec.qtable.cpu, q);
-	vdpu_write_relaxed(vpu, ctx->mpeg2_dec.qtable.dma, G1_REG_QTABLE_BASE);
+	vsi_write_reg(ctx, &g1_qtable_base, ctx->mpeg2_dec.qtable.dma);
 }
 
 static void
@@ -116,7 +51,7 @@ hantro_g1_mpeg2_dec_set_buffers(struct hantro_dev *vpu, struct hantro_ctx *ctx,
 
 	/* Source bitstream buffer */
 	addr = vb2_dma_contig_plane_dma_addr(src_buf, 0);
-	vdpu_write_relaxed(vpu, addr, G1_REG_RLC_VLC_BASE);
+	vsi_write_reg(ctx, &mpeg2_strm_base, addr);
 
 	/* Destination frame buffer */
 	addr = hantro_get_dec_buf_addr(ctx, dst_buf);
@@ -125,7 +60,7 @@ hantro_g1_mpeg2_dec_set_buffers(struct hantro_dev *vpu, struct hantro_ctx *ctx,
 
 	if (pic->picture_structure == V4L2_MPEG2_PIC_BOTTOM_FIELD)
 		addr += ALIGN(ctx->dst_fmt.width, 16);
-	vdpu_write_relaxed(vpu, addr, G1_REG_DEC_OUT_BASE);
+	vsi_write_reg(ctx, &g1_dec_out_base, addr);
 
 	if (!forward_addr)
 		forward_addr = ref->luma_addr;
@@ -135,20 +70,23 @@ hantro_g1_mpeg2_dec_set_buffers(struct hantro_dev *vpu, struct hantro_ctx *ctx,
 	/* Set forward ref frame (top/bottom field) */
 	if (pic->picture_structure == V4L2_MPEG2_PIC_FRAME ||
 	    pic->picture_coding_type == V4L2_MPEG2_PIC_CODING_TYPE_B ||
-	    !second_field) {
-		vdpu_write_relaxed(vpu, forward_addr, G1_REG_REFER0_BASE);
-		vdpu_write_relaxed(vpu, forward_addr, G1_REG_REFER1_BASE);
+	    (pic->picture_structure == V4L2_MPEG2_PIC_TOP_FIELD &&
+	     pic->flags & V4L2_MPEG2_PIC_FLAG_TOP_FIELD_FIRST) ||
+	    (pic->picture_structure == V4L2_MPEG2_PIC_BOTTOM_FIELD &&
+	     !(pic->flags & V4L2_MPEG2_PIC_FLAG_TOP_FIELD_FIRST))) {
+		vsi_write_reg(ctx, &g1_refer0_base, forward_addr);
+		vsi_write_reg(ctx, &g1_refer1_base, forward_addr);
 	} else if (pic->picture_structure == V4L2_MPEG2_PIC_TOP_FIELD) {
-		vdpu_write_relaxed(vpu, forward_addr, G1_REG_REFER0_BASE);
-		vdpu_write_relaxed(vpu, ref->luma_addr, G1_REG_REFER1_BASE);
+		vsi_write_reg(ctx, &g1_refer0_base, forward_addr);
+		vsi_write_reg(ctx, &g1_refer1_base, ref->luma_addr);
 	} else if (pic->picture_structure == V4L2_MPEG2_PIC_BOTTOM_FIELD) {
-		vdpu_write_relaxed(vpu, ref->luma_addr, G1_REG_REFER0_BASE);
-		vdpu_write_relaxed(vpu, forward_addr, G1_REG_REFER1_BASE);
+		vsi_write_reg(ctx, &g1_refer0_base, ref->luma_addr);
+		vsi_write_reg(ctx, &g1_refer1_base, forward_addr);
 	}
 
 	/* Set backward ref frame (top/bottom field) */
-	vdpu_write_relaxed(vpu, backward_addr, G1_REG_REFER2_BASE);
-	vdpu_write_relaxed(vpu, backward_addr, G1_REG_REFER3_BASE);
+	vsi_write_reg(ctx, &g1_refer2_base, backward_addr);
+	vsi_write_reg(ctx, &g1_refer3_base, backward_addr);
 }
 
 int hantro_g1_mpeg2_dec_run(struct hantro_ctx *ctx)
@@ -157,7 +95,6 @@ int hantro_g1_mpeg2_dec_run(struct hantro_ctx *ctx)
 	struct vb2_v4l2_buffer *src_buf, *dst_buf;
 	const struct v4l2_ctrl_mpeg2_sequence *seq;
 	const struct v4l2_ctrl_mpeg2_picture *pic;
-	u32 reg;
 
 	src_buf = hantro_get_src_buf(ctx);
 	dst_buf = hantro_get_dst_buf(ctx);
@@ -165,6 +102,8 @@ int hantro_g1_mpeg2_dec_run(struct hantro_ctx *ctx)
 	/* Apply request controls if any */
 	hantro_start_prepare_run(ctx);
 
+	g1_dec_prepare_config(ctx);
+
 	seq = hantro_get_ctrl(ctx,
 			      V4L2_CID_STATELESS_MPEG2_SEQUENCE);
 	if (WARN_ON(!seq))
@@ -175,68 +114,50 @@ int hantro_g1_mpeg2_dec_run(struct hantro_ctx *ctx)
 	if (WARN_ON(!pic))
 		return -EINVAL;
 
-	reg = G1_REG_DEC_AXI_RD_ID(0) |
-	      G1_REG_DEC_TIMEOUT_E(1) |
-	      G1_REG_DEC_STRSWAP32_E(1) |
-	      G1_REG_DEC_STRENDIAN_E(1) |
-	      G1_REG_DEC_INSWAP32_E(1) |
-	      G1_REG_DEC_OUTSWAP32_E(1) |
-	      G1_REG_DEC_DATA_DISC_E(0) |
-	      G1_REG_DEC_LATENCY(0) |
-	      G1_REG_DEC_CLK_GATE_E(1) |
-	      G1_REG_DEC_IN_ENDIAN(1) |
-	      G1_REG_DEC_OUT_ENDIAN(1) |
-	      G1_REG_DEC_ADV_PRE_DIS(0) |
-	      G1_REG_DEC_SCMD_DIS(0) |
-	      G1_REG_DEC_MAX_BURST(16);
-	vdpu_write_relaxed(vpu, reg, G1_SWREG(2));
-
-	reg = G1_REG_DEC_MODE(5) |
-	      G1_REG_RLC_MODE_E(0) |
-	      G1_REG_PIC_INTERLACE_E(!(seq->flags & V4L2_MPEG2_SEQ_FLAG_PROGRESSIVE)) |
-	      G1_REG_PIC_FIELDMODE_E(pic->picture_structure != V4L2_MPEG2_PIC_FRAME) |
-	      G1_REG_PIC_B_E(pic->picture_coding_type == V4L2_MPEG2_PIC_CODING_TYPE_B) |
-	      G1_REG_PIC_INTER_E(pic->picture_coding_type != V4L2_MPEG2_PIC_CODING_TYPE_I) |
-	      G1_REG_PIC_TOPFIELD_E(pic->picture_structure == V4L2_MPEG2_PIC_TOP_FIELD) |
-	      G1_REG_FWD_INTERLACE_E(0) |
-	      G1_REG_FILTERING_DIS(1) |
-	      G1_REG_WRITE_MVS_E(0) |
-	      G1_REG_DEC_AXI_WR_ID(0);
-	vdpu_write_relaxed(vpu, reg, G1_SWREG(3));
-
-	reg = G1_REG_PIC_MB_WIDTH(MB_WIDTH(ctx->dst_fmt.width)) |
-	      G1_REG_PIC_MB_HEIGHT_P(MB_HEIGHT(ctx->dst_fmt.height)) |
-	      G1_REG_ALT_SCAN_E(pic->flags & V4L2_MPEG2_PIC_FLAG_ALT_SCAN) |
-	      G1_REG_TOPFIELDFIRST_E(pic->flags & V4L2_MPEG2_PIC_FLAG_TOP_FIELD_FIRST);
-	vdpu_write_relaxed(vpu, reg, G1_SWREG(4));
-
-	reg = G1_REG_STRM_START_BIT(0) |
-	      G1_REG_QSCALE_TYPE(pic->flags & V4L2_MPEG2_PIC_FLAG_Q_SCALE_TYPE) |
-	      G1_REG_CON_MV_E(pic->flags & V4L2_MPEG2_PIC_FLAG_CONCEALMENT_MV) |
-	      G1_REG_INTRA_DC_PREC(pic->intra_dc_precision) |
-	      G1_REG_INTRA_VLC_TAB(pic->flags & V4L2_MPEG2_PIC_FLAG_INTRA_VLC) |
-	      G1_REG_FRAME_PRED_DCT(pic->flags & V4L2_MPEG2_PIC_FLAG_FRAME_PRED_DCT);
-	vdpu_write_relaxed(vpu, reg, G1_SWREG(5));
-
-	reg = G1_REG_INIT_QP(1) |
-	      G1_REG_STREAM_LEN(vb2_get_plane_payload(&src_buf->vb2_buf, 0));
-	vdpu_write_relaxed(vpu, reg, G1_SWREG(6));
-
-	reg = G1_REG_ALT_SCAN_FLAG_E(pic->flags & V4L2_MPEG2_PIC_FLAG_ALT_SCAN) |
-	      G1_REG_FCODE_FWD_HOR(pic->f_code[0][0]) |
-	      G1_REG_FCODE_FWD_VER(pic->f_code[0][1]) |
-	      G1_REG_FCODE_BWD_HOR(pic->f_code[1][0]) |
-	      G1_REG_FCODE_BWD_VER(pic->f_code[1][1]) |
-	      G1_REG_MV_ACCURACY_FWD(1) |
-	      G1_REG_MV_ACCURACY_BWD(1);
-	vdpu_write_relaxed(vpu, reg, G1_SWREG(18));
-
-	reg = G1_REG_STARTMB_X(0) |
-	      G1_REG_STARTMB_Y(0);
-	vdpu_write_relaxed(vpu, reg, G1_SWREG(48));
-
-	reg = G1_REG_APF_THRESHOLD(8);
-	vdpu_write_relaxed(vpu, reg, G1_SWREG(55));
+	vsi_write_reg(ctx, &g1_timeout_e, 1);
+	vsi_write_reg(ctx, &g1_strswap32_e, 1);
+	vsi_write_reg(ctx, &g1_strendian_e, 1);
+	vsi_write_reg(ctx, &g1_inswap32_e, 1);
+	vsi_write_reg(ctx, &g1_outswap32_e, 1);
+	vsi_write_reg(ctx, &g1_clk_gate_e, 1);
+	vsi_write_reg(ctx, &g1_in_endian, 1);
+	vsi_write_reg(ctx, &g1_out_endian, 1);
+	vsi_write_reg(ctx, &g1_max_burst, 16);
+
+	vsi_write_reg(ctx, &g1_dec_mode, 5);
+	vsi_write_reg(ctx, &g1_pic_interlace_e, !(seq->flags & V4L2_MPEG2_SEQ_FLAG_PROGRESSIVE));
+	vsi_write_reg(ctx, &g1_pic_fieldmode_e, pic->picture_structure != V4L2_MPEG2_PIC_FRAME);
+	vsi_write_reg(ctx, &g1_pic_b_e, pic->picture_coding_type == V4L2_MPEG2_PIC_CODING_TYPE_B);
+	vsi_write_reg(ctx, &g1_pic_inter_e,
+		      pic->picture_coding_type != V4L2_MPEG2_PIC_CODING_TYPE_I);
+	vsi_write_reg(ctx, &g1_ref_topfield_e, pic->picture_structure == V4L2_MPEG2_PIC_TOP_FIELD);
+	vsi_write_reg(ctx, &g1_filtering_dis, 1);
+
+	vsi_write_reg(ctx, &mpeg2_pic_mb_width, MB_WIDTH(ctx->dst_fmt.width));
+	vsi_write_reg(ctx, &mpeg2_pic_mb_height_p, MB_HEIGHT(ctx->dst_fmt.height));
+	vsi_write_reg(ctx, &mpeg2_alt_scan_e, !!(pic->flags & V4L2_MPEG2_PIC_FLAG_ALT_SCAN));
+	vsi_write_reg(ctx, &mpeg2_top_field_first,
+		      !!(pic->flags & V4L2_MPEG2_PIC_FLAG_TOP_FIELD_FIRST));
+
+	vsi_write_reg(ctx, &mpeg2_qscale_type, !!(pic->flags & V4L2_MPEG2_PIC_FLAG_Q_SCALE_TYPE));
+	vsi_write_reg(ctx, &mpeg2_con_mv_e, !!(pic->flags & V4L2_MPEG2_PIC_FLAG_CONCEALMENT_MV));
+	vsi_write_reg(ctx, &mpeg2_intra_dc_prec, pic->intra_dc_precision);
+	vsi_write_reg(ctx, &mpeg2_intra_vlc_tab, !!(pic->flags & V4L2_MPEG2_PIC_FLAG_INTRA_VLC));
+	vsi_write_reg(ctx, &mpeg2_frame_pred_dct,
+		      !!(pic->flags & V4L2_MPEG2_PIC_FLAG_FRAME_PRED_DCT));
+
+	vsi_write_reg(ctx, &mpeg2_init_qp, 1);
+	vsi_write_reg(ctx, &mpeg2_stream_len, vb2_get_plane_payload(&src_buf->vb2_buf, 0));
+
+	vsi_write_reg(ctx, &mpeg2_alt_scan_flag_e, !!(pic->flags & V4L2_MPEG2_PIC_FLAG_ALT_SCAN));
+	vsi_write_reg(ctx, &mpeg2_fcode_fwd_hor, pic->f_code[0][0]);
+	vsi_write_reg(ctx, &mpeg2_fcode_fwd_ver, pic->f_code[0][1]);
+	vsi_write_reg(ctx, &mpeg2_fcode_bwd_hor, pic->f_code[1][0]);
+	vsi_write_reg(ctx, &mpeg2_fcode_bwd_ver, pic->f_code[1][1]);
+	vsi_write_reg(ctx, &mpeg2_mv_accuracy_fwd, 1);
+	vsi_write_reg(ctx, &mpeg2_mv_accuracy_bwd, 1);
+
+	vsi_write_reg(ctx, &mpeg2_apf_threshold, 8);
 
 	hantro_g1_mpeg2_dec_set_quantisation(vpu, ctx);
 	hantro_g1_mpeg2_dec_set_buffers(vpu, ctx, &src_buf->vb2_buf,
@@ -244,8 +165,7 @@ int hantro_g1_mpeg2_dec_run(struct hantro_ctx *ctx)
 					seq, pic);
 
 	hantro_end_prepare_run(ctx);
-
-	vdpu_write(vpu, G1_REG_INTERRUPT_DEC_E, G1_REG_INTERRUPT);
+	g1_dec_apply_config(ctx);
 
 	return 0;
 }
diff --git a/drivers/media/platform/verisilicon/hantro_g1_regs.h b/drivers/media/platform/verisilicon/hantro_g1_regs.h
index 46dea0d63626f..50525458be300 100644
--- a/drivers/media/platform/verisilicon/hantro_g1_regs.h
+++ b/drivers/media/platform/verisilicon/hantro_g1_regs.h
@@ -86,6 +86,12 @@ int g1_dec_apply_config(struct hantro_ctx *ctx);
 #define h264_pic_mb_height_p		G1_DEC_REG(4, 11, 0xff)
 #define h264_ref_frames			G1_DEC_REG(4,  0, 0x1f)
 
+#define mpeg2_pic_mb_width		G1_DEC_REG(4, 23, 0x1ff)
+#define mpeg2_pic_mb_height_p		G1_DEC_REG(4, 11, 0xff)
+#define mpeg2_alt_scan_e		G1_DEC_REG(4,  6, 0x01)
+#define mpeg2_top_field_first		G1_DEC_REG(4,  5, 0x01)
+#define mpeg2_pic_mb_h_ext		G1_DEC_REG(4,  0, 0x07)
+
 #define vp8_strm_start_bit		G1_DEC_REG(5, 26, 0x3f)
 #define vp8_strm1_start_bit		G1_DEC_REG(5, 18, 0x3f)
 #define vp8_boolean_value		G1_DEC_REG(5,  8, 0xff)
@@ -97,6 +103,13 @@ int g1_dec_apply_config(struct hantro_ctx *ctx);
 #define h264_ch_qp_offset_2		G1_DEC_REG(5, 14, 0x1f)
 #define h264_fieldpic_flag_e		G1_DEC_REG(5,  0, 0x01)
 
+#define mpeg2_strm_start_bit		G1_DEC_REG(5, 26, 0x3f)
+#define mpeg2_qscale_type		G1_DEC_REG(5, 24, 0x01)
+#define mpeg2_con_mv_e			G1_DEC_REG(5,  4, 0x01)
+#define mpeg2_intra_dc_prec		G1_DEC_REG(5,  2, 0x03)
+#define mpeg2_intra_vlc_tab		G1_DEC_REG(5,  1, 0x01)
+#define mpeg2_frame_pred_dct		G1_DEC_REG(5,  0, 0x01)
+
 #define vp8_stream_len_ext		G1_DEC_REG(6, 24, 0xff)
 #define vp8_stream_len			G1_DEC_REG(6,  0, 0xffffff)
 
@@ -105,6 +118,9 @@ int g1_dec_apply_config(struct hantro_ctx *ctx);
 #define h264_ch_8pix_ileav_e		G1_DEC_REG(6, 24, 0x01)
 #define h264_stream_len			G1_DEC_REG(6,  0, 0xffffff)
 
+#define mpeg2_init_qp			G1_DEC_REG(6, 25, 0x3f)
+#define mpeg2_stream_len		G1_DEC_REG(6,  0, 0xffffff)
+
 #define vp8_dct1_start_bit		G1_DEC_REG(7, 26, 0x3f)
 #define vp8_dct2_start_bit		G1_DEC_REG(7, 20, 0x3f)
 #define vp8_ch_mv_res			G1_DEC_REG(7, 13, 0x01)
@@ -163,6 +179,7 @@ int g1_dec_apply_config(struct hantro_ctx *ctx);
 
 #define vp8_strm_base			G1_DEC_REG(12, 0, 0xffffffff)
 #define h264_strm_base			G1_DEC_REG(12, 0, 0xffffffff)
+#define mpeg2_strm_base			G1_DEC_REG(12, 0, 0xffffffff)
 
 #define g1_dec_out_base			G1_DEC_REG(13, 0, 0xffffffff)
 #define g1_dpb_ilace_mode		G1_DEC_REG(13, 1, 0x01)
@@ -176,6 +193,14 @@ int g1_dec_apply_config(struct hantro_ctx *ctx);
 #define vp8_refer4_base			G1_DEC_REG(18, 0, 0xffffffff)
 #define vp8_gref_sign_bias		G1_DEC_REG(18, 0, 0x01)
 
+#define mpeg2_alt_scan_flag_e		G1_DEC_REG(18, 19, 0x01)
+#define mpeg2_fcode_fwd_hor		G1_DEC_REG(18, 15, 0x0f)
+#define mpeg2_fcode_fwd_ver		G1_DEC_REG(18, 11, 0x0f)
+#define mpeg2_fcode_bwd_hor		G1_DEC_REG(18,  7, 0x0f)
+#define mpeg2_fcode_bwd_ver		G1_DEC_REG(18,  3, 0x0f)
+#define mpeg2_mv_accuracy_fwd		G1_DEC_REG(18,  2, 0x01)
+#define mpeg2_mv_accuracy_bwd		G1_DEC_REG(18,  1, 0x01)
+
 #define g1_refer5_base			G1_DEC_REG(19, 0, 0xffffffff)
 #define vp8_refer5_base			G1_DEC_REG(19, 0, 0xffffffff)
 #define vp8_aref_sign_bias		G1_DEC_REG(19, 0, 0x01)
@@ -372,6 +397,8 @@ int g1_dec_apply_config(struct hantro_ctx *ctx);
 #define h264_refbuf2_picid		G1_DEC_REG(55, 14, 0x1f)
 #define h264_apf_threshold		G1_DEC_REG(55,  0, 0x3fff)
 
+#define mpeg2_apf_threshold		G1_DEC_REG(55,  0, 0x3fff)
+
 #define G1_REG_CONFIG					0x008
 #define     G1_REG_CONFIG_DEC_AXI_RD_ID(x)		(((x) & 0xff) << 24)
 #define     G1_REG_CONFIG_DEC_TIMEOUT_E			BIT(23)
-- 
2.53.0

