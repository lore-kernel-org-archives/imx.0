Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796649893;
	b=LzVxQRe7nL7NF908mn052+aiRrtWd8BHpPsfyJWROe+wBMtr5aDYWfD3DGdzooHEfbau
	 aRCetjP6Bfs82NlpluzMii0B1YFNIPFS4UzCMmyqH8svO0QVZf+Gytysd/ifY/lJ1q14Q
	 zw55skkFNDoZE8vZsOtmaYdUFo08QGUWDik7FGnNhkf/jWnH6fdq5tZJTkb74LhMqDvTu
	 a34s7676FcHFq2GSjCBH6k1j5NoTviJjMvJG8AeeZhaCDOdbuTN8M2wKWH5vAGBXHVAmm
	 mBosKx4ZDQQHkBhWDpwkh+8gA9K64GNadNeCN8Hmo4dKu6AVTAULVBRPi+cxw25qRUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=m83HXA7K4QUHXu7mTEFLvYqpZfEvnd4MqjF+lFGf8d4=;
	b=UJXHIfsXZAyF610SjEsL9bllLV8TBNVq5mJE9PpoxMgM+nR14nBDNWkjeVc8WkPTjRpY
	 +pnSFhgkc52IVepK1+uRcFYLm5kAPz8PVq0YYn/Sq7ojjcjyIIEfjJ+tSZDn1226cm7zZ
	 5otTQCErlT4Dfd/anEE8J7xFNXW4vO14lz+m92cg0mWZNymd9WB0w+ne1SLSznO46sBuQ
	 eOvhVGJvBT/XVUgij7mnoohtxuCFbV0+MP6oT7bIbdAHlR9Vqbns+sgP5ikr2sKFLj0h9
	 idKCsoOZF/EwnxLvCcMgiNYMFtEPAi1tASFrCwfy8IxXafraIfPrclq0km8qwzhrbLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SZMWv70p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C717B606A321
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 13:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C717B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SZMWv70p
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8dfe501002eso1132334b3a.0
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 05:24:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796649892; cv=none;
        d=google.com; s=arc-20260327;
        b=lr/Foqej0bxxqK8vmBpjk9LWjtYPEuOe3t0SE2BKDLOBdAF8/Q4Faec83OySJud3B2
         UMzyBDHayCDwvDaP4/nd+EdGsXF0CAPqiBwLcdfHr4i7lLzhFwQycuswVi/TXzhO50tq
         Eh9ztEStr+n9/X6g67ydYTfy4er1FLIFQnG+Bq6dEGYTXMTQ6njVYXYmah6v+gRhmLx3
         yse/ZAUxrsFSqaBNkiP1owgseuWMN6/vUHD7Yqa/cLMArrKDqPEJ/Z9zkYGQVtLtg5+t
         AIXlm6g0GUAyDF3HpD2WdswW10LX+nx+vOFbxJj+YFtd6CPyKuANQdv35h4E/fmt6sch
         A71A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=m83HXA7K4QUHXu7mTEFLvYqpZfEvnd4MqjF+lFGf8d4=;
        fh=FtRVkBdRqM075izmMrljcPbm2e2NuvS6Ns+N+58ZF1o=;
        b=UxD44HZQGorT/8Y+RiilHPHAcVEjjdHtbxeQ/CPqdnzmL6A5E5GFN2Ops/fP6NTPLE
         CvGEPdIOqgk6sUPEzlE3eWqe7KJ7Q2k3zF7F47G9pqHVCet0lHACsx05YbtzB6fPaNGB
         0di2vBXPHh8B/81sNzbGeYfF9DmLVADL+H0YI8wyumta3qOSN1vtQHMrpkUXV8Q88Bmk
         x4UIL8pijypsS2iopXi/XxvXv4rVspXzEYW/OX4lTahksRGhefU9ofxeNxwLp5w3Gp+6
         /XNWq1nVRmwpgmNhx3NVDAhTMeMAqfMcYM1fq3re0mMAFVTjogW55XtFfhgTmhQMqH0R
         znzw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796649892; x=1797254692; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m83HXA7K4QUHXu7mTEFLvYqpZfEvnd4MqjF+lFGf8d4=;
        b=SZMWv70p7nZ/JOucd3Pcikk0KsWUhhz25nU2+hlyXcAQCkC5SKeiAt6ht7wkdZpgYD
         5LN0LyhopJvTkJqleQ5vNb/jhTHInQkUuIZUJ8IBXyK9hpIqz+ZBa4mg6aBKCKCrbHJY
         OBAMJK9MTslfP2rbvAl5Ibf42YMMtDkG3sJDtvKnuVu7v/X4/DFVGKfZ1obRN+fl8jH+
         OeygL4wasR/NisNzUY1fVm1wpjpVtnPLrRc+KO7r/P7PI1ZYkyZvVpmk51oezJAl+1P2
         JesIOxvb4ScZGgDUxPoVmCEvmkcjrbZVgflTek2a+lHdocP1Po3LACjekQntPrKyilYE
         hjKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649892; x=1797254692;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m83HXA7K4QUHXu7mTEFLvYqpZfEvnd4MqjF+lFGf8d4=;
        b=tpeSeKq+t9zTq7KJXh02gRjeaCs2hp2EBHvgr7tRphQyLGDy8mmkttC2lZa09mvKwH
         B/zRDD1xwHrWifA+Km58RsounYnXzQvMVS2f/Vgrk6peS84sC7zL15ESNNl3O471v4fC
         poYTh0LEL61aMadVBdYN7Fkcc8IObnklK9l8iyuGbD5BFUVJ02fP/BY9gY/P3ngWu2aZ
         vMcNO1GGbA42sJ04sGN8Dynf8kCEtsZGy8C5Oj4eNJoTQwiC0HbEUnVzPEj4S+yjEoGb
         aJeo5aOXXokdRmAkrqW4Xmg1HuKnp5m8F3Yj8oqPyzcbARV0A9vI2DEA1B/v7IHfqQ7V
         UH2A==
