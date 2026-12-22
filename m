Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.41.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951804;
	b=m8qJLA+hT1WfWFbahRVeLNAictnmPt3cjprQ6svn/rARJLRJT0Pn7eClhXGoQxjQ7/1F
	 9xHSqcO5y7LNhGw1Q9tiboQ0nXpN/oDWzsyhmoBg+4HqIUeoQrfea4MalMyabq6GEYt6g
	 XrOKxNx62mOXrhv7F/MKKrbpaKkuriXVpXtVkbHrSHkVyw4RVgrdtpe1HpPkZ1b3iQbBh
	 NvOva06INqsHEA2m8pTHG4N0fxhVGT+oOeMD9OI1MaGbNFx1BVw67KYCE15KttMtqZxRa
	 Y2udHu4YDIit67nkOF3nHcPRQzgwzUFsArJKMpdxCf2bUuz3tIQvhP8T1dm+PV1SMDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951804;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Spam-Score:X-Spam-Bar:X-Spam-Report;
	bh=y1bKNav1nKJ0I9xK0kxc6kHaAjR1ni0Htgnby8uuOP4=;
	b=yXn2oiwct/my74uxSx7P/8Gca05zwN4AaOL5yLWg/Nmb8tLb05yzWQLotDEeXFnKPJOa
	 eAwN+Jlv/4lQYBBDpP3OKA0VP8BL9GYBnsw79KDMqILRhKAPA4ajuPjSDfAHyZysqFhn5
	 zu3cCLWGI55+OCDlfUIwp7U5gTvwCy219edtT/o2c+A50IKXwByq4H1RFoLPmlkOmr7ka
	 u4ASD27j/yVxSenYvO6DNVuPbF5zNCW43olmrvEXasOYlSGmJt3qovBWmRlNdJXwnTk7s
	 0E7bAEB1AAJyZSSlsHPKv/5J1qiQx1n3i6ml3A30mPk/k78pRIbcCZevXaMSn064YkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=emfend.at;
	spf=pass smtp.mailfrom=emfend.at;
	dkim=pass header.d=emfend.at header.i=@emfend.at header.a=rsa-sha256 header.s=mail header.b=mUQFn5JO;
	arc=none smtp.remote-ip=168.119.41.54
Received: from lx20.hoststar.hosting (lx20.hoststar.hosting [168.119.41.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F80C606A336;
	Tue, 22 Dec 2026 15:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F80C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=emfend.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=emfend.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=emfend.at header.i=@emfend.at header.a=rsa-sha256 header.s=mail header.b=mUQFn5JO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=emfend.at;
	 s=mail; h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=y1bKNav1nKJ0I9xK0kxc6kHaAjR1ni0Htgnby8uuOP4=; b=mUQFn5JO1mm27eRXsJNaP6cDkr
	M8B3O4vu5kgCbyLOQRjv9pE6JqAI/v2u4UqugH4fZW9ONOKiFrNMMc3YUSSYWqrjtQ0tXw7Taq2GG
	QnLtG6a6klsdeZH4xN3FaK5vvlSQwSDT/gMT/z+FzEYpkPl5fMlRYzhE3AuLRoROFM04=;
Received: from 194-208-226-106.tele.net ([194.208.226.106]:56834 helo=[127.0.1.1])
	by lx20.hoststar.hosting with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.93)
	(envelope-from <matthias.fend@emfend.at>)
	id 1xg1OU-0039st-Fm; Tue, 22 Dec 2026 16:03:14 +0100
From: Matthias Fend <matthias.fend@emfend.at>
Date: Tue, 22 Dec 2026 16:03:12 +0100
Subject: [PATCH 2/7] media: nxp: imx8-isi: fix chroma plane size for odd
 heights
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
Message-Id: <20261222-imx8-isi-fixes-v1-2-37dda656b8e9@emfend.at>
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
 
 Content preview:  When the input image is wider than 2048 pixels, the mem2mem
    device chains the next channel to use its line buffer. The chain is shared
    by all contexts and reference counted with chained_count, but mxc [...] 
 
 Content analysis details:   (-1.0 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -1.0 ALL_TRUSTED            Passed through trusted hosts only via SMTP
  0.0 TVD_RCVD_IP            Message was received from an IP address
  0.0 KAM_DMARC_STATUS       Test Rule for DKIM or SPF Failure with Strict
                             Alignment (older systems)
  0.0 Local_hs_NotFromHoststar Sender is NOT hoststar.(ch|at|com)
  0.0 Local_hs_NotToHoststar Recipient is NOT hoststar.(ch|at|com)

The size of the chroma planes is calculated as bytesperline * height /
vsub, which rounds down. For NV12 with an odd height, this allocates
only half of the last chroma line. However, the hardware writes
DIV_ROUND_UP(height, 2) chroma lines, as required by the format, and
thus writes up to half a line past the end of the buffer.

Calculate the number of chroma lines with DIV_ROUND_UP().

This was found and tested on i.MX8MP.

Fixes: cf21f328fcaf ("media: nxp: Add i.MX8 ISI driver")
Signed-off-by: Matthias Fend <matthias.fend@emfend.at>
---
 drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
index af91bd65b2c102f2b6c43eaec5f3d5d76af4edf1..823246e554c8148a8e658c71b9a26688afce0c48 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
@@ -561,9 +561,11 @@ mxc_isi_format_try(struct mxc_isi_pipe *pipe, struct v4l2_pix_format_mplane *pix
 
 		plane->bytesperline = bpl;
 
-		plane->sizeimage = plane->bytesperline * pix->height;
-		if (i >= 1)
-			plane->sizeimage /= fmt->vsub;
+		if (i == 0)
+			plane->sizeimage = plane->bytesperline * pix->height;
+		else
+			plane->sizeimage = plane->bytesperline *
+					   DIV_ROUND_UP(pix->height, fmt->vsub);
 	}
 
 	/*

-- 
2.34.1

