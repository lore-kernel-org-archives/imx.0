Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721696;
	b=o/GF9D6B5dIQEzeL2oIZUd8A5Rr6XDitmnr+nEksg/IAVksIlu7n8WyjXtRYoI6UUxNJ
	 CQ5D8B3cL5v4gNDKCFyYwx6Tn2KwWfynmEJnkXr5oI9aVM6+ie9y6W1pIk1QJHnU7KYvK
	 md2HZLIt8C74DdXgmbdQ0tgiCuIt2yQ3VZkDPsSsS0lwbL82Zsmnp1tCFGqTJYZVqA8pd
	 WPeaPZNUH6C4TorYxrArApijiw+Y9z99QfOm5mQ8jBOly8PnzHOESjN7uuF2B0ekCRB/b
	 ratZ256gV+oh7ilbRpIfmeex7nNRyU9ZYWzFNBvDLPQcYQGR0m1nHdFfcHNGD8qaNMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=H+N9Dty+4MBgotgIUYrJn13Oi4td+B4TN3UNcfH3mKE=;
	b=q0bJREzCCyCLb6qSyLkAw970uCps6xOuPzB3IF3vdW65RPPjQ+/dzATsEi8fP5GZzm/K
	 eR3nVHvqLg9X8vQQM8YdB8D2hqaJXUdaSmtPVyYaYzPlCAKCeyP+Wx5Rrp8Ct75v7mEYm
	 vVf8o7oICDq8vy423fBpYHj1Y2XRxgQW09RXTTI3pAoD9n0daqmRC7wUnKvgdLu7iCaFc
	 7O229ZQYdPjfiBstCP7ROmKI8oRogxqDznJpt563sh33w9uK5dnz5hQ7urmGTGejtFSQr
	 dZ11FxmZKjpqyOiqTRRI8lXTH/x7z7lZDZ2XwRtuBzXtPpJspoh40LXNyJGsaTzCFPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g96ykTd7;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09C51606A31D
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 09:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09C51606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g96ykTd7
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so414001f8f.0
        for <imx@lists.linux.dev>; Tue, 08 Dec 2026 01:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796721694; x=1797326494; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H+N9Dty+4MBgotgIUYrJn13Oi4td+B4TN3UNcfH3mKE=;
        b=g96ykTd7/D72xVK7X7z9vXdCNvnTzFtEdw6yc9aaQIlBV9jh6UNZnxiUoDAyB0SGBj
         58jRK25wIjeRgjZNyqq7X0HJ9qMQpoEoOXidWwq9h5Gg2qv9GCA1ePskflwtWu0F0GWJ
         xxNN19RKFb3j0DAa26cOT5KZ0D2VLiJqgKD5W1JHqjEltd5snR+3Yr4zTjEfbkBKuTDr
         5eenKraoDTkt+udgVV6y36kFt4UYg9cpbyflazq7vyD9lVC993cyVsOkL707Y2jpPAI6
         yn1G0dr9d5T5/fLEDa8CHJpsLP4OqYd7q11B2ANE8k+Wp8en459Ae0WgRlWXXr1cXvsy
         Ud+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721694; x=1797326494;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=H+N9Dty+4MBgotgIUYrJn13Oi4td+B4TN3UNcfH3mKE=;
        b=BEPKpYkoxV+35iL1yVRSllE0fqOuvTjZMvJjV+/yUP1TxQbMEWC7NGCAjBU7IKlhva
         43fXoGQz2abwKq+DLEygDECdIiQXS5L7OkaAI0dEuYcbjvOUXCDqB+ZJRDacn+d8C8OR
         NV2YB3s+njv9cSn6qsmpUg1W22sTX2AHRuYD6bTkkbVHViCgmkJC9+Ctgjb0ew6X/SwT
         9md5i0OgICeMUFvrRP/t5z+o+24ETXdnOLBQipJ+oMY4fcZpQWT/6uqeKKRnAvPsMx0a
         o7c8YkUVTuxCeq+oYvIzGuQqSgZHwVBJh/5JqW+Apgvl2m5ELtmnUgPBwV/GZWULYHHr
         jw8g==
X-Forwarded-Encrypted: i=1; AL+hErGFHv5cwlfQKxZrxNiU4xB7Faf4zkSKSbIQLB4taXJGaWVrS9Vbwr9sKcvjRnYQsId2lEc=@lists.linux.dev
X-Gm-Message-State: AB4q+uE2wbdjW5ESCqzzb4N5PhfGQHhAzl7cGJTQGiYTDavR0jik13NY
	5MJD6F2x3w0PkN34H7xKgLNqm4RZCRTSRQpiTaceqaYVYwQYlll3f+fY
