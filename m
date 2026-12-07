Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665695;
	b=XjIrN6gqBb/9vlD5bQSrG0hNYdb0FUMBx7StMtd7jd8PpHieMFo/oN8OMZgqc4DvwiYR
	 5C6vU9sUB8qazgXk0ECAoVw5q4bfHJmvko4lEUNZ2KQZ5NN4nVAFnype+WHbsTH6D0S7t
	 73+h2fV9kOO1SbfcOSsqkAQK8m2ThNZtDBk7ZzNJboK7Ot94ZMRc10rRe8R993t6E7WPE
	 QrGvDVhtYy0LbW0M9xv6Eqom4nXCeodVDcJj7LuudrRFzL4fjiM1Wfnhj2capl7kH7kl+
	 o/bfWFnaOK5YJizteu5NOazeVnaUvn920RWMn6S328s3x+SuOobeSrl/LwJcNXJmFvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5kolhI2rG68YlVVq8HvbyiZLiYgLfykZ/vVWPiYrziQ=;
	b=KxoxDwRLAqq9Jo2n4Npyx+neCjrfgRGKZTRn8hwxqq96wrKkI3sDEZwD5nyLAomWWkaV
	 AHBCN7MGLcYkIAU8Sm2oPh08YIBsoX/763w52VPaX6xcGbzIaWiErk56axU2AXX0bWceV
	 TkbpWBltIxjcKEpH9Qm17GXpQFuclWlKuuUI0Ke+fFe76aCx2AQ7OxinQHe6SR2d8ehne
	 3YHRkw+ShKtmnwNjyAizFS4WFk2ZnMTDAVLdDNbp+YEJ3U6lmCUPA/oJoWFlceKbiIVMF
	 Qs0QcmbIVVbt6Y3OIv72hUFqH18mz4O7sgTog4jPgQVOXUEvTaf9maUKsQDThhNfrKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hS1Wu7E6;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0858D606A31D
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 17:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0858D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hS1Wu7E6
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f05b465cd1so24921435ad.3
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 09:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796665694; x=1797270494; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5kolhI2rG68YlVVq8HvbyiZLiYgLfykZ/vVWPiYrziQ=;
        b=hS1Wu7E6jaDdHljN6aI7lwicz27tvsZil5QaRbv9gkFQoQtxAtcCSflJxtc2PKzQXO
         RbuUU4iaxizH+EbRxmRiSeHarDAcH1P9ozi7J5ulk3rycOTZNEYW7QNdOw/MCN/vm5nW
         CTz1phwkdzLC2RCyPSSpL4Wzrun9W8/86xYKXn8KQOOXiSF7Xc3/GG1pgwVmXH4fKaGu
         leVa6MMXL1RJvh/nGpd8pVeKKE9gkzCCEYLypWPBZpaGoYos+wPHVEgJjcQ6+AcLJtwA
         emfzeSFDHVrt6zyT7gj0hj5teO1XtMlB9tGIbySnlAkX55/P2FFrOK71ysSOZlozvMiS
         o2+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665694; x=1797270494;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5kolhI2rG68YlVVq8HvbyiZLiYgLfykZ/vVWPiYrziQ=;
        b=xe9j4XfZObFgY1C0/dwXqPIWhKhCAzsNatBtRFwtjUE21mSzMLGCLcI1Nm48X+wmrF
         dZyjaGgoSHRSGK6fW+3uVmd+FxOl86OajWQGMmleezhzv81TtHZul1MWCagUfw9YZX90
         Xtq0pKp6x0jeigKhSVb7Kpj4gSbDr/Fni6msHP2p3s2MM4BIvzrbhJ1WzHQ1OtdLniU3
         Jm11St9Bm3pVZrDixmiZSOHti8pTBhC6f44zTQNZFkfpLg0RnZAHYfly5YW2fLe6ofOs
         oQuCE49LT1vSocrTjt4QM07GxBWoKyHz4ct929ktHrVUqys31PK+5o9lFh8L5ueTGZBY
         M5ow==
X-Forwarded-Encrypted: i=1; AL+hErE/czz63TJU7M6YkqCMiC8kWC/lhMz1x2k6agu/+wOkSx4cQhughGirqYJG6AFp8SRjPz4=@lists.linux.dev
X-Gm-Message-State: AB4q+uHdyg0vA5slwmt5+kmIXd1vak1mkhrU6/PlxK2G/qf7jUoIOmoF
	aRGotglw0Y4PUlTBvtsPiuih1zXfE27zJ8wUVbhxxpS9XtFPhEzUqpPG
