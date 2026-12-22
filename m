Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.41.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951807;
	b=xY6Woq9rq3qxFnkzZIsd/uhFul/SD2uEffWm85TnjLuvnyeEf4k9Pt2tQGaRx6QH8SZh
	 hQKzH5zNWXMh/f9gNKQl19At3tpl8s7AZEWcyruVYHLBsmNF5wvZEYQLMwiILb9B02kVF
	 rNuyGlmZkJvD6M+YjDHuCwVKTsqPMi6agcyvSObN0JL2FzaxL08BKiLz4PPgSy8HH4gLI
	 uWsJYZ+NIxmUGuV8qnHY1MDX9rgiSpDTO3LO/vFHdsgbbxW1xSjTk5l7yXHGdufpWCusI
	 Dh0toktgYIcC2T7mTAjKOMiCtpxgmrZYaW3fkL2YSLM6Re0ljbPRn7YRNmfwXDxGuRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951807;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Spam-Score:X-Spam-Bar:X-Spam-Report;
	bh=UuDbaW9BXRQFbb96b1EKZErxF7lcyra6BeQjVPOSWSI=;
	b=LVXPkgHeg7VHCcbNIEWkvmBVIZ/Z0cODAkhLK+ULogP0xdJUEId62qKkB8oLXmn31gZC
	 F6rza4d3ZtYUjkIvK3JmFyo6tmS71OX8R8X3udmBhunqmE80QMJa0U67kfrCl5vqXIgxv
	 HAgzGxicfYqAgeQFF+0cY005QsA5FWNw2EwX36HyPJdyndD+H5knPHS5ocCwd6Y0J3Ck6
	 BSOW5M3s04jfJfGe7MHn4OKizAAAKU+FV5+kZY7DlI7yv0JNfrYIp3iddruHqIzzlZf91
	 cTnpfVAQnOEOwcvKSyNalPE888ClSlyxAK/xHkSzjohTfMM6p6o9GVuwmgSthf2r1ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=emfend.at;
	spf=pass smtp.mailfrom=emfend.at;
	dkim=pass header.d=emfend.at header.i=@emfend.at header.a=rsa-sha256 header.s=mail header.b=ZcQ2aPXc;
	arc=none smtp.remote-ip=168.119.41.54
Received: from lx20.hoststar.hosting (lx20.hoststar.hosting [168.119.41.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4688660A2611;
	Tue, 22 Dec 2026 15:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4688660A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=emfend.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=emfend.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=emfend.at header.i=@emfend.at header.a=rsa-sha256 header.s=mail header.b=ZcQ2aPXc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=emfend.at;
	 s=mail; h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=UuDbaW9BXRQFbb96b1EKZErxF7lcyra6BeQjVPOSWSI=; b=ZcQ2aPXcFhb7yWqJILNL3y2Swt
	7wa1BzJ2jf7U61dLq+GeE/0/hku0vjUSaYWfeZjGY/1KcV9+yggYheJV7Jj5vYmpAkgF3WWPoiyXS
	mBexJwyi8cO+URzVL9elMqCWOUdmPxvmwKUtRm0C338E0vKqKy/UFsUFDZt8HLvqMhXM=;
Received: from 194-208-226-106.tele.net ([194.208.226.106]:56834 helo=[127.0.1.1])
	by lx20.hoststar.hosting with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.93)
	(envelope-from <matthias.fend@emfend.at>)
	id 1xg1OZ-0039st-1g; Tue, 22 Dec 2026 16:03:19 +0100
From: Matthias Fend <matthias.fend@emfend.at>
Date: Tue, 22 Dec 2026 16:03:17 +0100
Subject: [PATCH 7/7] media: nxp: imx8-isi: m2m: honor data_offset of source
 buffers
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
Message-Id: <20261222-imx8-isi-fixes-v1-7-37dda656b8e9@emfend.at>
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
 
 Content preview:  With horizontal flip and an odd width, the channel doesn't
    write horizontally subsampled chroma correctly. In tests, chroma samples
   were lost and the remaining ones shifted by one sample, depending on [...]
    
 
 Content analysis details:   (-1.0 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -1.0 ALL_TRUSTED            Passed through trusted hosts only via SMTP
  0.0 TVD_RCVD_IP            Message was received from an IP address
  0.0 KAM_DMARC_STATUS       Test Rule for DKIM or SPF Failure with Strict
                             Alignment (older systems)
  0.0 Local_hs_NotFromHoststar Sender is NOT hoststar.(ch|at|com)
  0.0 Local_hs_NotToHoststar Recipient is NOT hoststar.(ch|at|com)

The driver ignores the data_offset of source buffers, so the channel
always reads the frame from the start of the buffer.

Add data_offset to the read address. As it is part of the payload,
include it in the buffer size check and in the payload.

Fixes: cf21f328fcaf ("media: nxp: Add i.MX8 ISI driver")
Signed-off-by: Matthias Fend <matthias.fend@emfend.at>
---
 drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c   | 3 ++-
 drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c | 2 ++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
index 6886ffeea71c6166fbf0d2b608291ba8d7a4918d..29c727e4fe8d94421ab5d840900d41ec24d3fe73 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
@@ -175,7 +175,8 @@ static void mxc_isi_m2m_device_run(void *priv)
 	src_buf = to_isi_m2m_buffer(src_vbuf);
 	dst_buf = to_isi_m2m_buffer(dst_vbuf);
 
-	mxc_isi_channel_set_inbuf(m2m->pipe, src_buf->dma_addrs[0]);
+	mxc_isi_channel_set_inbuf(m2m->pipe, src_buf->dma_addrs[0] +
+				  src_vbuf->vb2_buf.planes[0].data_offset);
 
 	/* Workaround: vflip writes chroma a line too high for odd heights */
 	memcpy(dst_addrs, dst_buf->dma_addrs, sizeof(dst_addrs));
diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
index 78385ab50e16feff4be399fbb7b35a6c598e7cb6..685a94dcd301a4acbe2ebb985d526223a33a0169 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
@@ -977,6 +977,8 @@ int mxc_isi_video_buffer_prepare(struct mxc_isi_dev *isi, struct vb2_buffer *vb2
 	for (i = 0; i < info->mem_planes; i++) {
 		unsigned long size = pix->plane_fmt[i].sizeimage;
 
+		size += vb2->planes[i].data_offset;
+
 		if (vb2_plane_size(vb2, i) < size) {
 			dev_err(isi->dev, "User buffer too small (%ld < %ld)\n",
 				vb2_plane_size(vb2, i), size);

-- 
2.34.1

