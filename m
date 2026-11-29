Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795995785;
	b=XaVdXwwDH0ExcTEyNQm2WtJSLFYMyHS/bdyaifxVdXAnPildiG20YFw1ojXLj9oitsNl
	 DrMvJZfs2GHWiiK6YKF+R0ag+HQjEEkRKvvE1jogD9SbnJeBZCggn1SVNSxFvRuposX6K
	 nH0Q4bX1dOEt1UYbL3P/7Gpzl6h/H6ayJcoVIsQ3i6YhTLlxorluxaWfHr6rxcP2IwoO3
	 6jBqz7pw8HY9Rq+EYLSVO9WGE0jAP3i8z6QSQMKtaODhvqzGwOZa4Gr+WQzL1plkwzMT7
	 iZSato6XUdcOLXagGsSo3yftC+6gbqfx+kcaCxIlHMRgFmz2PyJT6/WqV4TNhxoaLZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795995785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=76M6XthHXWLp7J3iZOe8U5GTVDSzZ+2tPfq+hEyB3Ow=;
	b=xDSnP5tl7B/X26KutzqY4zBhFTMU94iro2QDTcsL24NAsuSCUyYnOuuX82skl9sFUMKO
	 J2XYNwUoxTbBD7fc6JflFlXxkI0o3QwE3gHTmlE/1YC6hEQZ47HteL4eFQEVl8KRPKWjI
	 W8CIxRMRPLQ2uHvEXS9fMFXsVchvA07NCKnVWyMRIl+L+eTXTE3S5PV6xrbGl2heIxZXx
	 DdsS3WsTqxD4NjkHhjRYWTdlFFD7H453Kqv43w6xmTRgau1sAc5pBnhC0Ru92Q/7hyosX
	 jCX8WF32Mkkb/zFdgjg0ATaN2qZUKTs7wwYeJRh1U/Qhtk4PS+D7BXblSLjfrFqTP6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NbzrQ5UD;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F39606A32E
	for <imx@lists.linux.dev>; Sun, 29 Nov 2026 23:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67F39606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NbzrQ5UD
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so79649635e9.3
        for <imx@lists.linux.dev>; Sun, 29 Nov 2026 15:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795995784; x=1796600584; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=76M6XthHXWLp7J3iZOe8U5GTVDSzZ+2tPfq+hEyB3Ow=;
        b=NbzrQ5UDutaJedoJ8IBr3uXcKFxthMbYHkiHjSCs2YOF4cwvmzeJil7srD3uR/GCAi
         jpJLoSm4YmgV5LBsmfRYE//V9cnhJY6iCY0TlzAkizKkfkCnoy5rQwbWeQ93pHluybqV
         CJkehAH89RrBWLLZnDhTaYCsnoRigg+/q4r2QDkttlvVRS1UgLQJbIbJL525O5gk2oQ0
         sGtjofF5hGqGvvBagL1w7ZD2Vq5YBWXTwS06B7NZ2RP5kVTMy7wJK6KKtvajZFDSGkXv
         jzt6HAXcoKngY4WX79kMCQuNw8+ai2UDySESvAsB3CqqoZEHDGYoCXcg+rouOeeyHJhI
         Q/Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795995784; x=1796600584;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=76M6XthHXWLp7J3iZOe8U5GTVDSzZ+2tPfq+hEyB3Ow=;
        b=AX4XyNxzp4l9jxWtodeZMHbKLzaWsLD20apC8EYAurTlGHxY7q1jYWPLuamSiq1YKz
         ST/UPSPLwiqV3hyw8jwe+6lwtcfu0w3v6X9f0xUC1Xb2fBJKcxX95VKPz9MnoE6ybS3L
         nsCYkNS16VDLLhSJ0tGNFvGsSB98TRJVxO0Rx1p8JFeRecM9JvHUfsaKjVm+JOwRmFS8
         Cj/e7BrZjadX7htkq5qKu4uFJJpV2pBQ1IWL8jVgcMFf5T1a0GA41ohIRKlNNyCURxYi
         JBRnkKf1/Y0JFEmFhi9VTtza1ezzToVbrN9i4/kaar0Tnr5MvT4D7Dt9n8Zfco22KVkd
         xLSg==
