Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825711;
	b=5Dt8BYRf7nA/eFsaKe2kVtAEkwh4ikTsSMg2P9EIH18d1r46Z4pLpq1sVIiUyEefb2qe
	 nkSaxuKXWK9BLuj8DQ1tf7gkAnttQeQqPc5/EpU7AB1zHU6xxniSd5W4/1KjaOpIhXh3K
	 gtCGvyzd1mLm2Id1AGtsF8pifANTZdl4K9hD2MLUpTk2PPm/2bCjyOsBAsVu96z//6+ZZ
	 +sdg8jXqwzDCC85GLZDjdtlZQMqlCrbDaRUA7oLTaWmFUXXZBHBdTahCuoN0shJBgsU1i
	 f2Lkz3RsophnfV4hhF5or02yBo/utbtaMkBhfueyrB/jYD6Jacv05pVtZyMN+pc7eeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6YjseDbzEGWZuFGnhrEXL305gK3yscjt6vbMNdsWvOI=;
	b=0eP2xah/pBnX8I5umcrLGAniuY/3Ow4cSst+5mQSfAoY46e7iYw1jNjBRnAhDrkHhxHq
	 dd/u2XxigiiyRcgz4extonFwYv7QTKiV5BsOdEDCSz4khBC5SAOdHWbtzKezI/GVP5ize
	 /10NkWPKAIdtrFnYbBYzJD/Ggha76eliqrl9enVA07Bk7JHs69LoabQKUtQTQwWj9d1lL
	 c/2d5VMPFIpr14LU+iBPpGK3baMz8t4QG3fvePz1n352Uh4EYLF49orGuN0njwSO4sSZ1
	 KhzxD5FeQj0hZFYDGXhHlcYcyxllh30k2sFP0n0gzFoHMjZlnScwN644ss71eN1rx7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oFk3dJAU;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9472F606A681
	for <imx@lists.linux.dev>; Wed,  9 Dec 2026 14:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9472F606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oFk3dJAU
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so493916a91.1
        for <imx@lists.linux.dev>; Wed, 09 Dec 2026 06:15:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796825711; x=1797430511; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6YjseDbzEGWZuFGnhrEXL305gK3yscjt6vbMNdsWvOI=;
        b=oFk3dJAUUpSXvQfTKhIB6ABfryidVO7Khx4M0lmiTEZoFQuHtDySc40fvM7n/Asjc0
         E+TM67pz8Mvrd4J2Vm7S5XCJq1Un1JIGZLsJ9LlNVhwvTWqQ4RUH3spgrreiwtBgfv03
         iq8fxyLgRszfY+07GA2UDl3PGmjt2arLEK86g+RnCuE9w38Ly+WQAkuHinT0Z9dZ02SX
         V6kMy98YfWgwPdbRCW2qSPTUV8UGvKEOcHjJSAq9DYoxNlESjHWbgCsOfn35XUNlgohs
         oQCA3Yqcf3bu+UADyKKoE93HmJH8eMCyhhc/r6S17vFNsZWQVD+pEt+8Izm194fu0+wo
         fNuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825711; x=1797430511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6YjseDbzEGWZuFGnhrEXL305gK3yscjt6vbMNdsWvOI=;
        b=aF4txJfQ9tzD78YFnYRD+c3e4KAh29qCshvjR/EapP1Yo2kgyq2SSiG/yM7/zoY0iS
         mgWH6reen5tRSviqk4HlYJlOuO9qMukyb4hdymFlIQ1bmrx59i+LFSToBYaDsd2cchIj
         k744D/ondlp2l3x9ZV6izzeniHQetOtjO4PrgqXujsBizVsgUmff9L9YnasrdtPapmTc
         GmOvrehyMwlfoR3aW8Lkk23zbzJE2dfb1V50RlfP/NbhZSyYqWu65yc6VKwJycmZTT93
         hC3twZ3B9/7Fxfpz9Y5Ef3aahFSr4nHxX4/DErhBtW90N7HbrcByjuGcoMFNWkabbI1f
         ezQA==
X-Forwarded-Encrypted: i=1; AL+hErHm67VXJ+JjZPI5FMwc4582mLVb0l5X7BlWvu/J/RKHMVj2lsqnAEsInJvQvduWoFCp9Yk=@lists.linux.dev
X-Gm-Message-State: AB4q+uFdF9RyNC6alqPIPilPz127RKT3GbRCBdreWOCGWH5QR76XO88Y
	f3Hh/IBImz/fPgIi60Q18/L65/zsJZPweFcMKQScfhswWyrScUe6lb8y
