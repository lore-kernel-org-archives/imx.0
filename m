Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753445;
	b=Av8z/muqbEwVEx748hiLx/gZ8aTxUFNW+msO0tUr/i1RN7qaVw7ssGbtK5g4FFaLY9pm
	 Ne5biD36+xgMKlfSWckIZYfjeqbazMFUtJNso1hAoX2NHoCYpYM4B3IveVKd2+URY3lBm
	 UeipaTJrrxmLPSLlEl+F82MQ3nYs1J4JK+T0UIBfEamkfEguwJ3FzokH6ksumPL/Nn57/
	 xQy2ba4hgbWQ/4Yvyys0g0qK+WWCzTnc0EJrNZ8oNq4NjOES9j/sZAceuo8VcZfnb+aDy
	 Lw11jSrednb/JnlJxOS3MM+e1iRlQepwjvD5fYxe44UifI7wM7UGgmvTFwsCF8Pr/YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=skdMSLKGDi224oi7mBmbWFlCLbNz4HRt1pJxWwOCRj0=;
	b=NLQps9voNZYC1zgcAme6WitPxLt3slNr5ZlgQBwBmpKRJlBNbLWDw2tCfCaCSIr8xjME
	 p/qovYBg/ALV6amM1HCxOk4fLyAizZL5i1OUyZvWb9/edmHlenNKCLbQHweJPDCCP3LF9
	 8hZMb2cJ+r2lko4nU0lRLChbkDLeiWBJTPCid75VAwmNci7jazHDHVpNNOZT3XUnaQazx
	 SEW0SkxGOqJP/CKXTswdAXCPglGXGOLSjJ5V5tnrvdi6LZaJz6iJ43vRNHYM+BkidOoEM
	 FrentKZILdddW94AA8o04ouVGjxQii6jgfLBdIU4Uo/Lf0kklhkO5q6v+nLTcv1aPaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ttmf/fwA";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B1D606A69B
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 18:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26B1D606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ttmf/fwA
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4aa5833c263so106938f8f.2
        for <imx@lists.linux.dev>; Tue, 08 Dec 2026 10:10:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753443; x=1797358243; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=skdMSLKGDi224oi7mBmbWFlCLbNz4HRt1pJxWwOCRj0=;
        b=ttmf/fwAZtKxgfKUEWhRk5+VSQKVEQHkB6Cy2hRb5Zgpw45Z+GLV+KOrW3vjN1ws+5
         5MUHGdeG4+7AGxBEnXsaNI77r5L6DiVwG+buF/mbbzxYRQ+wTj5JKZz0Co1HrwqJccDS
         8BhZGk1s4ogJPGwRjJKz4yoHo/ehzIvy38aAgQsaWnjI8I4mRICSuQ2VGwdHUQbrHhqH
         fJAv4MqqkNxLI6TfAiWqAhmNEiCJAD1x3Cj4VBmzySUpdnfqaVUon1n7qqBzk56ZpXOF
         U5KitRAfFqLJo5bJDafTKaat7rL+aB7MCUKr2BRsSfnwRqeHcCQKpF1rppuOrMJpc8tu
         F+5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753443; x=1797358243;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=skdMSLKGDi224oi7mBmbWFlCLbNz4HRt1pJxWwOCRj0=;
        b=TXeXVCJ4x4uhxHTES9evJRYiM4hmnfZt45XpowK+pI1SMyy3TEoM2r8MVD7qNF6T8I
         Qz4lpRDd9NmsCScsdkr5PO0dmnCCX1UZ2rWb7G1dsyz/wwWPgvcFflndQ14nw8YQ0yam
         6Ewh+XnHRzDftgbjkkSBTHVD0WCpRtrSJdvOFVt9qKMY0eOnqQIilfbgYIQtG4nQX0Nc
         FcsGhBLuGBFs1NMu65TaK6rH8SHV2XBUnecvct0tvPJDcXRlhIRwkDuBdjjWNIOhkRC6
         P7uCjqABzwfxFYnmoKjkmQdX0JtE8EXRO5HNFdTd0QTm9NgdnbJ4s+LAgHekvGF+68sg
         EaNQ==