X-Forwarded-Encrypted: i=1; AL+hErFNr8rBLFzrlLAdPGaJykFRivY6hTnniv4D46HCAtDAZRmxeo49zRECswkFzOK4vZ9YCtQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z+hCfuKu/bpHpmzvC9u2bkJrqFgqdNwZOXU11mtMPcwqyJyd0sl
	M9Flqv9J3KDPFg0qQjWHxgEuY6jSIl9WBB5WSzu1qfe7zunmMYxAN3TmKpI11WALXuI=
X-Gm-Gg: AZFdTZc7gIvyFPATWYibWKL1eDJb6DKCwjF/+KZzoBjg45YPGtCaIgxkDwZfdkscQMs
	8A4PMv+yN6XZbrgwDkl1oJNbrwT5Fo894pzgVqi4nDcalfSiQP/CvzRQFmz+28rK8O3rjhZaUrq
	KJRfnPU5gXnAuka3fJrtvUyko54hU8lcf0ZURkaoQQ3iOWD3mzVatD2H4SN9lCE6bZ8yJTR45k1
	WC+L354lEKF0pIeIIDNvsRqAP+Xhvh8Y9ORv6N8ESQBOVM0ddZ++6jmOLLQElaQ6JXeRhzQzh7V
	SgCXnJczKHgFCRcNZdJBosoHgikMpNPpmKqv7cojD5F681ZqrEWexdR1Z3aE8wuuOVaWab3aF9O
	lXRLVr7tt8oKgkn7ncpi/k/vv4fJvrROgE4M24VeiqCjcuMueYgf4oB/5Dvg0wf9O6MPwa53M2X
	Rir/KjSzckyaLNMW0FOpKwzcoC5CsH8YVGzd7mqpyaW0Vbp8jSipfECPxoUNsqzpfDqBOd2ZRF/
	4rJZ/s/I4BEn1KE1pPWAKsS/PE/IzkPl3zZInU76ecieWUA5PxhTGx+ANNAn2pdahz7f+K+gAdE
	kEzsKt4etNXt5FBuNTdL
X-Received: by 2002:a05:600d:6512:20b0:4bb:be79:27 with SMTP id 5b1f17b1804b1-4bbbe79013bmr68792465e9.29.1795995783790;
        Sun, 29 Nov 2026 15:43:03 -0800 (PST)
Received: from debian ([185.57.100.179])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9066f6e6sm446591005e9.3.2026.11.29.15.43.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:43:03 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alistair Francis <alistair@alistair23.me>,
	Andreas Kemnade <andreas@kemnade.info>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 2/2] ARM: imx_v6_v7_defconfig: drop the SY7636A MFD option
Date: Sun, 29 Nov 2026 23:42:07 +0000
Message-ID: <20261129234207.138115-3-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129234207.138115-1-pmazzini@gmail.com>
References: <20261129234207.138115-1-pmazzini@gmail.com>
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

The SY7636A is no longer bound through an MFD.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
 arch/arm/configs/imx_v6_v7_defconfig | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm/configs/imx_v6_v7_defconfig b/arch/arm/configs/imx_v6_v7_defconfig
index ed588add8d31..f02b5605e533 100644
--- a/arch/arm/configs/imx_v6_v7_defconfig
+++ b/arch/arm/configs/imx_v6_v7_defconfig
@@ -239,7 +239,6 @@ CONFIG_MFD_DA9062=y
 CONFIG_MFD_DA9063=y
 CONFIG_MFD_MC13XXX_SPI=y
 CONFIG_MFD_MC13XXX_I2C=y
-CONFIG_MFD_SY7636A=y
 CONFIG_MFD_RN5T618=y
 CONFIG_MFD_STMPE=y
 CONFIG_MFD_ROHM_BD71828=y
-- 
2.52.1