X-Forwarded-Encrypted: i=1; AL+hErGamT7vJBjJ1jREkeqfgeLHQbk1QuXVRlMkclPccICi3cNxFUfpZx/Z1rmF4MKSZl2Pp0g=@lists.linux.dev
X-Gm-Message-State: AB4q+uG6nqZMKdVZNh208H5W7hCYLCEA3U8ddg0N2nR0ng/E0FBYyw88
	OV7cZCKsrqDd48Tu5AZM0b5di47d0KWhvpUmFKxTsK6u/J6rRJKo2VfHHK9WwzQ/HmMRR49hCsE
	P9zq9/Jb2R64GoXQObd55SSCnQ0duBOI=
X-Gm-Gg: AZFdTZdne41lqsuKBjguhnOutCP0p7zdBNv/pAYKVA+NIKvWBAe6LXmfdkxO3zpZMZ+
	f2lTilz56VXYqvP8rU75g5lstRKwLC79KdFY4Qf36Si/AgZYoMjqThrFz3ocGbp9btswXCBfBXV
	y7/sedpXzXC4vn8UpogcJsa8LVXzU4uciiv5espc7iNDngx3WKgkqDRiivq1Hasd3Vm29ivs+D7
	dlQm2ulIEWQreoGbdW8tfqsdOULS3ZPQa4PcNazmsEo0taxva3w6S7ug7mJQ5nMdto1CQVeW/gF
	WHTmKLc1JzthNfo4jt9JbFvhHLRW1zp5J7AHPkl88QJRGwmiSoz712kwVaEy8zs5IFUuZloVtSA
	VAUuuW29VNs6ZGHfSnrFKrlRM3GnqEpS8NrKiEXTSBK+tv9KVu7YWoY9YbQymqn+smGmIs7Gdpv
	ezt78ytsJIERE6
X-Received: by 2002:a17:90a:fc46:b0:3b5:4ce7:33de with SMTP id
 98e67ed59e1d1-3b5e06a6562mr8938959a91.64.1796649891879; Mon, 07 Dec 2026
 05:24:51 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261129234207.138115-1-pmazzini@gmail.com> <20261129234207.138115-3-pmazzini@gmail.com>
 <20261205014712.44844-1-pmazzini@gmail.com> <1ff26cb3-f0a6-4adc-b7ba-c8cf32c6291c@sirena.org.uk>
In-Reply-To: <1ff26cb3-f0a6-4adc-b7ba-c8cf32c6291c@sirena.org.uk>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Mon, 7 Dec 2026 13:23:43 +0000
X-Gm-Features: Aa3M54oKFdTCQMExO7xMg1GVR3F5vLyBd9fs6hf6C_OrSji4U9Xp5hGQHFUnTBU
Message-ID: <CAAxh=juJdDXqv+Ta5yWTEyoZOsu23RPQm-zVSZn8NHEE2rUfBA@mail.gmail.com>
Subject: Re: [PATCH v6 2/2] ARM: imx_v6_v7_defconfig: drop the SY7636A MFD option
To: Mark Brown <broonie@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Alistair Francis <alistair@alistair23.me>, Andreas Kemnade <andreas@kemnade.info>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 12:15:54PM +0000, Mark Brown wrote:
> defconfig updates generally go through the SoC tree.

Ok, I'll resend 2/2 for the i.MX tree after 7.5-rc1. Could you take
1/2?

Thanks,
Pablo

On Mon, Dec 7, 2026 at 12:15=E2=80=AFPM Mark Brown <broonie@kernel.org> wro=
te:
>
> On Sat, Dec 05, 2026 at 01:47:12AM +0000, Pablo Mazzini wrote:
> > On Sun, Nov 29, 2026 at 11:42:07PM +0000, Pablo Mazzini wrote:
> > > The SY7636A is no longer bound through an MFD.
>
> > Could you ack this, so Mark can take both patches? 1/2 is acked by
> > Guenter, and both depend on 5f828ac25ef9 in regulator for-7.5.
>
> defconfig updates generally go through the SoC tree.
