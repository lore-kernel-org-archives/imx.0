Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359398;
	b=sWcjZ8P1hipJda9GcSDX6j/pwPp7oxLraIiirYFHJyWjug6guYugKnpbO26M0AmWyaKg
	 X56MAQfDp4yaKU7H1mGxq0Dyr2gCmF7siC+LszDPEbscuiiy9FiKB7k7Y41jKnZHaCZEZ
	 UEMkElmR7cNFzDrZ61F9Qyg9EqX5IxnyqREs/Gn9t0zKvD5m/h8y5kgwXg5qOCQfvbtwt
	 izZf8VdLytkDVcozK0u+Vi29P8mhunPNG6tvYlzKEVUrLXHB++CLBRTqu/wVAeH5Wr2pC
	 ahn6TNfPE8S6lgWXRONgRuJBJztZm4PhxDsKIjR+fR4xSc+cba7+MM5dfZPW3tXbQbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z0Yx6j0XtBBjz/PuCJAa82Oe1BXxBt/b0UJpB9oOWjk=;
	b=TDYbDkIJO634iHH3OSFicZ9KRZ1JOZ1hGuJqNR3iNRz5AL8mShOnNm1A6SOed7W4fA2v
	 LqC2eyMEujsQLCE1MzhwIMJS9PCZyAI72OtGbpBgD19e2a0bMPmFUBoKEFvvdy9BP+2lw
	 RKEYGMjj6hiA9QreBsRCDJTLBGvv33mVGdW7bUZC3E6+S3ZZK1zzZlLv0Wnu1ATEfmj/0
	 f8KTF1pIlfO/91ZrYOLkDYMwBs6HVMItJK/K9sc6qOXYGyCyiYeWjNE6YH/B1pSKOpWED
	 6DQ5N2g9YQ4ERxElNSAkzJ0+DBit0lSiR329hINS/hZQrdrsZn0f+eJhI9HrdA8H6ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nDYubNwc;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 301D0606A332
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 18:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 301D0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nDYubNwc
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-491971ac844so868457f8f.2
        for <imx@lists.linux.dev>; Tue, 15 Dec 2026 10:29:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797359395; x=1797964195; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z0Yx6j0XtBBjz/PuCJAa82Oe1BXxBt/b0UJpB9oOWjk=;
        b=nDYubNwcl3gjsjSGABnXK1pkZOjEEFs2f29GF8KPf2fLhSQsNekz27QvcfLTeuE81G
         inK+SDdCU588EoQJWpgLIAcOU4MJ/oz8NCBEF5EFA5GpDGlZbu8hS/4TpwgqLh3wR546
         yZ3D99AO/q7/kJS30pHODbsQF97X+P9XjCCdCv0FIHrJhF/b/0iTnbK6wNDDieuUukJ2
         rGTNGF31f6V2MSU4+HCtDQUlP7EecPEj7SBgpjlOgW4104DKZ/0NH3T/1BbZDUiv9A55
         2DFRYzUBfFtZvsKtHqfEyLMU7CEVq0S24+nw6ee5XIRgsvnySci4CuMJHeZxRpQsgoPs
         rQ2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359395; x=1797964195;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z0Yx6j0XtBBjz/PuCJAa82Oe1BXxBt/b0UJpB9oOWjk=;
        b=A1WwiZ/c5owAHOZbfj2GZZguBe5qHxkvV8HerxvhxYdTWXW5BE2Krqovs/ij8vELPP
         9KR0jC3TO3eeZC71GUlZC/+LVoLC9T07xkB8VvrLJA165SRuqpfj/nMkBJMVGragQbfn
         IvEeJCZNNsk5ZrtgPbXQSAfHXTYxLxQDlj8ETtmZ8+ghNC6BZ/tfPPhGZ32s5G9ZevQx
         gXwIsZMgfI9HpPgzIXZ7UK2RvWzVtktuYOD766m9QAAKlvoWGMw128xDwJTtiGgEjvdJ
         GEZPyWbZhNqXTIl96BI8a4eLHDU9pC3VzDKNPw/wFsxTI1An1sVK/KZdvJplU8SekOha
         UqqQ==
