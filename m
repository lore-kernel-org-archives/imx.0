Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926322;
	b=QsIe64dG0i3J9/9oaJOHfi8MSYDCmpkaNmyvMikEO8ouH26CJDkvuO6KvUrq75+TeAEQ
	 Jd8kJ9zMxeVmGx3bQ4qxk2IFOeKCT51eIiAT0H6SqHt7/kz8P2wjQ0bKwEDw/GtIytCUk
	 Wgvs0qfHdlZsmZ8LTVGbdY4LKdPjG8lCG5TAEXhEi3lmjG7x13M4mccODpHwirM4cAEDN
	 RDbrQRCBP8ydGtQ6TNBhZNgsTxbKVBTZ4BgjTTexWG/B6tc9Eox7+TmgjvZPWHwUBzqZ3
	 gIdUZ2sNAdsC8HCCL6hvwEJ+2jpLiJQZo7adM+feX7twS+AMRi+mzdnxJls9JKRFpNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926322;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=I9fpoCSTUbvVeR9VBhiqehe8tG6GuWLSmY3FXw0Tgcs=;
	b=RCPpLkr1QOHEHNPEYjMS4kZHIDSEOeIOe8R10EpQO//+LjQ+yxUORrwj5hwZVpMTAKay
	 8nhju3sCf5//xflLw/k8ml4KLsPXW19lcRei0KasqgCnNQ10imWfHgx7KgG6K3oKdQ9i2
	 aeGkkzH3Kl4bnJridb7yglPjCFOKiOsGtRFGQG28LToMtg4EB9Af6V/OXud0/9zCP1KMD
	 XgAz3DJ3KPAQg+xQBIUUBzzfZwNEyGssSdcJ7pnFeDEWShDyQBR7J70evNc6r1AWrDzcO
	 Y4sg/fJw5wHLMdyIyJ72XLAkm6XzDde+Iow8fN7bXCK3hCVI9Q3gjrjYefPCRTLWAfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=L976UbAn;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98D29606A68D
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 18:11:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98D29606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=L976UbAn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796926315;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=I9fpoCSTUbvVeR9VBhiqehe8tG6GuWLSmY3FXw0Tgcs=;
	b=L976UbAnFwfviCtmGwcefYS4jCalAdgUVMkqZFMXkosxYS+618gU6Px8eOUI7AYNIGSo4t
	tZ7E/NR1uzxF6oGXNjawjZ3Cb8cRCpOFZCKnlTEH1znMeS1lZBfYXWsPL40WdpUaVN9LVn
	fn+LqQjdOTVUbAdnWvTU2jAj5hRzFZ4=
