Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.41.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951806;
	b=MREfJUZyi6L+pbbj2qru9xvJtf8f+wzyOWLnx/gFV7wEkPfVO1DhOswE8GV40Cx0GdI0
	 JxiPHmqq6SDiqhFcijywacruxGreGZoNrcnp4IeTY6BfxdswbkeddxgrPLwySVheMvRAv
	 xpsYzGeIiC/XGG/9PgRZ+0R8JOq6p2dnB3Ukt22npsunyrFvKoY1lOcIAQrBVk1H1aKEq
	 mL+uCInFDccgOUkdrSlKtHhky3LTTFlBWPrHFvBsUz9NHo82jKCR5QmTlfNANjNXL0lCs
	 bCrrQwudILzYMDV3W5v8C3W4dL2Bs0UzCEbmAvIielEoxbF+gq8DGhlKTR7lMqeUeMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951806;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Spam-Score:X-Spam-Bar:X-Spam-Report;
	bh=b91oQvVb5Bbl9EAhTqbWZrzA5ipZxAHfLGx9nys5YBI=;
	b=FWKTe2Ca98uqsQMNDkznDjBWlEf8WqtvB5QdyP9wBTkw9RPL3AHTpVahi5uNze7NaIym
	 nl1JLAObCbPr++2d4vO+zR9S9TjDwPDKvZAi/c/QEYaTKKLkNbEnydgWvVub/CFIRqML4
	 s9JjYnUkcO+kChK17NvjK1c0v9YRoOx42EDO13QzhJk2psRiywbyUgBX0nECXGrRKnwyz
	 B+kok9bdHwq7Wjdwrt3v6ynx/qpB9X09xGW25mNFmIbjPy/gsk75Jh+P8hk/yg+nDRLvc
	 U9uy9CTNkFMBBIsumg3Ii05KyY9OQcpgOTBsk7u4CAnXvv+tZHo29GdqFJj4y47fjpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=emfend.at;
	spf=pass smtp.mailfrom=emfend.at;
	dkim=pass header.d=emfend.at header.i=@emfend.at header.a=rsa-sha256 header.s=mail header.b=hJQeM+vc;
	arc=none smtp.remote-ip=168.119.41.54
