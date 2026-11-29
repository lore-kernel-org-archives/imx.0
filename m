Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980931;
	b=2cv70HZtpqE6wrPmfjTtowK6NLEkc7nkrb6bUVtQ+HouroajgyCRd9VtRELqpQPcVgSc
	 UGCh0jDwAJV9hIYQgvlCoQDCbt9i2Hx9QAjaRPxCp4/1AeQnjdpaQ7pEk8sVr0ZHJJdG4
	 iMHKyakgj82VWNJVz31pdriSN+PhGHeVRqlFaxp2axbS/Ydipg4PeI1/qCeTet6bzVgFo
	 TNOn1EHAqH7vqd0X0HPvOjdW4+/FsoCsjPMDt5U+1gJAvxTfJ63LQVgS+FtjknlSN2HQC
	 nSXbwshM00XE3GXSAOwdOqTxELue+A1fJhuLLgwo/ZViw+otRjqEuV6xIsO4QJl8sYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/x4Kxxpq0HdzIdlAJFS3N5pPteY874SFP4FLPMUExlo=;
	b=F8RACwSbCtFLPujJ5L2hqCAWxOYEghcdNMmPaX9xsTh8HJdmYYC3bH021Il9jh/JmdiN
	 esNCeheZbUMTqbjjOkylPgxXY0BVnA23MLsbSh1aeaWmF4rwhrrlVeFeSqVa8C6bmc8Nv
	 IKRxaFJ/q8gQ3AfWuTZrzn7dPc4FiWr4MRNdcK80/3j7890af/Gzjx6wzmc/vdN1W7pA2
	 m7s9Mvznxp71LAMQk+DnyPMYqDhT02C1BLhdfOPXCktEn8QWryylv7n+alQABwyQvHC9b
	 lOb5kpDvuS6I8GXr6ytSkurp9waO/Z4ZEDPK1HqL9p7psHYFkz2vjxNJaV/Mih+inpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G5YK7PVd;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E504606A31C
	for <imx@lists.linux.dev>; Sun, 29 Nov 2026 19:35:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E504606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G5YK7PVd
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c14f3dab0cso5579996e87.1
        for <imx@lists.linux.dev>; Sun, 29 Nov 2026 11:35:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980929; x=1796585729; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/x4Kxxpq0HdzIdlAJFS3N5pPteY874SFP4FLPMUExlo=;
        b=G5YK7PVda+1zRFU8zSD+vMsd8G8IY8l/s/yQg+EOVCRvgDNMVP4x8bRyxEUkV7Dz7i
         9zZ3n64M1Ru9N1JM4RO3gYxsyk6o+YxSt0zcjNYYW+D5Aln6q+jgilA48XBatA3oD5yy
         PfQUI+a4vSW04nphps1y3iKREdp9QXOM0zzdgqzr4+NAJ0Wgqvx+4R4E6SKx+XsUshgH
         hJuCoHaNbtD3bP8DengDNY/PMkQhFHWK+o4bGsTr3yp0yD3XiFPLT26rLdefVxDaoyMd
         Bo6QpN/xdGC9c75hmiI+srceJ7ZnLMhTfYv5M3hU+HxN/5LHndD0skgbH8bdS1j+qOcl
         xbeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980929; x=1796585729;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/x4Kxxpq0HdzIdlAJFS3N5pPteY874SFP4FLPMUExlo=;
        b=kDkunkE5tN55e8O3e1Wa7fTbfUlmpWpMFXrGYotDb3zZYgct64gDnyeW+7dGxC5wv9
         80WBSkhWnN5JNpjhDoVswrRjkxqMzRBX5HHlY5G/VCqBVg/69MsCFjFZqHb00SArP64v
         zAeCDelwhcEOkOGNiRAYBYDX6ywWAgTU8PG88Ssszyuzyor1jCQ3wPW3JoZx8tk1C53+
         T2koRcM7KQVnCH3LOPCjDw114TKswc5TyaJJN2RhulzB4Fm0VSDtC6th6ESc2zPUOoTG
         0ITCS1vB9pber1uUYJKxOoQRb//9i8kxxDDNe4UXPrHhHslUTlSrRl5u9WOI6Ox0J/6O
         8meA==