X-Forwarded-Encrypted: i=1; AL+hErFnqipZbUashGjWxqFYbvC7SOm8aXNV2PkSsiPL2QTdLNOEPI8eKn9GQXONti/eIRv27w0=@lists.linux.dev
X-Gm-Message-State: APuU4Z8FeeGgc7E9FSNwoFjskI+frwx8vo73EaiN+9jc2zbLmznpCWqV
	NRND/9apmMnjsTgJFDmD0h+Vs1yuFOjpE43lAss8YLOj0+dS6Mm/IZrY
X-Gm-Gg: AZFdTZc+EJaFL+YHJd0mKEwdGL26xVNkYMdL01PNnOGkop6647fVAyL3+iWEJLXLgwu
	h7/GQco7Diht+W2TeqmxyI64ZdR3XxgbY5GmXS5Ai/nXkX/ZpHA70T38mFWdgpQd41EgM0nUr8Y
	h/rk7Z5/SL/EMCW2EooZq6UoD0klBfE7vp6mtR0mjoYdJwhW0fpMTZDEoQlnkuk8UmhoMqbTBdC
	HZLma1yKYqbIQrogDvy1Loy3tXyg5yiwMppEid2AWnKaLTDGQX8jcX6odb4gj4Kq+DA0Sg7sqYR
	BNLVObLjGuvKCMEx6kWzzGsEP43I5m761c2lqGbb/rui0HRUZ4gbqjJLE78nrFl9z24Z+0sfMsx
	aCMpa7e/9KNEN8iZdgkng92nSUYugXgJcD2roGOuMwpJLhl+4P6ORF4yFB++uudNajDifA7D4mK
	ne8L+/PaN6up2aWj/Xrje0ML7/Ca0JpPwWHBMDx/m3PhzGlknH0FMxovXKnOaLVQFJvOcXms7tW
	1I8HiftfgiPTqZ3Zdj/dFpVFxSNQ4Kvwvmjd6fN0fU44Wysvi862kvzUfaTLXKEYNklW0mQ1pLz
	E+ZMaFnKO4G5Z5GxYCXl6QvBWalB94zED7kdBmdX3XOYq3pBnOMx4OQo
X-Received: by 2002:a05:600c:138d:b0:4a1:777b:8a12 with SMTP id 5b1f17b1804b1-4bc0ed34bf1mr3091215e9.14.1796753443380;
        Tue, 08 Dec 2026 10:10:43 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ecb97a8sm2446845e9.12.2026.12.08.10.10.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:10:42 -0800 (PST)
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
Subject: [PATCH v4 3/4] i2c: imx: unmap the DMA buffer when a transfer is terminated
Date: Tue,  8 Dec 2026 19:10:35 +0100
Message-ID: <20261208181036.1795541-4-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208181036.1795541-1-mehmet.fide@gmail.com>
References: <20261208181036.1795541-1-mehmet.fide@gmail.com>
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

The buffer of a DMA transfer is unmapped in the DMA completion callback
only. When the wait for the completion times out the transfer is
terminated, the callback does not run and the mapping is never released.

Unmap the buffer in i2c_imx_dma_wait(), after the transfer has completed
or has been terminated.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index d8b4b1df2fa8..fbfabceb29ac 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -469,8 +469,6 @@ static void i2c_imx_dma_callback(void *arg)
 	struct imx_i2c_struct *i2c_imx = (struct imx_i2c_struct *)arg;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
 
-	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
-			dma->dma_len, dma->dma_data_dir);
 	complete(&dma->cmd_complete);
 }
 
@@ -485,6 +483,8 @@ static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
+	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
+			 dma->dma_len, dma->dma_data_dir);
 
 	return result;
 }
-- 
2.56.0

