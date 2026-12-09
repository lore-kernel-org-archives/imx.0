Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816889;
	b=FHEYwWoFQ9059TwBUOUHyp+cA8oZ31A5E+cX/jFe8THDCIfFByTkZubQ/KP76vdeZqhH
	 ILT2LDx2+KO2EHDt1cvGfynumQWZPneBVCEUILnHBoofiOTPDSHcy+PqyL+48wuV/4ODK
	 BW5QrtkplvakXmCaO6ucslRPJNsISMmgB++nkI+ARGmVP2hnnv9uNZL6Rxrr/8uMO8jx9
	 hRJhj6imWlmVmyZ9rs+fwp+z71ttgOP+CUE72qRXQpMIkXAhTlb+paVLjVnb+BM+kuvBl
	 1rK4d5gMoKNw+15XinQD7Y8u7BBFFOoE23TxOBFxuUB+lsAHZGjLtpZN7tlDURMPQuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PtU182Ag5Y7dUvDBWornWS5LTowd3+Ohdeog63poUOw=;
	b=1mMdL9FwAMngKGp1RuH61UuOwWcTqHIK04D1k6bJD0Q02UXn5A0nors1u1wAHkGwpa+9
	 k8tQ1RmlCwaBXzeJX3X1O7yhQm8L6GM3vzrFLJ/P35VmqVAO/bBnGFdfxScuA6eFN+IuY
	 oxFvSWIfYcFT1Dkg55swsR+NUmlsVRoqmwcgm57ijlL+xSx6V4QECMSmuHewoTl117UA7
	 Uy/r3uMycGcINYhDxu24RqLLPcvqdtGGQVNns1HpAcGzq2FbFwHubx/qnsY14o3+IIv3W
	 DgbdEy6I13nRYyHRjhNnn0kUrJf0MtsQs8lqpCGDl10Wbxk0lbI8p0Jj87Gx2JMYRdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pCc4rHw7;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10989606A330
	for <imx@lists.linux.dev>; Wed,  9 Dec 2026 11:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10989606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pCc4rHw7
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so434571b3a.3
        for <imx@lists.linux.dev>; Wed, 09 Dec 2026 03:48:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796816888; x=1797421688; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PtU182Ag5Y7dUvDBWornWS5LTowd3+Ohdeog63poUOw=;
        b=pCc4rHw7qZu/etEgLoQAnLco8ulqx+GX9OaYKTauwJUEfqlsM33PO2nb9Wvsw5nBuo
         p1k0YvXzygBSavwD/WuP7/V8VqywBgH1DCxwCVotxMKCuso1O1uiCBfjYaHmV/DtHVDX
         U37uGtClOHRJFCVMu9fUX8bUC8pT7FOKviaTdG0GBFWAsnp2mha6Hmwflr/l0hn8idwE
         0wozAVlfKz+mNzqujk8LF2xsH+MqCOPNZggdpgtUcslOJyTssxoI6yesWONwv95zh3cP
         j61SbUDO6ahFnD4nIZ+khw8Yzb4auY87ZcV0c0FbaXJX3H8PzKNoPYYA0cbbBkDTo9z2
         a9HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816888; x=1797421688;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PtU182Ag5Y7dUvDBWornWS5LTowd3+Ohdeog63poUOw=;
        b=Vet8icTRD4zARHFZAuWiOAM/zS8JMG1DkQzZLD99/pw8aeTTjaPkClZT88u0ntrm56
         OGRkQQeLXo11AcqmP3GKmvNHvJql1wZorg0gQO59N3pjbzfR2VvIgvgo74CDdSTQ+8Wj
         2UvSQgF7H2sAgTvxV3fIzAcmVbCGe0kgzWWvKtBjHo45Z+LFYNUtrIkrQ/xZ/3oiiMU4
         9uARUHwSmO0K3nKwY7px0TfUum9VC1xbbpjPXdK7CYXDSh6j/tA9QdrvEJF5cxtQ2udG
         23lpJGmx6PbzrFki0z0a5H/wQ/zfsaVSypEdGSQGY3QO9FtKIeXy6Xh0RQiAnwCi35qm
         sbvg==