X-Gm-Gg: AZFdTZefiBBl+shfi1KhYgOdn2ARrWzhw65c/y8QhX9O1yK4ysY0CdRN5naALJue7iM
	rJjM+EenMa8yNO/QNguOd1mkCi+zmHVFTPjOMITVbwq+47ibt0kZBmQ6YabZib7FOODGjpIh4wN
	hcDzA452+kxu1jvkZ+uCbfSA78d9l4cXg+HpbFhEZjbVT+dz4LfM0z7lMa0UdZvuXKoSmza2EsP
	bxA7gnvZpnO6JeG5KQEnc36/uD2j0Hkr9jI065+b5DtbZRsEiVy51HSEv9QCtcC6aWVYk5nMLUv
	naxe3qLoQAJPhWYDHCvPQJV4WQniaOJ842/L38HA4n1bZKLWNhye2o/KTH5Nre9PgoMpcEjdSh7
	uIDH+iNCuuJeiOuNGCXjxr3dLV2/1M9h/LE5IDwRqzp0A0hdIc0c16FdI32RnuUGR/pv0Y+gkoE
	Y4vVWwXhn1G08JjOrxMr7NYctOsl9XcFdPG4jhRMv1Led6oVWQQvj0TchMFxSh5CaXDAj0n+7Vf
	0EjixVcZJg9t4G8sz0YR237d33aquHQEMppNDpE67aIUOKkejkvGkMIXLIF1IDkEOaZFmqSst7M
	DtqdZxLKEcrasXORFA==
X-Received: by 2002:adf:e011:0:10b0:490:39ba:4359 with SMTP id ffacd0b85a97d-4d1e909a82fmr18527853f8f.23.1796721694328;
        Tue, 08 Dec 2026 01:21:34 -0800 (PST)
Received: from owl5 ([192.44.12.31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17340187dsm29935761f8f.27.2026.12.08.01.21.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:21:33 -0800 (PST)
Date: Tue, 8 Dec 2026 10:21:31 +0100
From: Gary Bisson <bisson.gary@gmail.com>
To: Fabio Estevam <festevam@gmail.com>
Cc: Frank Li <Frank.li@oss.nxp.com>, Eric Nelson <eric@nelint.com>,
	Frank.Li@nxp.com, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, devicetree@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] ARM: dts: imx6qdl-sabrelite: Remove undocumented
 'gp-gpios'
Message-ID: <axfMG-xfzK9O_ePQ@owl5>
References: <20261207193010.158276-1-festevam@gmail.com>
 <axcRKv8CICV28Zgz@SMW015318>
 <CAOMZO5Bk1+kgr3Kfn=oeJMHC=QqLYRqvL9vq0yX0LLMd+zSBxg@mail.gmail.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAOMZO5Bk1+kgr3Kfn=oeJMHC=QqLYRqvL9vq0yX0LLMd+zSBxg@mail.gmail.com>

Hi Frank & Fabio,

On Mon, Dec 07, 2026 at 05:35:26PM -0300, Fabio Estevam wrote:
> Hi Frank,
> 
> On Mon, Dec 7, 2026 at 5:04 PM Frank Li <Frank.li@oss.nxp.com> wrote:
> >
> > On Mon, Dec 07, 2026 at 04:30:10PM -0300, Fabio Estevam wrote:
> > > The 'gp-gpios' property is not document in ovti,ov5642.yaml.
> > >
> > > Remove it to avoid the following dt-schema warning:
> > >
> > > 'gp-gpios' does not match any of the regexes: '^pinctrl-[0-9]+$'
> > >
> > > Signed-off-by: Fabio Estevam <festevam@gmail.com>
> > > ---
> > >  arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi | 1 -
> > >  1 file changed, 1 deletion(-)
> > >
> > > diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
> > > index 308db8af7371..a94428e3c25f 100644
> > > --- a/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
> > > +++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
> > > @@ -366,7 +366,6 @@ ov5642: camera@42 {
> > >               reg = <0x42>;
> > >               reset-gpios = <&gpio1 8 GPIO_ACTIVE_LOW>;
> > >               powerdown-gpios = <&gpio1 6 GPIO_ACTIVE_HIGH>;
> > > -             gp-gpios = <&gpio1 16 GPIO_ACTIVE_HIGH>;
> >
> > Actaully, I want to remove it long time ago. But I am not sure that
> > gpio1 16 control what. GPIO1_16 connect to PIN33 of J5. But I have not
> > found camera module's schemetic.

The camera module was a KLT JAL-OV5642 V2.0 module, with a daugher board
adapting from J5 to the KLT connector. That J5-33 is actually going to
pin1 of the module.

According to the module pinout, this is the strobe signal, which is why
it can be removed as neither the driver nor the firmware support it.

> > according to datasheet of ov5642
> >
> > F9 GPIO0 I/O GPIO port 0 / AFC port 0
> > F10 GPIO1 I/O GPIO port 1 / AFC port 1
> >
> > Most likely connect to F9.
> >
> > So I think it'd better fix binding to allow control F9/F10, even through
> > driver have not used yet.
> 
> I'm adding Eric and Gary in case they could help clarify how GPIO1_16
> is connected to the OV5642.

Acked-by: Gary Bisson <bisson.gary@gmail.com>

Regards,
Gary