Received: from lx20.hoststar.hosting (lx20.hoststar.hosting [168.119.41.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6309606A6BB;
	Tue, 22 Dec 2026 15:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6309606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=emfend.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=emfend.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=emfend.at header.i=@emfend.at header.a=rsa-sha256 header.s=mail header.b=hJQeM+vc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=emfend.at;
	 s=mail; h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=b91oQvVb5Bbl9EAhTqbWZrzA5ipZxAHfLGx9nys5YBI=; b=hJQeM+vcoLbacAB8/4qSLkq+gj
	ZwRJoGAoEWyh02DXX65ZakydbcvXZa0QOwl5h+Y0GqrqrXYfWW7W/ckZo5ss2vk1pfgAYbvBcpDcv
	47/jHL6937d9plyggLU3sxUJnVIdqC70b0mjOgjVms0yjY8fVW0RZdCIyzd/Q/FwUiVQ=;
Received: from 194-208-226-106.tele.net ([194.208.226.106]:56834 helo=[127.0.1.1])
	by lx20.hoststar.hosting with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.93)
	(envelope-from <matthias.fend@emfend.at>)
	id 1xg1OX-0039st-64; Tue, 22 Dec 2026 16:03:17 +0100
From: Matthias Fend <matthias.fend@emfend.at>
Date: Tue, 22 Dec 2026 16:03:15 +0100
Subject: [PATCH 5/7] media: nxp: imx8-isi: m2m: fix chroma with vertical
 flip and odd heights
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-imx8-isi-fixes-v1-5-37dda656b8e9@emfend.at>
References: <20261222-imx8-isi-fixes-v1-0-37dda656b8e9@emfend.at>
In-Reply-To: <20261222-imx8-isi-fixes-v1-0-37dda656b8e9@emfend.at>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Frank Li <Frank.Li@nxp.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Jacopo Mondi <jacopo@jmondi.org>, 
 Dong Aisheng <aisheng.dong@nxp.com>, 
 Stefan Riedmueller <s.riedmueller@phytec.de>, 
 Guoniu Zhou <guoniu.zhou@nxp.com>
Cc: linux-media@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Christian Hemp <c.hemp@phytec.de>, Matthias Fend <matthias.fend@emfend.at>
X-Mailer: b4 0.14.2
X-Spam-Score: -1.0
X-Spam-Bar: -
X-Spam-Report: Spam detection software, running on the system "lx20.hoststar.hosting",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The channel stalls on input frames with a height of 4096 lines
    or more when they need scaling or color space conversion. The channel never
    signals the end of the frame and the job never completes, whi [...] 
 
 Content analysis details:   (-1.0 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -1.0 ALL_TRUSTED            Passed through trusted hosts only via SMTP
  0.0 TVD_RCVD_IP            Message was received from an IP address
  0.0 KAM_DMARC_STATUS       Test Rule for DKIM or SPF Failure with Strict
                             Alignment (older systems)
  0.0 Local_hs_NotFromHoststar Sender is NOT hoststar.(ch|at|com)
  0.0 Local_hs_NotToHoststar Recipient is NOT hoststar.(ch|at|com)

With vertical flip, the channel starts each plane at its last line. For
4:2:0 chroma, the hardware seems to calculate that line from height / 2,
rounded down. For odd heights, the chroma therefore starts one line too
high and overwrites the last luma line of NV12. For a height of 1, no
chroma is written at all.

Example with YUYV 4x3 to NV12 4x3:

  input (YUYV)             before        after
  10 a0 10 b0 10 a0 10 b0  12 12 12 12   12 12 12 12
  11 a1 11 b1 11 a1 11 b1  11 11 11 11   11 11 11 11
  12 a2 12 b2 12 a2 12 b2  a2 b2 a2 b2   10 10 10 10
                           a0 b0 a0 b0   a2 b2 a2 b2
                           00 00 00 00   a0 b0 a0 b0

Start the chroma planes one line lower for odd heights, and don't
enable vertical flip for a single line, where it has no effect.

This was found and tested on i.MX8MP.

Fixes: cf21f328fcaf ("media: nxp: Add i.MX8 ISI driver")
Signed-off-by: Matthias Fend <matthias.fend@emfend.at>
---
 drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
index 6767e3a21c3d58282be393c578ca8efc75578733..04e0f9af434def921aacf848c3a2f11bcf23fcc8 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
@@ -124,6 +124,9 @@ static void mxc_isi_m2m_device_run(void *priv)
 	struct mxc_isi_m2m *m2m = ctx->m2m;
 	struct vb2_v4l2_buffer *src_vbuf, *dst_vbuf;
 	struct mxc_isi_m2m_buffer *src_buf, *dst_buf;
+	const struct mxc_isi_m2m_ctx_queue_data *cap = &ctx->queues.cap;
+	dma_addr_t dst_addrs[ARRAY_SIZE(dst_buf->dma_addrs)];
+	bool vflip;
 
 	mxc_isi_channel_disable(m2m->pipe);
 
@@ -162,7 +165,8 @@ static void mxc_isi_m2m_device_run(void *priv)
 
 	mutex_lock(ctx->ctrls.handler.lock);
 	mxc_isi_channel_set_alpha(m2m->pipe, ctx->ctrls.alpha);
-	mxc_isi_channel_set_flip(m2m->pipe, ctx->ctrls.hflip, ctx->ctrls.vflip);
+	vflip = ctx->ctrls.vflip && cap->format.height > 1;
+	mxc_isi_channel_set_flip(m2m->pipe, ctx->ctrls.hflip, vflip);
 	mutex_unlock(ctx->ctrls.handler.lock);
 
 	src_vbuf = v4l2_m2m_next_src_buf(ctx->fh.m2m_ctx);
@@ -172,8 +176,16 @@ static void mxc_isi_m2m_device_run(void *priv)
 	dst_buf = to_isi_m2m_buffer(dst_vbuf);
 
 	mxc_isi_channel_set_inbuf(m2m->pipe, src_buf->dma_addrs[0]);
-	mxc_isi_channel_set_outbuf(m2m->pipe, dst_buf->dma_addrs, MXC_ISI_BUF1);
-	mxc_isi_channel_set_outbuf(m2m->pipe, dst_buf->dma_addrs, MXC_ISI_BUF2);
+
+	/* Workaround: vflip writes chroma a line too high for odd heights */
+	memcpy(dst_addrs, dst_buf->dma_addrs, sizeof(dst_addrs));
+	if (vflip && cap->info->vsub > 1 && cap->format.height & 1) {
+		for (unsigned int i = 1; i < cap->info->color_planes; i++)
+			dst_addrs[i] += cap->format.plane_fmt[0].bytesperline;
+	}
+
+	mxc_isi_channel_set_outbuf(m2m->pipe, dst_addrs, MXC_ISI_BUF1);
+	mxc_isi_channel_set_outbuf(m2m->pipe, dst_addrs, MXC_ISI_BUF2);
 
 	mxc_isi_channel_enable(m2m->pipe);
 

-- 
2.34.1