X-Forwarded-Encrypted: i=1; AL+hErEvEHNoQYcOwS+zvXAUq2s+boIn85DVNeVWhs4npJ7fY5aqkmzqPae/bD9uVvc3qKGXwOI=@lists.linux.dev
X-Gm-Message-State: AB4q+uFqvlyzx0o1HESp+US9wmM6Zh2ZcZBnzREnlrCF0tvDTKGBpPzl
	nA9kMXqWFeZQzCXKW3QQkH2jCUgh0gT2/82RcwztGOvG9Q12faGWAAzI
X-Gm-Gg: AZFdTZdXkzpUbeMuRGq0PE7s9AZtkk2dqByMKgplniT9q82yeAxXtYbI3/YCQujHHxh
	G/iJA8dDOire5aDf+m1GV9HN++Ze4XkF6EPr7aMrDjJAibznmSSiF252WZ1IRLE7lst4J+ZE5wU
	xDkGYq3vn3/ADA2LAGhYS+QI6NNmo87fJJIM+b6nnUMSwBFn0rqsAI8XHmsBgkMPB0PV0o80uo/
	+e2re/U05i3cy+v/raV10B35uES+y8ymclqyFMuhsP5Dw7enaP45K0xkN+rkjg9FFEGykMwLULh
	Aw2lOrmykSvoYGqiIMuBpIOQ4NqmOJVZyS0yoOAhNJcb9StX5d/mDWgeeErlt/D7B26koJl8++q
	/n9YG6le/W3wqxIY+UxRmWGZpHr2MIWJpqnJSLf2sYmUQVlvpaiMno6sAZ+FowKAJ7+WKSc5Sih
	+QPXffilSQKsAaX08+DX8ShbZLixFTOCiXNgD1clQDgLvme9jdI3A8xt2alLe+h2daoS3YSu1Bi
	WsoaPWqyntIuWxIPpMU2nkwW4U5nmmwEErVEvH/iqrJ7WPwiTiiuN75+IaKFPqzvm0nVqxJ6i2J
	Whd6/06+DFIu5iNa1RyaB9yT9wjys8n9UtpzS2c67LPp7DlwkmQdZD5SuPIA
X-Received: by 2002:a05:6a00:1414:b0:8e0:b06a:bf2e with SMTP id d2e1a72fcca58-8e50059d0b8mr2991642b3a.52.1796816888192;
        Wed, 09 Dec 2026 03:48:08 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.131.36])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc95fe64sm1565520b3a.51.2026.12.09.03.47.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:48:07 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Lee Jones <lee@kernel.org>,
	mfd@lists.linux.dev
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Denis Carikli <denis@eukrea.com>,
	Markus Schneider-Pargmann <msp@baylibre.com>,
	Juergen Borleis <jbe@pengutronix.de>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH] mfd: fsl-imx25-tsadc: use raw spinlock for regmap
Date: Wed,  9 Dec 2026 19:47:50 +0800
Message-ID: <20261209114750.283399-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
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

mx25_tsadc_irq_handler() is installed as a chained interrupt handler
with irq_set_chained_handler_and_data(). Chained handlers run in
hardirq context. The handler reads interrupt status through regmap.

The driver uses MMIO regmap, whose bus is marked fast_io. Regmap
implements fast_io with spinlock_t by default. On PREEMPT_RT,
spinlock_t is sleeping, so regmap_read() can sleep in this atomic
context.

Set .use_raw_spinlock so regmap uses a raw spinlock. The protected
accesses are MMIO register reads and are atomic-safe. Behavior is
unchanged without PREEMPT_RT.

Fixes: e2fccf5c1515 ("mfd: fsl-imx25-tsadc: Register touchscreen ADC driver")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/mfd/fsl-imx25-tsadc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mfd/fsl-imx25-tsadc.c b/drivers/mfd/fsl-imx25-tsadc.c
index f2c204cc24fa..8ed17b5cc408 100644
--- a/drivers/mfd/fsl-imx25-tsadc.c
+++ b/drivers/mfd/fsl-imx25-tsadc.c
@@ -18,6 +18,7 @@
 
 static const struct regmap_config mx25_tsadc_regmap_config = {
 	.max_register = 8,
+	.use_raw_spinlock = true,
 	.reg_bits = 32,
 	.val_bits = 32,
 	.reg_stride = 4,
-- 
2.43.0