X-Gm-Gg: AZFdTZdXLVu3lOoJtEZjVLXMb1WBpqhll7g+2K02vAA6J3SBi+JwYre9EjIIfQDhPe9
	QxPFgkmJdCiS13vKvQ3clIlLK9PXZbtJYjPIgi3IWl8YRCSXsbxFEQion62BA1sXNDL9O7HeByv
	KsQ1DRvr/K7X/VtIdWiaACG5eSRmOeh0+EqHQrklyWp6nvHGgiAyDwk9ZARY/AtyUn6+tV1wbLB
	GlI+nsPf+zUoZ0H4LvHuEVVx5iGjitz/tfOHn0K4XjqZjeObrK3rXJpYCzim2dQTUFTF98Z0bJI
	sITvoqWp0WuaLlp73GUiVGeIaJp+3fiN/VsHQQOwr5drGdFvPFGNNCa5U//YBMqN0vCZ3ZcMnMh
	9bdIh/duInFw9NwGQrR7almhjIpMD90CuI8Yilupa8FIhI/Es4Nnj5HlHapDPqPcnXdsq1jaX4F
	4MJsVYDjCtuKS+91i2KV/vFbQKmmnqeVvv25XVePvDb6jQdUE+mV2IJZQ71lPSpB4ldha5JVBNj
	uX39ar9E1JR0T6UdbNm9M51s4e4bjndsJZEPzMmK2BOGAYLy/rJUSQb355refTEFuDCv52bkBzz
	vRw7auVS9bWQ9FmvuMJVQwX9Ur+dgDsVRTZGcov9cGRaDxxPDmhEEwDP9mHmN4IdM0ATt1zrA3W
	IVSYPKN4It8KeIWxhW0x2oKPDOd3DD2qP/WCJT6npy/w=
X-Received: by 2002:a17:90b:4c0d:b0:3a4:b0a1:c7ed with SMTP id 98e67ed59e1d1-3b86f596c33mr3046269a91.13.1796825710805;
        Wed, 09 Dec 2026 06:15:10 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-7932-5069-162a-9c7d-6588.dynamic-ip6.hinet.net. [2001:b011:2005:7932:5069:162a:9c7d:6588])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc864949sm1799680b3a.50.2026.12.09.06.15.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:15:10 -0800 (PST)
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
Date: Wed,  9 Dec 2026 22:15:02 +0800
Message-Id: <20261209141502.31465-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <axcKiLF-Cu8Sm3Aj@SMW015318>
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

On 2026/12/08 03:35, Frank Li wrote:

> On Tue, Dec 08, 2026 at 01:48:05AM +0800, Yiwei Lin wrote:
> > On 2026/12/08 01:30, Frank Li wrote:
> >
> > > On Tue, Dec 08, 2026 at 01:20:03AM +0800, Yiwei Lin wrote:
> > >
> > > Subject:  replace pm_runtime_get_sync() with pm_runtime_resume_and_get()
> > >
> > > >
> > > > pm_runtime_get_sync() increments the usage counter even when it fails,
> > > > and the error path here does not drop it. Use pm_runtime_resume_and_get()
> > > > instead, which leaves the counter unchanged on failure.
> > > >
> > > > Signed-off-by: Yiwei Lin <s921975628@gmail.com>
> > > > ---
> > >
> > > APIs pm_runtime_get_sync() should be removed after convert all. Can you
> > > grep all for each subsystem to fix all instead fix one by one?
> > >
> >
> > Hi Frank, for now, I have only addressed where `pm_runtime_get_sync()` was used
> > without proper error handling(leaking the reference).
> >
> > While replacing all calls to `pm_runtime_get_sync()` with
> > `pm_runtime_resume_and_get()` is a viable option, it would result in a many
> > commits. Would you recommend applying these fixes on a subsystem-by-subsystem
> > basis?
>
> One patch for one subsystem. at lease for one pattern.
>
> like this patch change.
>
> Some driver use
>
> if (pm_runtime_get_sync())
> 	pm_runtime_put_noidle();
>
> Use another patch to simple codes with pm_runtime_resume_and_get().
>
> you may find other pattern, just group it and fix all.
>
> Frank
>

This patch is now patch 1 of the spi series, please ignore this one:
https://lore.kernel.org/all/20261209134249.28957-1-s921975628@gmail.com/

I didn't convert all pm_runtime_get_sync() callers. Some ignore the
return value and put unconditionally later, so pm_runtime_get_sync() is
what keeps the usage counter balanced there. I only converted the ones
I think are worth changing.

> > If you prefer this approach, I can follow up with the corresponding changes.
> >
> > > Frank
> > >
> > > > Found with a Coccinelle script that checks runtime PM get/put balance on
> > > > error paths. The patch was prepared with the help of an AI coding
> > > > assistant (Claude).
> > > >
> > > >  drivers/spi/spi-nxp-fspi.c | 2 +-
> > > >  1 file changed, 1 insertion(+), 1 deletion(-)
> > > >
> > > > diff --git a/drivers/spi/spi-nxp-fspi.c b/drivers/spi/spi-nxp-fspi.c
> > > > index 66cb58f95fdb1..814b4feefc8e6 100644
> > > > --- a/drivers/spi/spi-nxp-fspi.c
> > > > +++ b/drivers/spi/spi-nxp-fspi.c
> > > > @@ -1136,7 +1136,7 @@ static int nxp_fspi_exec_op(struct spi_mem *mem, const struct spi_mem_op *op)
> > > >
> > > >         guard(mutex)(&f->lock);
> > > >
> > > > -       err = pm_runtime_get_sync(f->dev);
> > > > +       err = pm_runtime_resume_and_get(f->dev);
> > > >         if (err < 0) {
> > > >                 dev_err(f->dev, "Failed to enable clock %d\n", __LINE__);
> > > >                 return err;
> > > > --
> > > > 2.34.1
> > > >
> > > >
