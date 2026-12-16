Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380205;
	b=PoJ0J0sKqnOUgRvvKi83vo+QdUzYJYy4yPAaK2+cSC/Q3EXpUgKohG76mCz4vjXK4NW7
	 NB/0IVJDJfhn6bXoNHMd6W8akEhu27Pj+8u1g68f4v1xuo/vgU1h+uBS7MPEQTcSYqvku
	 tMZjwuJVFaTrAf0o6muISDXbCKs3t78PQM6sMd12oJ62XmsCfZWtCoRhJQDghHQLCO/IB
	 J+RXhBuSTMh25vQmMsvf2TWMR9bvxpwrzNYFXZyNqtR9fMs6GRu/c5Ut8NbP8mL/IHovb
	 7ITAFjp1dHpewi4epvDR7BkkuawmDKGFhzXI37lypeV79aptuX/EIw+bGtol946ytCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380205;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=WyPBH39w6RN6jYOX4cg5sNV99GF9zvlSPyViJFleuJA=;
	b=cd12pmmier7QNbtTvNhU4WNaSxSvwDHZ8H0su3E9BrHPQiVwQB2YK1+6Nzk7yeLjrOnG
	 sphnVzIcjwn5iHs0g4XvcZRwDbHCYoYEcIQkV7dSncwBsBDlRTXpkA04S1PgNyOfoh8pe
	 76ED00s3Vn8qBf1WwrSgUNIr5olVa/XNvmBR8juX8XU4XxyzUxaWTlBhZ7wE2PWpOpL2N
	 rEnO8LCep+S13q5scBLV3pEdEE6x3yWuQjEStNZiLuTnHEZ58T3uPF/rgKAovcUP9pAE6
	 IZx0KXs6KMi6jSNGJiVbIUUnoJZYAlf9CeT2Yw1NrSD3q05Fi5ybYmzwl+mgARen1/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HTxLUwPn;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D924606A321
	for <imx@lists.linux.dev>; Wed, 16 Dec 2026 00:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D924606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HTxLUwPn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797380204;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WyPBH39w6RN6jYOX4cg5sNV99GF9zvlSPyViJFleuJA=;
	b=HTxLUwPnpeamLttBQ/13LbwoDkrIq1971Wu7dRaxKFlxeOnEb7intdQVPHrf5rbl3fabBK
	7M8BDz47zAbNNE78bMB4KuEwt4602LnYxKrSiXDRs4/+mSpXkrghsh1QZ/nrPnbXY+iNrs
	vd0+jyzeClM+uDDcnGbBaGvporNQlKc=
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-351-BQ6oP8r0NP2tMpY9HcDMFw-1; Wed, 16 Dec 2026 00:16:42 +0000
X-MC-Unique: BQ6oP8r0NP2tMpY9HcDMFw-1
X-Mimecast-MFC-AGG-ID: BQ6oP8r0NP2tMpY9HcDMFw_1797380201
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869accaac2so888223eec.1
        for <imx@lists.linux.dev>; Tue, 15 Dec 2026 16:16:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380201; x=1797985001;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WyPBH39w6RN6jYOX4cg5sNV99GF9zvlSPyViJFleuJA=;
        b=x26yDd/XOze9+3nE0SbzFlDHnp9uL1HCw0ReZVvm5kLid4VHn8ymJrtKq3zGCifoAb
         9EE1gQ2/IpsalOF82wGCYgD0nmnTgeGN+pZcipef3kq68FQmKtVeJR2M061yd3kQRiLU
         uaPme5st+VZZRM1mzoeM+zcTDdGfOuWhtVMGV0amp+CL/p/yJfjjGpAO1TjjdqI+9/Ee
         nm0dMm8E3cqVBrDbrpAG8Hqvnwd+FN5WcWq0Shi8QIhi7YTy2m/O7gT82WzNPU+9RjB8
         YHl4pGIwkyXysIAwaJFtB0bHUKRPgG6Ev5qgePr2p6xgvNO+lK51cEiZ8TY4EPpMAD2Y
         mH4w==
X-Forwarded-Encrypted: i=1; AL+hErF1j18594Cu2clUEvQv5knB9We7rolhMsBuqAN4t307N+/UKNFvjG5Xo0WpAW/P/8/dhlM=@lists.linux.dev
X-Gm-Message-State: AB4q+uGT3CjwY28vL/RjvPKj7c6qiyEQ4j9SwoJEBagDNPL8/CXraQSU
	2j8MexlUvIvNcc/MRHq6mBBOubxTEy1glXuwwU+anMQr0YH18D/zCbb0SB7JTv9K+goBAL6HZbq
	ar7LqQUUnihgEg8s3dTUfLLXM749BMAD/TcDm8lT31coNjzYx5t6HLg==
