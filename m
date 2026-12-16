Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380196;
	b=GjrA61bNqbyARfQpHiC56AdnJuh9Jkj2WUi5b9Zyqsi70zATx3tppoBlq0z3/hBL3d7a
	 x4PQ7fl54Skf8fowE2piwXOXaB9jRAjoktqs2LlLH2jDaY9V/+xhoD8ZY3KiWKc9S2EH1
	 MqKu9T7hg6Dl1hSBecg32LMULyB2JwruaJkdJpyX6+cn17y8UKuQDyVCzOOEQPIUguV2N
	 27HVVxYgRhfeSEuLz3sJzy1QlpgGlZR/JPswOh5QLNSaTWS/aH74yvULpQbzHRR34CFgH
	 zpIPW8YWUT1K4sjLOupMJNTkcGi8WxGU8oYL5UBybk9U6nwM/lSfMqYqLL07h1lq8Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380196;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=vOMDiatla8yQZSk1ksz1I6yj8zi7bBUWkHjJOj1Wh3A=;
	b=xKQNu3LRg9igkR/Zj1TprSYpB9H5s10zph9NMPBT5le3xVl5KRFgDHJusoHisNRfc8rS
	 qQfbOVqW3eeOoj3klndJJlUlVC29RPlNu1dL0o6cZTR5tyS1v3FQGem8ABz502tL1CDeb
	 cd17cY0sHmsHwPYok7uZRbVNnLzE37WT0cVSy/k+0UhRrtA+mtH3UgJveqfhXCW+9qoE/
	 FKkQA5wAHUGyTMoj3buYq4sb6VIeZQD5Apn8eI1sFMvhMQukuGeedg/T0mfoxvNQPCxjk
	 Apvhi5iqOJdYdoKkUuasSzfFm6GYYS5QjQ9bSqK60aEcEZ+mpL+i5FdBrI9wd4K6VMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Nlct/AfJ";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74733606A327
	for <imx@lists.linux.dev>; Wed, 16 Dec 2026 00:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74733606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Nlct/AfJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797380194;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=vOMDiatla8yQZSk1ksz1I6yj8zi7bBUWkHjJOj1Wh3A=;
	b=Nlct/AfJgWGQt/JlMwQr5KSUfhZMjba3uh58VTXeK0j+HcSCvrSqEt94uKySixrg/Q/duy
	wSwrDzXuFuyLiVa1/4upijjXtMCVOOVBSm+dypjhBLiAnQJkLEd2IjGX3OIXV/uhXz1zND
	qLkMbFT8e8LBsosWOQZvFZNxsNHYsy4=
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-104-K6e83aYYNu6fqnxvkDFRgA-1; Wed, 16 Dec 2026 00:16:32 +0000
X-MC-Unique: K6e83aYYNu6fqnxvkDFRgA-1
X-Mimecast-MFC-AGG-ID: K6e83aYYNu6fqnxvkDFRgA_1797380192
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38355b03cb8so1403196eec.0
        for <imx@lists.linux.dev>; Tue, 15 Dec 2026 16:16:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380191; x=1797984991;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vOMDiatla8yQZSk1ksz1I6yj8zi7bBUWkHjJOj1Wh3A=;
        b=V5yg2oG40WsIzxyxJ+uVTvnTd32zYWgTkIsBWx5sHNf/falnk2miJ3GXOYvjlBB5xi
         GtYD0o10w5X69YtHuBxiuCuKiXFPu2wv0LA5SsBC9aZYCSQtAI43SNFfL0teGeFpWz1I
         9Bgq8Ru9S4e14ISe/jLf65xHXCS7q0/3tek3j60xItC4uHP/cTHmEZEjZuak6EpIrHG3
         EQ4QHuHe4twIYb1+wUyRcyCriLc2sgkU6yNSSGxrAaw7yGYE4mg7DMh2M7mAhLKfw5VZ
         JY2L424eiLo8oChnCNmAbG/AAPoCxfz0qFthGoUBHbmDPJbx6CEYqJfAoNfmdWz7fLuf
         rwjw==
X-Forwarded-Encrypted: i=1; AL+hErHjMtpWe/lUVfFsWxER3LzdVUIt0Y4dgNNGBlEfR4mlVyyjc5PXMt5DyaHIEkIYqv8c5kw=@lists.linux.dev
X-Gm-Message-State: AB4q+uHXSFIwxcTRCgrGJAi/r0XQHPdnKiE+XgdVzWoqO3XbM/JTyAh+
	ysca8sboLrVWzAcv7zTTmyAzEjdBWdx6mgcYIXbohMwE5JX8Fdser8i33VAY9G2vTe9Si8JzROv
	CQnAyuvKru2hx1uJsKGeURkKR4YdcZBdnNfkimytK4ice5LsbzfDEgQ==
