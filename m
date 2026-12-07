Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664229;
	b=i3o3ApVL+fFn+IK+BeLi5odX6L9MY2VFocllz1miRbSG+lfag351kOwcj/3dtkfgN8+h
	 Iz3iKP1jacaMi8ROhjN/EAqRzx2stGkcdXNdN7YC4xHBTJErkiLbHb2OCzclc8fK8jPt4
	 2f9OfSBOe8Hq7wMOKh6UVHrIfWDRWW3pKq1K//dHCXSHj8sTB5WC5UjeFNFn8B2tjJwL/
	 a/iPZrXjl3MbbeGB/hmAly2eI0rtmEM88amCZVzlZ0E1U9KIG+pJHfd/qTNZv/e39v7Uh
	 sIXhSGu9/3lBtrOFGPW+o+QuHnI4mRbnGyUrZWnQiLYvgzxeEK4MSXQ25JHRXJXA2wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nRRE5j8CL/SbQkBqML/Ja9zkAEC0Fs8sb/yIegoG+20=;
	b=OpwXcHtvrFPYpRdQELosUOn8XycnJOBBcSGHweb1caEGRxnkV7Av/z84G0FWWDnLGGsX
	 30563IywJ7luvNqbfjwcMizeFs9+wPE7lm5QaPnoQjg/BPXp4q3bD6n4qtOTqnP4Umxa9
	 8wTkoRLxbYDBGgfbfhY+iLveBzDmC9kHecjjdq4CWmf61BifpY1SBsyi3jlxT0JtQlDo7
	 xKpfmQme1leDRGKapzFfP/PKyfjUfc5bzbHtL3QN97Fc4mTTPtMFx6drikLGHJK0DA/TK
	 YGZzxWU1nD8+BVFz+3D+O+Ao5WoqKop1bRrg/INZaPohQThb+YgOGL+otX6NsTEchOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wtOyWUZt;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8292606A334
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 17:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8292606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wtOyWUZt
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so25906505e9.2
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 09:23:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664227; x=1797269027; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nRRE5j8CL/SbQkBqML/Ja9zkAEC0Fs8sb/yIegoG+20=;
        b=wtOyWUZtboXckO0p73qIINHaGAm+MqRMIlSQoQ3iH4fNI3gHqJXYXhmN60woicX85G
         Um35aPPD7OJvKEn8Bv5isBUV8sfddRGmYJ/lzflsS47HXHNQLYKJ5PbCEXPQMXF9AmEP
         AvmGx9+VBkucJ4201WUTjpkDOK+WlGRI6MEaCYZ2itvZ4v1EaHC3GU/AZOzDjQX03/+L
         IKgrpl1Ygb+Xd0Mr6G9s9EGnuNMZA2yRi2ep6zkKS8lTnszm+UK9/ComswNZou5wQciO
         EvD84B6RhGSBWyOVnr32ffH6knEzSiQYeHMHGKwIt4KPXPyW7vdMZxTgJ9lJrT/SOMiF
         BRcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664227; x=1797269027;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nRRE5j8CL/SbQkBqML/Ja9zkAEC0Fs8sb/yIegoG+20=;
        b=oPbqPe8NiraC9h/ZXfNSUa+6dW7QOOh/HIOukbwZgvQM+V3OAda2AeVMhoEwlvuUfj
         APml34gdlrZrV9Pla4F96wEv7+iHok4ym2TW13AekzBGu6tbSqeYGBqIhRqaEEC4kS3d
         bV8UzoSF47ziDpHtfHl0QCC2RJDO77GqVCbsWzIOMdFRrpsB5/AxNCRAAay7n5fpstMV
         +pW4f7RfaHXa74VeoiZAiyMemqO4r3PArbtI2H0CQEe0MEPji33ZbqcNWqi8G0fNe15y
         iWuknSWGB5oVx7qAV7lXZDi0pc8rHuc8hdh/uiCSVvtxWiF6+tnp1+Gr0bJrnnvjAZyw
         gtug==