X-Gm-Gg: AZFdTZf93SvUYepjSL4wCRBi1vFK72KTE7M0Aec1Qn/AuWOSdEf4FsurKnVBvE61t2d
	pwugkFcqmqa76A0BMGNM1s6opOp8qzi2tr0W2TF6Ds1d32w+Y0GFlPS1iGU+eNV7J4ELybjqfCG
	J4cBaqlyAji6Ws41uz/ZKVOsb4qH87adoegk6NKmsgprWiwiKPNBCMuCjDulJsmQStiAy2OdMTW
	ggWRKKoEdTcFLGa5lubcoZY+tu8EpoSLOj9mU5YPPKvKfpKyb8wl/cHwoGETWl572K0Z7ZKSj1x
	+9azL2cY7MQQWRCxhcPRca3LbHVYZH0Rtsph8sdBk5C951+J5Qbz17PMqiRevl1TYBEwOHoNflI
	txWagNU3Q91D4mpnVcyj5HjGQ2Ry+1eygjmzBDI+8O8v7vJOlbV7Vbx9zpCplmrDFPooR5S+nEH
	cNegwlDuqF8Fk/6uBtgjYXIPkNrKo=
X-Received: by 2002:a05:7301:1689:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-38a578f5068mr448669eec.1.1797380201089;
        Tue, 15 Dec 2026 16:16:41 -0800 (PST)
X-Received: by 2002:a05:7301:1689:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-38a578f5068mr448611eec.1.1797380200425;
        Tue, 15 Dec 2026 16:16:40 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb ([69.43.42.202])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cdbf8sm7884798eec.6.2026.12.15.16.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:16:39 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Tue, 15 Dec 2026 19:15:59 -0500
Subject: [PATCH v2 3/3] dmaengine: fsldma: convert to
 subsys_platform_driver()
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <20261215-dmaengine-subsys-v2-3-3b1313a6c2cd@redhat.com>
References: <20261215-dmaengine-subsys-v2-0-3b1313a6c2cd@redhat.com>
In-Reply-To: <20261215-dmaengine-subsys-v2-0-3b1313a6c2cd@redhat.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1269; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=4Tmbu8lGeQaZL/DXr9wvzNR0+qaGHWPJMjK4TlBKq70=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLIVb4QG5r66VrA5f96L1WGf/Z6sk9E6U//xR8Syp5Hfp
 2/gWFNW0lHKwiDGxSArpsiyJNeoICJ1le29O5osMHNYmUCGMHBxCsBELt1m+Gdr3rh2BVfQyl+Z
 JxtP/OW6G6+itnFD7H5jmfiSswVed7YwMsyze5x917hou7f5i7erNnU13fY/v3DS0WWhT3dMVfy
 b+JIRAA==
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: R9QzcA0JTrXLkvINo9fDDGDU3TZp6lhpZhy5f0dyrzA_1797380201
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Reduce boilerplate code in this driver and convert it over to use
the macro subsys_platform_driver().

Note that this driver previously displayed a log message during init
time, and this change drops that message.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/dma/fsldma.c | 14 +-------------
 1 file changed, 1 insertion(+), 13 deletions(-)

diff --git a/drivers/dma/fsldma.c b/drivers/dma/fsldma.c
index 99a878ed1444..fd3dca7616a8 100644
--- a/drivers/dma/fsldma.c
+++ b/drivers/dma/fsldma.c
@@ -1431,19 +1431,7 @@ static struct platform_driver fsldma_of_driver = {
 /* Module Init / Exit                                                         */
 /*----------------------------------------------------------------------------*/
 
-static __init int fsldma_init(void)
-{
-	pr_info("Freescale Elo series DMA driver\n");
-	return platform_driver_register(&fsldma_of_driver);
-}
-
-static void __exit fsldma_exit(void)
-{
-	platform_driver_unregister(&fsldma_of_driver);
-}
-
-subsys_initcall(fsldma_init);
-module_exit(fsldma_exit);
+subsys_platform_driver(fsldma_of_driver);
 
 MODULE_DESCRIPTION("Freescale Elo series DMA driver");
 MODULE_LICENSE("GPL");

-- 
2.56.1

