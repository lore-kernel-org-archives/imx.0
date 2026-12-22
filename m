Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.41.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951804;
	b=yzij193hPPisnsWHOBxm7nr3cnBtQSXoBk0YMu0K0RXQjKrdiQhEIzjVHJYkbLkNcAdm
	 XaWurEW9Q9vP5elqaCM7zyg/3+qOUWbJb+LawyZDq7+ghqG/asvLKHZvPsrGGUKycUhBg
	 frfIdkRCkXhluOK3oI9UyGU7pkyFz7ryjEWzFo5LAsSxzd8RlD6hp4f9lBjIiVrOdJVTo
	 t7SHT87ymk6lJrE1w9tw0tFWJH/qXL21dMDuShL3DhyzIC88KUHzmmucvz5b2sOdwNx55
	 DoMUVzpQSuYRzkN5fiWeN/Iep6doRRi5egG3e0+JdQCUXwx/QnLlAm0lHsoPStiC6Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951804;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Spam-Score:X-Spam-Bar:X-Spam-Report;
	bh=I0L7QMv5N0IhWses0Nh7SYBwp8BVI4emz48vlbO7ISs=;
	b=g/M3CO2LFWszzUxuc/eqx0a0ItKzyG2dw6EfFakMGr/Bq9ISR/5M1HBcAG/rrZLzwtcL
	 gWJAh4QnhhQD67Ck/af5TGJ8d20gBfETDQP+nXGs7+3yW+R51YIUzds0Xor3u8f+rx36c
	 C50jpk9Fz6cfrbDySXsXs3M4mF4mweItV3C3C4RC9xDcvavV2jTkV7+npKzXYOnKIxjEh
	 qiRqtHE90wNtcLQ3neGgyskvaF5y+gpbGeHQSnVISF9LoiNimf55Khz2+LWxd3Pde9Pp6
	 H/W7f4GjzaGLiZow146YacdKs3S+VdXH5lmjPK0/KFyNFefXZmhqUnB3QlL5G27aQgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=emfend.at;
	spf=pass smtp.mailfrom=emfend.at;
	dkim=pass header.d=emfend.at header.i=@emfend.at header.a=rsa-sha256 header.s=mail header.b=MVXzV8Qh;
	arc=none smtp.remote-ip=168.119.41.54
Received: from lx20.hoststar.hosting (lx20.hoststar.hosting [168.119.41.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F71D606A31A;
	Tue, 22 Dec 2026 15:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F71D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=emfend.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=emfend.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=emfend.at header.i=@emfend.at header.a=rsa-sha256 header.s=mail header.b=MVXzV8Qh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=emfend.at;
	 s=mail; h=Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Message-Id:Date:Subject:From:Sender:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=I0L7QMv5N0IhWses0Nh7SYBwp8BVI4emz48vlbO7ISs=; b=MVXzV8QhB7DXJ9EF89Rr/8oG8t
	1oFnprUb/9HDVBnKATvYFQWuAndJwk7nAuLZ8ZBf+VB8zeV4tCRZ1STI7E4GwSBPV7jrwJTsc3b+5
	uP6h5j5ixlfrGLzk30sdgW7t2MFSW+f427D/IKngNDMGJsvPAAuXl8T9C6zFKS4JFLrI=;
Received: from 194-208-226-106.tele.net ([194.208.226.106]:56834 helo=[127.0.1.1])
	by lx20.hoststar.hosting with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.93)
	(envelope-from <matthias.fend@emfend.at>)
	id 1xg1OS-0039st-OZ; Tue, 22 Dec 2026 16:03:13 +0100
From: Matthias Fend <matthias.fend@emfend.at>
Subject: [PATCH 0/7] media: nxp: imx8-isi: fix various issues
Date: Tue, 22 Dec 2026 16:03:10 +0100
Message-Id: <20261222-imx8-isi-fixes-v1-0-37dda656b8e9@emfend.at>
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
X-B4-Tracking: v=1; b=H4sIAC6RKmsC/x2LSQqAMAwAv1JyNqCRun1FPNQaNQertCBC8e8Gj
 8PMZEgchRMMJkPkW5KcQaEqDPjdhY1RFmWgkpqKiFCOp0PNcJWHE3aeW9dbu9p6Bp2uyL/QZ5z
 e9wMqPNcQYAAAAA==
X-Change-ID: 20261222-imx8-isi-fixes-8ce7a955f53b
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
X-Spam-Score: 
X-Spam-Bar: 
X-Spam-Report: 

This series fixes several issues in the i.MX8 ISI driver, mostly in
the mem2mem path.

I ran into some of them while using the mem2mem device. To test my
fixes, I let AI create a test tool [1], which checks the output byte
by byte for many formats, sizes and controls. The tool found even more
issues, and this series attempts to fix all of them.

I couldn't find documentation for some of the IP core behavior
involved, so I tried to figure it out by hardware tests.

One limitation remains: with odd widths, the channel doesn't write the
V sample of the last pixel of YUYV lines (see "media: nxp: imx8-isi:
fix pitch for odd widths with chroma subsampling"). It might be simpler
to avoid odd dimensions altogether, but that might break existing use
cases.

Tested on i.MX8MP only, as I have no access to other SoCs with this
ISI.

[1] https://github.com/emfend/isi-m2m-test

Signed-off-by: Matthias Fend <matthias.fend@emfend.at>
---
Matthias Fend (7):
      media: nxp: imx8-isi: m2m: chain channels only once for all contexts
      media: nxp: imx8-isi: fix chroma plane size for odd heights
      media: nxp: imx8-isi: fix pitch for odd widths with chroma subsampling
      media: nxp: imx8-isi: m2m: limit processed frames to 4095 lines
      media: nxp: imx8-isi: m2m: fix chroma with vertical flip and odd heights
      media: nxp: imx8-isi: m2m: reject horizontal flip with odd widths
      media: nxp: imx8-isi: m2m: honor data_offset of source buffers

 .../media/platform/nxp/imx8-isi/imx8-isi-core.h    |  1 +
 drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c | 64 ++++++++++++++++++----
 .../media/platform/nxp/imx8-isi/imx8-isi-video.c   | 20 +++++--
 3 files changed, 68 insertions(+), 17 deletions(-)
---
base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
change-id: 20261222-imx8-isi-fixes-8ce7a955f53b

Best regards,
-- 
Matthias Fend <matthias.fend@emfend.at>