X-Forwarded-Encrypted: i=1; AL+hErHIxY6O2HPNwCScvDJkHFFbb8isYDmRBSXeCq6xJQ7fJr5MpslCTsX2T/YLxR6Djgnz60I=@lists.linux.dev
X-Gm-Message-State: APuU4Z/7PAFB82BMwWHdoy4QQuu6HsovTtUhUCDiPI41pWP5B3n5atmU
	kqgOs3+uxbOUbp3T/o4iFIYEaVpWKxSLZCtFXOLA3ZHni30aGjce3Y+x
X-Gm-Gg: AZFdTZfENFlzeI7w09/SJqF3Gg80b/e3PM1qVOzDYIC16QLn909HmDlQC4hU44PhSSg
	JwDQxDfIbLTvwq70NiYcz4nOox9DmUiXb5Cghwryri1fWX0pEDxFb4ZsOLZk0VvgG90q7kb8Tqo
	DowdA+TZtcLKphIYx1QA3Lb06EzbW+5pS8L5lU/9K0ZkMG7sv2c406wKCseAcpTlFQbFm68jw0/
	dY7iR6UI3kK2KG97V5qdI1h3CwP/1mmkR5Uo2xzhGpjhVr+ZE8lWHB9hF/UzqCM+K/MvXhb2kWy
	5/vqTJjf88R1W9+mBxN1TPr6ma9IFpKH0L2vh3xoQjEbhPc50Z4nZk8Lc0IOU3lMI1zVtodWp83
	YJUUttHkIiVLQE2YX61h5sNC4QOZYL+OTkm6cBLEeGOmKvHUbxwARe5Q/RcmZNXrhLHLmnW9Xgj
	fLpELN2u2N/W4uS7JKZhjJnLaoDiwNtDSsuSodBe9Hfz0Wea32JsinXq1fH/KLJr29xTPpp5Mgr
	NppGUOaeKYtKdZ/nD1E96lWppej6QbK4gY3akEmCcXmO1p9SweprTsRkjBBPEY9x89SvlApvNIo
	CtXcx7iFmP+p9qYa/CqFtXqRVpV8PaSWew0=
X-Received: by 2002:a05:600c:8b70:b0:4bb:680f:9a3 with SMTP id 5b1f17b1804b1-4bbeb6fcb33mr219084985e9.2.1796664227245;
        Mon, 07 Dec 2026 09:23:47 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm25844985f8f.7.2026.12.07.09.23.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:23:46 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v3 1/4] i2c: imx: do not carry the interrupt status over to the next transfer
Date: Mon,  7 Dec 2026 18:23:41 +0100
Message-ID: <20261207172344.3616028-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207172344.3616028-1-mehmet.fide@gmail.com>
References: <20261207172344.3616028-1-mehmet.fide@gmail.com>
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

In DMA mode the interrupt handler stores I2SR in i2c_imx->i2csr and only
i2c_imx_trx_complete() clears it. A DMA transfer that fails returns
without doing so, for example a DMA write whose address is not
acknowledged.

The stale status stays until the next DMA read. There
i2c_imx_prepare_read() calls i2c_imx_trx_complete(), which finds IIF set
and returns before the address byte has been sent, so the read returns
0xff for every byte without an error:

  i2ctransfer -a -y 0 w20@0x03 0x00-     # unused address, -ETIMEDOUT
  i2ctransfer -y 0 w1@0x54 0x00 r32      # 32 times 0xff
  i2ctransfer -y 0 w1@0x54 0x00 r32      # correct data

Clear the status when a transfer starts.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index 89f2b764bbc4..f20727ffb5ce 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -1657,6 +1657,8 @@ static int i2c_imx_xfer_common(struct i2c_adapter *adapter,
 	if (result)
 		return result;
 
+	i2c_imx->i2csr = 0;
+
 	/* Start I2C transfer */
 	result = i2c_imx_start(i2c_imx, atomic);
 	if (result) {
-- 
2.56.0

