Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.41.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951804;
	b=KJENpo1U7A6aKStk52Bep5Zpys0ualw/LdNkDWDxQTyPbNjhHqeLLprHeh3oWRofZLDK
	 HznG7NROohux7ueHEzQnQs70+Rmbi8n+9NRpQY6emd37lv2oqUVJQJIHUiba9U3vZ+UYR
	 TelhVTh67eQXy4ubI1YmUG9hVeuAzVcHnR7lXDGD7GP3dFgKSLj0bpkOPz0R7U8jWG4u8
	 Okq4DJY2T/Mc8pGVnJIq6xwiPc0arXHK29A1Bk84Xu6vBtkP2Fcwmhhb1rcL4bgwLa7pb
	 YU8yFXrkWQiKP+3ocuKO8RykTAzZEGtQxgI8XooIfOYjyCjn6jzPNVfRxJgo8a3hutA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951804;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Spam-Score:X-Spam-Bar:X-Spam-Report;
	bh=7cchbfmZCgijdNnyEqQutqkfP3rlHq7imctIPvphdPI=;
	b=WKbNm4yJI3P55x8rA56y5Gh+Kqod+5JCJzwh5XZTMl+kVkXj+rkmwqQNaJsDqp5HMyqP
	 4yC8YFBJQPclo+vQ/CSS+bdLCK6devWXLlHX501Jiyyka6NdJt1vJgFQ123XjDtmh3kvy
	 LkdH5pur4rw72RbkhNaLElvuwmrwPrCgNmXlM2NicInMX0FaJTWOCQz3+ZgxbNQoB3A6n
	 dNNR9bZYu+Sdb/mQnDLVzNhZs7z1EPukDMR+sAllC7rcpZLo3mv932aAGgC9tEv1sJeXi
	 pJfCPLKJZ8iJcOO7arqrxschS/ew16BxvjkdCOVBvSzpVPlqpQwRvmTXG3PyN1MXiMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=emfend.at;
	spf=pass smtp.mailfrom=emfend.at;
	dkim=pass header.d=emfend.at header.i=@emfend.at header.a=rsa-sha256 header.s=mail header.b=URZwGJCc;
	arc=none smtp.remote-ip=168.119.41.54
Received: from lx20.hoststar.hosting (lx20.hoststar.hosting [168.119.41.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F77C606A334;
	Tue, 22 Dec 2026 15:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F77C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=emfend.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=emfend.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=emfend.at header.i=@emfend.at header.a=rsa-sha256 header.s=mail header.b=URZwGJCc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=emfend.at;
	 s=mail; h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=7cchbfmZCgijdNnyEqQutqkfP3rlHq7imctIPvphdPI=; b=URZwGJCcAmQWxOA2vFi2VZgp9O
	dCQ731MokS09bHztl24I2UX3HAt1ta43s2p7bQPhucXUHkiCluKG5A6U+QGJoBwhVq2j0AOxHIMjU
	e5ucjXzWe3suSZd3ff6GYsr3xIT41yigcXq99aGdSRfzHWRCsA9uYi9rNCG16VkitCYg=;
Received: from 194-208-226-106.tele.net ([194.208.226.106]:56834 helo=[127.0.1.1])
	by lx20.hoststar.hosting with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.93)
	(envelope-from <matthias.fend@emfend.at>)
	id 1xg1OV-0039st-AJ; Tue, 22 Dec 2026 16:03:15 +0100
From: Matthias Fend <matthias.fend@emfend.at>
Date: Tue, 22 Dec 2026 16:03:13 +0100
Subject: [PATCH 3/7] media: nxp: imx8-isi: fix pitch for odd widths with
 chroma subsampling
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
Message-Id: <20261222-imx8-isi-fixes-v1-3-37dda656b8e9@emfend.at>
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
 
 Content preview:  The size of the chroma planes is calculated as bytesperline
    * height / vsub, which rounds down. For NV12 with an odd height, this allocates
    only half of the last chroma line. However, the hardware wri [...] 
 
 Content analysis details:   (-1.0 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -1.0 ALL_TRUSTED            Passed through trusted hosts only via SMTP
  0.0 TVD_RCVD_IP            Message was received from an IP address
  0.0 KAM_DMARC_STATUS       Test Rule for DKIM or SPF Failure with Strict
                             Alignment (older systems)
  0.0 Local_hs_NotFromHoststar Sender is NOT hoststar.(ch|at|com)
  0.0 Local_hs_NotToHoststar Recipient is NOT hoststar.(ch|at|com)

For formats with horizontal chroma subsampling, the minimum pitch is
calculated as width * depth / 8, which is too small for an odd width:

- For NV12 and NV16, the hardware writes DIV_ROUND_UP(width, 2) chroma
  samples of two bytes each, one byte more than the pitch. Each chroma
  line overlaps the start of the next one, and the last one is written
  one byte past the end of the buffer.
- For YUYV, the last pixel needs a whole 4-byte pixel pair, two bytes
  more than the pitch. When reading YUYV, the last pixel of each line
  takes its chroma from the next line, and the last line is read past
  the end of the buffer.

When writing YUYV, the hardware writes only width * 2 bytes per line,
so the V sample of the last pixel is left unwritten for an odd width.
The correct pitch doesn't change that.

Align the width to the horizontal subsampling factor when calculating
the minimum pitch, and set the missing subsampling factor for YUYV.

This was found and tested on i.MX8MP.

Fixes: cf21f328fcaf ("media: nxp: Add i.MX8 ISI driver")
Signed-off-by: Matthias Fend <matthias.fend@emfend.at>
---
 drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
index 823246e554c8148a8e658c71b9a26688afce0c48..78385ab50e16feff4be399fbb7b35a6c598e7cb6 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
@@ -46,6 +46,7 @@ static const struct mxc_isi_format_info mxc_isi_formats[] = {
 		.mem_planes	= 1,
 		.color_planes	= 1,
 		.depth		= { 16 },
+		.hsub		= 2,
 		.encoding	= MXC_ISI_ENC_YUV,
 	}, {
 		.mbus_code	= MEDIA_BUS_FMT_YUV8_1X24,
@@ -552,12 +553,15 @@ mxc_isi_format_try(struct mxc_isi_pipe *pipe, struct v4l2_pix_format_mplane *pix
 		unsigned int bpl;
 
 		/* The pitch must be identical for all planes. */
-		if (i == 0)
+		if (i == 0) {
+			unsigned int hsub = max_t(unsigned int, fmt->hsub, 1);
+
 			bpl = clamp(plane->bytesperline,
-				    pix->width * fmt->depth[0] / 8,
+				    ALIGN(pix->width, hsub) * fmt->depth[0] / 8,
 				    65535U);
-		else
+		} else {
 			bpl = pix->plane_fmt[0].bytesperline;
+		}
 
 		plane->bytesperline = bpl;
 

-- 
2.34.1