X-MC-Rep: binary re single
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com
 [209.85.167.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-610-Wig8NKL7NiOW-a68D8Lj9Q-1; Thu, 10 Dec 2026 18:11:54 +0000
X-MC-Unique: Wig8NKL7NiOW-a68D8Lj9Q-1
X-Mimecast-MFC-AGG-ID: Wig8NKL7NiOW-a68D8Lj9Q_1796926313
Received: by mail-lf1-f72.google.com with SMTP id 2adb3069b0e04-5bff2a0a112so186016e87.1
        for <imx@lists.linux.dev>; Thu, 10 Dec 2026 10:11:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926312; x=1797531112;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I9fpoCSTUbvVeR9VBhiqehe8tG6GuWLSmY3FXw0Tgcs=;
        b=xkV96loZOllRVU6pNoNqVKQ2glNs1sa75OEKXQ6HX/RlWQyEQv3lPuVD2pbHcPjqtP
         4EJae+kFyJWe0v+cMaHSbDnke7U30dQINTZX+caDoezLhJyRO6rZMdHiJIkX5rqCEI+t
         BK6gcxEtf1/+q9GxJ71EhTk5bKQoigkBSrBEQknp/BZmR+AgNWkDGjuzMaE9ar9r1N1h
         9RRpHOO7uy6yhoGz6SNd5QSSaKiBMa8dkXwohhVkzU8ZpqYKDUSwU44k3lIyTFpOLdin
         xs3+7zIw/AYR/Db1x1geWxyJASZ7Btk7uwMo4m06SJVljs2XeYkj+x/N5t/HlLoRmrTx
         O3sw==
X-Forwarded-Encrypted: i=1; AL+hErHXbKyJCDVhmwHairPWPnu8jts16KpZi0UmseCVXvpDJczlxFWNdZ8dQHf9eI6QFa+WHk4=@lists.linux.dev
X-Gm-Message-State: AB4q+uEtg2wOj8xw+/Cr6hU3N7sNCTLUhehDuJnuFwz87mR2+OIg6Mx3
	4ORpM9hrRJ49Js5w9KvVhttHOaLJjBAJDTjzrMsIYZlZVp6xEYWv3E1EmYhRv2YYsBaGTA19qE6
	r56N2Xxyt7NmGSnuuQTSMphliuzAnmRTA3bf31jdXpB7cN4Jy9YU5kxc08wR2WwwQ5bNvHNizjS
	4DC3+INS38vJdKCqAIZxW0B+156jzK
X-Gm-Gg: AZFdTZcMW1sYzj1/wfk8gMNE5FtNEheXaDzYnQyZ7aroImnl7xDImzuSkw7VlCJFGnq
	KvpF4lAzVx1eKfnjGv1nedbXbtX7ev6P5aCUz9ZXGbNrA29JnCoVuH8zN8ksNVqF8l+i66NEOqp
	mP3p7iyECWfXdheWK1LtRH4onof/DZxWyaFe7NhG1oTkanQ6+pTsjvNolU
X-Received: by 2002:a05:6512:6ca:b0:5c3:a850:b957 with SMTP id 2adb3069b0e04-5c50552e3fcmr17062e87.5.1796926312610;
        Thu, 10 Dec 2026 10:11:52 -0800 (PST)
X-Received: by 2002:a05:6512:6ca:b0:5c3:a850:b957 with SMTP id
 2adb3069b0e04-5c50552e3fcmr17034e87.5.1796926312129; Thu, 10 Dec 2026
 10:11:52 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com> <20261210-b4-s32n79-mru-msi-v2-7-1a6a67d990c8@oss.nxp.com>
In-Reply-To: <20261210-b4-s32n79-mru-msi-v2-7-1a6a67d990c8@oss.nxp.com>
From: Enric Balletbo i Serra <eballetb@redhat.com>
Date: Thu, 10 Dec 2026 19:11:40 +0100
X-Gm-Features: Aa3M54rN2BXhGR04Nz2ROvc7xUk2kHLsBgilfq2rSI-u8v4JgHSpzRQpjiFStgc
Message-ID: <CALE0LRsmR+dk2W4zh+ry-c-Mp7_dU=JyOButpUsRNrhBW6Uu-A@mail.gmail.com>
Subject: Re: [PATCH v2 7/7] arm64: dts: s32n79: route the NETC IEP18 MSIs to
 the MRU
To: ghennadi.procopciuc@oss.nxp.com
Cc: Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	Rob Herring <robh@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, echanude@redhat.com, aruizrui@redhat.com, 
	Radu Rendec <radu@rendec.net>, clizzi@redhat.com, NXP S32 Linux Team <s32@nxp.com>, 
	linux-kernel@vger.kernel.org, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: nUTvRxKCKly9BftHzQkR_2rnaX0VVI6wZ6savwjAGow_1796926313
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ghennadi,

Thank you for the patches.

On Thu, Dec 10, 2026 at 12:57=E2=80=AFPM Ghennadi Procopciuc via B4 Relay
<devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org> wrote:
>
> From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
>
> On S32N79, a hardware erratum prevents the MSI writes of the NETC
> endpoints from being translated by the GIC ITS, so their interrupts never
> fire.
>
> Replace the msi-map of the NETC IEP18 bus, which points to the ITS, with
> an msi-parent that points to the MRU MSI controller. The MRU does not use
> the requester ID, so no RID translation is needed. msi-parent also lets
> fw_devlink order the probe of the host bridge after the MRU, which it
> does not do for msi-map. The iommu-map is kept, because the MRU driver
> maps the mailbox pages through the SMMU.
>
> Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

I tested this on S32N79-RDB with all the series applied. I locally
enabled the NETC IEP18 node
(status =3D "okay") to exercise the MRU MSI path end-to-end =E2=80=94 ENETC
interfaces come up and network traffic flows with interrupts delivered
through the MRU MSI domain.

Tested-by: Enric Balletbo i Serra <eballetb@redhat.com>

> ---
>  arch/arm64/boot/dts/freescale/s32n79.dtsi | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/arch/arm64/boot/dts/freescale/s32n79.dtsi b/arch/arm64/boot/=
dts/freescale/s32n79.dtsi
> index 7d36c19d1f0e..d7f869d4cc17 100644
> --- a/arch/arm64/boot/dts/freescale/s32n79.dtsi
> +++ b/arch/arm64/boot/dts/freescale/s32n79.dtsi
> @@ -234,7 +234,7 @@ netc_iep18: pcie@241200000 {
>                         device_type =3D "pci";
>                         bus-range =3D <0x0 0x0>;
>                         iommu-map =3D <0x0 &smmu 0xc0000 0x100>;
> -                       msi-map =3D <0x0 &its 0xc0000 0x100>;
> +                       msi-parent =3D <&mru_msi>;
>                         dma-coherent;
>                         status =3D "disabled";
>
>
> --
> 2.43.0
>
>