X-Forwarded-Encrypted: i=1; AL+hErFc7uG7NUdjyBS5SlSBHLe6pbGl03E41zJexws1OuLvkfn/uX70kS/hm1ZujPi/P4bZxfQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z9XQjDVyj5+I7QwOaksCf8nrMeUaNKhJgyM6lB7qq6hCQO39jIE
	G7UUuSGgi25idG3ddmvr6ppBgePrbeKDDtUNF2B7861ROWIGwDUPmtu8
X-Gm-Gg: AZFdTZfkRsNKqRaj6ZXeORdiU0/okJncQdYGD4x+cJa1qpJVd93R4+AcOW/ivLzadSv
	Nwb9LaQTpRVKbochz6LaINE8hNyri7m0tzBcq//KhUPYFQ1X7MMDhi9KQtT7x7Nr5a6vgTCiFHK
	vu7gRWK0+L1GJW2E9/1L5o0s/Do01GkXydp0QY99Cs0LObsKQowbyPQ1cBkQbGL1+UodmG/V02w
	Ys5dG/DxmFMo7VsCavtYYHPAIQQtx4vVKUt3/JrinjjpKv8Dn+EqmH/mfqD9JqZWfqoL7E5Rs28
	IIxC6u/8c7eZyHWzoiiTsvr68iJa9Lb4+uM/B8gUDQFmblU57WgrazudVNkPWQVzwXqSpUQRG+R
	O1Lgj1LOFXGB9a/8qorBM1yLMBg1H7JDXxUmQMP784EFmIS+K6V6ZwNP2O9HH2CLPYUAsIvX5Di
	rnjG/fA85SgEfjgUzaWrx263ZCft22PZD3wBzcFssq97fEQjeAJFDOw4LlI6c+Ygtfc01MxwnE6
	Th5Cos0ikmuUl4KoTkU8SJU/IAtzySoGrLBJroa5uDh9HAUc3sXNBoqV91IKt61kkqBOEWW0QVL
	x/t5Ji5RNAYIDXlKekmSLmt+/MvYChU=
X-Received: by 2002:a05:6512:23a9:b0:5c1:57bf:e7f7 with SMTP id 2adb3069b0e04-5c1bc716f8bmr10000591e87.1.1795980929081;
        Sun, 29 Nov 2026 11:35:29 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.35.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:35:28 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org
Subject: [PATCH] nvmem: imx-ocotp: Propagate clock setup errors from probe
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598034049.2.7027133837868788777.pattern-ext-112.17@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

imx_ocotp_probe() ignores the return value of clk_prepare_enable().
On i.MX6SL, preparing the OCOTP clock can propagate a PLL2 lock timeout
if PLL2 is selected and the shared clock chain is unprepared. The clock
provider can still publish the OCOTP gate if registration of the critical
MMDC IPG gate fails to prepare that chain.

Probe then accesses the OCOTP registers without acquiring the clock,
attempts an unmatched clk_disable_unprepare(), and can report success
if NVMEM registration succeeds.

Return the original clock error before clearing the OCOTP status or
registering NVMEM. On success, release the clock after clearing the
status, before registering NVMEM.

Verified the probe and devres paths
by source inspection, ran git diff --check and checkpatch.pl, and built
imx-ocotp.o with Clang 19 using the ARM imx_v6_v7_defconfig.
Runtime and hardware reproduction were not performed.

Fixes: c33c585f1b3a ("nvmem: imx-ocotp: reset error status on probe")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/nvmem/imx-ocotp.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/nvmem/imx-ocotp.c b/drivers/nvmem/imx-ocotp.c
index 55e07fd919a21..ecc085bb39e31 100644
--- a/drivers/nvmem/imx-ocotp.c
+++ b/drivers/nvmem/imx-ocotp.c
@@ -598,6 +598,7 @@ static int imx_ocotp_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	struct ocotp_priv *priv;
 	struct nvmem_device *nvmem;
+	int ret;
 
 	priv = devm_kzalloc_obj(dev, *priv);
 	if (!priv)
@@ -622,7 +623,10 @@ static int imx_ocotp_probe(struct platform_device *pdev)
 
 	priv->config = &imx_ocotp_nvmem_config;
 
-	clk_prepare_enable(priv->clk);
+	ret = clk_prepare_enable(priv->clk);
+	if (ret)
+		return ret;
+
 	imx_ocotp_clr_err_if_set(priv);
 	clk_disable_unprepare(priv->clk);
 
-- 
2.34.1