X-Forwarded-Encrypted: i=1; AL+hErEzdzkq0dnDvKcczucpXoWSltof1bDPg1XjUq8ocKtcYSSGQAD3WLBikl8wrGqPeL7AaO4=@lists.linux.dev
X-Gm-Message-State: AB4q+uHYVFKVIuxYI945VBKbjMLk3dasl2yz4dBmG8Rcf/pcS4RvsMDy
	Q50HWYoi4PTvMJlu5LERDSKSWN7ME0PdEFZinVwcoaXFum6TwolSvXFw
X-Gm-Gg: AZFdTZfzahmdh+zn4Zsl2lAbTSWgFXLE9d+L1E1+CWbLV+xwHz0+BoQ3cpLZI4/EiV5
	e6iWsGTHceimwYnNP8Ly+N3kBEuTnP/QT1QthupdCYtYIBwyxFm5nxCALO+XzhpYFTwo3qY7nqM
	VRuZMb5ehuO8XHYt90I2NXyjf5kzxa0GdDooyQG34QjXbWMOYSlfrhtWTicdBlZleThwkymLmeg
	jjlsSUuQIA3vYRVd1P2oMByWEXEwgknRaGAY1hP5QZi+7MsZq5xUHBfc5+qs4anaHK0CJFdWCLd
	MLsETD9WqyvXynRByVQegNOZY6ULTn+5S9DbksmTa7VINNpIGjZ/PYTfnDQrfPOqejMl1/Gd8mW
	WqET/l5JQ8RSfdoqPdqUxjrCaLQ2mf1jq9lnn3yFNjUgSJfC/n2HlcSn+spoCz/Fe83pKxa3c3p
	1llhOHKRSu6y36xmFE5vIlBbGirUdnARnTASvPgYqJqzqnfmhgw+TgX2ZHQrv/9qmW2K5TzpEaT
	uzanverYwPczXZCe7wP2bMJ1VrlIUU0gxslyzWL61J1J8i/wLcf9gx90uLxy7gwfv8JIygs/gpz
	/4LURqv3PaDTA8KaPqH8ztIH56EkFMGJUT0=
X-Received: by 2002:a05:6000:40c7:b0:48f:bb92:c5a7 with SMTP id ffacd0b85a97d-4ea5d09630bmr122500f8f.9.1797359395463;
        Tue, 15 Dec 2026 10:29:55 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5bf52882sm119337f8f.32.2026.12.15.10.29.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:29:55 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v5 1/2] i2c: imx: wait for the interrupt handler when a transfer stops
Date: Tue, 15 Dec 2026 19:29:51 +0100
Message-ID: <20261215182952.2883404-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215182952.2883404-1-mehmet.fide@gmail.com>
References: <20261215182952.2883404-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

An interrupt handler that runs late, as a thread or on another CPU, can
set i2c_imx->i2csr after the next transfer has cleared it. Wait for it
when a non-atomic transfer stops.

Fixes: ddee1e5c8c39 ("i2c: imx: do not carry the interrupt status over to the next transfer")
Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index fbfabceb29ac..ae2ff8689435 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -240,6 +240,7 @@ struct imx_i2c_struct {
 	struct clk		*clk;
 	struct notifier_block	clk_change_nb;
 	void __iomem		*base;
+	int			irq;
 	wait_queue_head_t	queue;
 	unsigned long		i2csr;
 	unsigned int		disable_delay;
@@ -769,6 +770,9 @@ static void i2c_imx_stop(struct imx_i2c_struct *i2c_imx, bool atomic)
 	/* Disable I2C controller */
 	temp = i2c_imx->hwdata->i2cr_ien_opcode ^ I2CR_IEN;
 	imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
+
+	if (!atomic)
+		synchronize_irq(i2c_imx->irq);
 }
 
 /*
@@ -1848,6 +1852,7 @@ static int i2c_imx_probe(struct platform_device *pdev)
 	if (!i2c_imx)
 		return -ENOMEM;
 
+	i2c_imx->irq = irq;
 	spin_lock_init(&i2c_imx->slave_lock);
 	hrtimer_setup(&i2c_imx->slave_timer, i2c_imx_slave_timeout, CLOCK_MONOTONIC,
 		      HRTIMER_MODE_ABS);
-- 
2.56.0