X-Gm-Gg: AZFdTZcE7D/WTDz2ehuS7l7moZ+jzBDaG8ungq7HOZY1BfqCjjy5Y+24x/J9HJr/PFE
	oKT1bS4nsEZ0vL+EnnO76EdbVZJKOPAketC+g4RWhnFD2t3CLNhfAZei4K5zPQUVDxQcvqwajRV
	GHq9geLC7+RgwcHH2Z6luGdATYexZfDfYvYex2mEV0kBBoeauex6H0z8xgV4rRoNDv80mdUhlNe
	laMAr4hojHZEdTtdsGzFyeSqtZ9WU728d86+sa35YlXW4rKVoCSMnQL4mH/hu/jJqd6ysPpoAmZ
	jYXPkCPASJCZmU9wIql/0BiOiwVtxtV3POzCNW9OlvimdOBj9pf5iOA0UuJYdZfRJUvZWvt+TFC
	cqI9Lq/fecbzB23dsoNv1McnYJgkM+GxIB84AAmaXd7px0FbHUuCb3H+NZYLwJXTX4UpuDIjSac
	mlQR+Ml6mNmwMs4S6g3xJFW88S7TY=
X-Received: by 2002:a05:693c:88da:20b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a575fcd99mr323434eec.10.1797380191437;
        Tue, 15 Dec 2026 16:16:31 -0800 (PST)
X-Received: by 2002:a05:693c:88da:20b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a575fcd99mr323387eec.10.1797380190879;
        Tue, 15 Dec 2026 16:16:30 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb ([69.43.42.202])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cdbf8sm7884798eec.6.2026.12.15.16.16.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:16:30 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Subject: [PATCH v2 0/3] dmaengine: convert to subsys_platform_driver() and
 subsys_platform_driver_probe()
Date: Tue, 15 Dec 2026 19:15:56 -0500
Message-Id: <20261215-dmaengine-subsys-v2-0-3b1313a6c2cd@redhat.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNQQ6CMBBFr0JmbU2nKBhX3sOwgHYKY0IxHSQSw
 t0tGFcuX/L++wsIRSaBa7ZApImFh5DAHDKwXR1aUuwSg9GmQNRn5fqaQsuBlLwamUWhsyUWmGu
 PJ0izZyTP7z15r76czAfZcetsRscyDnHePyfcvF+++M9PqLQqL5rIucbn5G+RXFePRzv0UK3r+
 gHYOZrRwwAAAA==
X-Change-ID: 20261105-dmaengine-subsys-1dc716130f14
To: Ludovic Desroches <ludovic.desroches@microchip.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Paul Cercueil <paul@crapouillou.net>, Viresh Kumar <vireshk@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Andreas_F=C3=A4rber?= <afaerber@suse.de>, 
 Manivannan Sadhasivam <mani@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Linus Walleij <linusw@kernel.org>, 
 Zhang Wei <zw@zh-kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mips@vger.kernel.org, 
 imx@lists.linux.dev, linux-actions@lists.infradead.org, 
 linux-riscv@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
 Brian Masney <bmasney@redhat.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=1581; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=vWC1hF9/D8PQuS0lvw4agVr53R92crZh0ACLAT7qYsI=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLIVb/iG/sudOjV51aGcPSVrPdc53O2MkjKX+b5irev1p
 J3cEg/6O0pZGMS4GGTFFFmW5BoVRKSusr13R5MFZg4rE8gQBi5OAZiI8h9GhhOavSzh3xTbFz6w
 rvXfEuImyhRbs/CEhFnvnvWNbtO8exj+1+r+n5flZDt3Ssx+m8bFvSb3HrctPvS/lashXWDGFaO
 FfAA=
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: uZF6cEtMvIDI-dC2P2pBh2lqRrP_JdqnhSZrFbuO6AY_1797380192
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Reduce boilerplate code in these drivers and convert them over to use
the macros subsys_platform_driver() and subsys_platform_driver_probe().

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
Changes in v2:
- Rebased onto next-20261215
- Link to v1: https://patch.msgid.link/20261106-dmaengine-subsys-v1-0-780eeddbf3ef@redhat.com

---
Brian Masney (3):
      dmaengine: convert to subsys_platform_driver()
      dmaengine: convert to subsys_platform_driver_probe()
      dmaengine: fsldma: convert to subsys_platform_driver()

 drivers/dma/at_xdmac.c          | 12 +-----------
 drivers/dma/bestcomm/bestcomm.c | 18 +-----------------
 drivers/dma/dma-jz4780.c        | 12 +-----------
 drivers/dma/dw/platform.c       | 12 +-----------
 drivers/dma/fsl-edma-main.c     | 12 +-----------
 drivers/dma/fsldma.c            | 14 +-------------
 drivers/dma/imx-dma.c           |  6 +-----
 drivers/dma/mcf-edma-main.c     | 12 +-----------
 drivers/dma/moxart-dma.c        | 12 +-----------
 drivers/dma/owl-dma.c           | 12 +-----------
 drivers/dma/sa11x0-dma.c        | 12 +-----------
 drivers/dma/sf-pdma/sf-pdma.c   | 14 +-------------
 drivers/dma/ste_dma40.c         |  6 +-----
 drivers/dma/ti/omap-dma.c       | 12 +-----------
 14 files changed, 14 insertions(+), 152 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
change-id: 20261105-dmaengine-subsys-1dc716130f14

Best regards,
--  
Brian Masney <bmasney@redhat.com>