X-Gm-Gg: AZFdTZeI1uM/u1aXfSnspai2Zf/VEb2wJTBWtVZGGKHKgdu299lEWLyhmndoNFoguVk
	SPQo2XBctpETMQ7dM4/25GB78TwnTpfvu0R7eRW9BljTn/X2Ro57cUEn563cTeGfwA8plZSqH0W
	ARXRkaX3Y+ZT7P8UOnFP3mVeVSW4FQeOrocey70JfQCFQNDgFLE4tmNkiXJcV4Ee3WIXM+KOqj9
	BnMT5dZj+MfUWOgbxtKZPrE3FRzQvUVCgK8EoxfLsrwXCh/2+CZvcu7UsaoJ4R3qHM1GGSQNrFT
	/M4j6jruc8aY1/lWIF5yC+G6SCEu7JHItRsvKAxulFMZs40dAwtmO05O2e7zDMhhHlg3LtLgfAq
	osUxu086g2qEYM0s/xrYjPaEQXTAvlS9ugzSnTTjmPnGQjwVOHvxUSGRWWn711JAXn+mrphIayl
	ysOW6dwgjxEQDyCKmpT7W3MvkDHilxT8kg5OwLdydxJ3eVKDNZpEl8U0rpYHoxxJ5v9aHt9s70f
	G9pdQNl4glg7w2jPdROc7vv8jFPMNUxMjSgc5ea0wfg1hQLLVf6Xk28+wG9pSI9Y4VWW0YvvP0o
	k14oShqpqnzlVYuZL8JPMJyzPQS0RS63naOcEUQwywKvOeYESz+NJRR7oY/GTyoOPQqmks5u+DK
	xJwJsBBSCrqDg9wqQNR4uCJSEnorQ+cP0vZ0bpGJsO14=
X-Received: by 2002:a17:903:b86:b0:2ef:e32d:b4a0 with SMTP id d9443c01a7336-2f1ba1a2115mr97606325ad.31.1796665694220;
        Mon, 07 Dec 2026 09:48:14 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-592e-19d3-d0b1-8e30-d4e5.dynamic-ip6.hinet.net. [2001:b011:2005:592e:19d3:d0b1:8e30:d4e5])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b798ef28sm54548265ad.74.2026.12.07.09.48.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:48:13 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Yiwei Lin <s921975628@gmail.com>,
	Han Xu <han.xu@nxp.com>,
	Haibo Chen <haibo.chen@nxp.com>,
	Yogesh Gaur <yogeshgaur.83@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-spi@vger.kernel.org,
	imx@lists.linux.dev
Subject: Re: [PATCH] spi: nxp-fspi: Fix runtime PM usage counter leak in exec_op
Date: Tue,  8 Dec 2026 01:48:05 +0800
Message-Id: <20261207174805.4047-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <axbtRR9crCH5hYGu@SMW015318>
References: 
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

On 2026/12/08 01:30, Frank Li wrote:

> On Tue, Dec 08, 2026 at 01:20:03AM +0800, Yiwei Lin wrote:
>
> Subject:  replace pm_runtime_get_sync() with pm_runtime_resume_and_get()
>
> >
> > pm_runtime_get_sync() increments the usage counter even when it fails,
> > and the error path here does not drop it. Use pm_runtime_resume_and_get()
> > instead, which leaves the counter unchanged on failure.
> >
> > Signed-off-by: Yiwei Lin <s921975628@gmail.com>
> > ---
>
> APIs pm_runtime_get_sync() should be removed after convert all. Can you
> grep all for each subsystem to fix all instead fix one by one?
>

Hi Frank, for now, I have only addressed where `pm_runtime_get_sync()` was used
without proper error handling(leaking the reference).

While replacing all calls to `pm_runtime_get_sync()` with
`pm_runtime_resume_and_get()` is a viable option, it would result in a many
commits. Would you recommend applying these fixes on a subsystem-by-subsystem
basis? If you prefer this approach, I can follow up with the corresponding changes.

> Frank
>
> > Found with a Coccinelle script that checks runtime PM get/put balance on
> > error paths. The patch was prepared with the help of an AI coding
> > assistant (Claude).
> >
> >  drivers/spi/spi-nxp-fspi.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/drivers/spi/spi-nxp-fspi.c b/drivers/spi/spi-nxp-fspi.c
> > index 66cb58f95fdb1..814b4feefc8e6 100644
> > --- a/drivers/spi/spi-nxp-fspi.c
> > +++ b/drivers/spi/spi-nxp-fspi.c
> > @@ -1136,7 +1136,7 @@ static int nxp_fspi_exec_op(struct spi_mem *mem, const struct spi_mem_op *op)
> >
> >         guard(mutex)(&f->lock);
> >
> > -       err = pm_runtime_get_sync(f->dev);
> > +       err = pm_runtime_resume_and_get(f->dev);
> >         if (err < 0) {
> >                 dev_err(f->dev, "Failed to enable clock %d\n", __LINE__);
> >                 return err;
> > --
> > 2.34.1
> >
> >
