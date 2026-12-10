Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925906;
	b=PNU7all/OMrk4gOCHteB1sENGVT+QDyqgI0+9oiEwlhUqFVRPaT8FgiOtFSEe0WONPWr
	 Iw33wHyzUlELLhIQv9kS6EzY1olwnuzhPJGCUrmlaiXQAbt/szvcp1wfHef+HMNnNoWDo
	 G3u5z9l8D2p4nQrE0Wj5qghOkPB2B0zKLQ8M2ozJai3yP5jXm/2p+txI6HmJG++Octcin
	 yZYxMbpXW2Opsg7pE3okqHZ08jEAH7hM95cKf3OtuRaUEaRADtQN4K94QkQasV3wN6e0n
	 2585VoA6QBU2ZXmYdWE8bkmJYHS8/q68ebyiQXFwez5mdNbYaqhhATWNXFKvBCo5RFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925906;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=VKSiv6ROoG6Heh/cA4tPsdkUKsMQDm4ahgGqIft5tCM=;
	b=jSq3Ea5orb9qHCJqb81saxzJk6jSc8Y+IcI1dTP82UNa9r2U0TU7WvFHLLPem/OiG62b
	 A6IukLk+UlbE/2GlyYjL9h7/La9X8gtBnonvP4vwtU6rp9+TkAhsaG9vvwntY3wMUQDU+
	 cvy7ZiWBMcoYIRu0DGG4FZMk5LLtEHKDWqJeP6vT9YKAktZPLHmDL+Qa8cqzwFLzw7O0x
	 N8GvpAyLrRkxvXYXtgsi/rSOCelIP3RhzPmW/76ILIuzENG0NjWb9EL+OH0kYezCQNRLJ
	 LHcdmHB6d/M847uYXI31Bw8QKh5gS9YCKm11vhPKDFcsb22XBo0vuy2UlHvxqmf9btQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G+XRkmNN;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9053F606A31D
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 18:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9053F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G+XRkmNN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796925904;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VKSiv6ROoG6Heh/cA4tPsdkUKsMQDm4ahgGqIft5tCM=;
	b=G+XRkmNNZgkKW25NaYKlXQ7aI+j8arAwbKk4IPXV1kuCqMb0H7yRRvcsdPYAlco8rXPVsu
	2T3CINBmvC9zbtvpI61NZ9VCGNdR1GTR3cHLusx8xC7jLkLnaUG89l6tu9gYRHEEQJ2XgN
	11Olv/QioQ2BvFbnurWDThxAzRJ2Siw=
X-MC-Rep: binary re single
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com
 [209.85.167.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-437-JuLzvYt1PIW01kgzoEXeVg-1; Thu, 10 Dec 2026 18:05:02 +0000
X-MC-Unique: JuLzvYt1PIW01kgzoEXeVg-1
X-Mimecast-MFC-AGG-ID: JuLzvYt1PIW01kgzoEXeVg_1796925901
Received: by mail-lf1-f72.google.com with SMTP id 2adb3069b0e04-5c16f4142a3so99669e87.1
        for <imx@lists.linux.dev>; Thu, 10 Dec 2026 10:05:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925901; x=1797530701;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VKSiv6ROoG6Heh/cA4tPsdkUKsMQDm4ahgGqIft5tCM=;
        b=TrjltBvXWTUUVxV8Pp6zWIkzRLg0EKpM8vTrMahbwnKSCPPW3BJZaWFGIuGqouU16z
         3AZbG5r4rzwPuEZl323MNCWQz8UWr6cRd9K0F2g8fXEAQekdUVMdPXFsdSKLqTMOkAqv
         tTO6sjJs5Hrczfs2u7l9Kh81JQxfreJ5+vZt4zhUcYEQDbMYc0Ju+2k04CyL47KiJzpR
         DlDU4fY4AOSjmXTHty+qXQhTBxsBgjlm4oD/Spew6hCuwHjsHFVxof4Chw5Q20IlU9Kk
         47xc4N71BRtOccs+ZTaELakmGWNjnHZqMtSIEIgGwEt0oHM+ituY6lEcRbohwmdjgLgZ
         3tHw==
X-Forwarded-Encrypted: i=1; AL+hErHeEF3VMoIWworSm0OWTozl24yMg7hGKiVeqmkp/JYQroBVTJauScCxLt72PbmNJTWh+Vk=@lists.linux.dev
X-Gm-Message-State: AB4q+uF1TkV4cO1FNxZ1NIzIkGQWgsUk6dFGBgGOs3isjxpofZzPvf77
	tvPX/RAUrXL4VYJ5032uUxW1FaPGekytXWjorVvyCCBT3ijv3/4pRWMCmWwpP4ERwsPCorRSflu
	YEyUIWH4oPM3YGlxiX2ZQnxSlFh6XgkglbSHKlgHo6HXVnynQoyDXWOrD1wu5SBzH2A2NnF7YlX
	lrCro+htoIaCnTXBiIIhN3e9UtmL6b
X-Gm-Gg: AZFdTZdpZuwfgxk4aI4hiXkrgOZ9jAZ3p36ThDoOU1Hqgekcoia9foOPra6X9+TU8Ff
	l52aAquuWXg4DWgzXr9J15e1hBTPNHfeC82kDDgwCQok5MV5TPCUHI4/iGL+ktxd+ngsdeQy16A
	IMH3GBOR3+Kr+h4GK7+qqG4TodUkuOLLcscRhuVOdCMJp1qXuYhE6Jv9QS
X-Received: by 2002:a05:6512:3d0c:b0:5c1:57ce:d4b4 with SMTP id 2adb3069b0e04-5c5054afc50mr19310e87.2.1796925901168;
        Thu, 10 Dec 2026 10:05:01 -0800 (PST)
X-Received: by 2002:a05:6512:3d0c:b0:5c1:57ce:d4b4 with SMTP id
 2adb3069b0e04-5c5054afc50mr19294e87.2.1796925900699; Thu, 10 Dec 2026
 10:05:00 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com> <20261210-b4-s32n79-mru-msi-v2-6-1a6a67d990c8@oss.nxp.com>
In-Reply-To: <20261210-b4-s32n79-mru-msi-v2-6-1a6a67d990c8@oss.nxp.com>
From: Enric Balletbo i Serra <eballetb@redhat.com>
Date: Thu, 10 Dec 2026 19:04:48 +0100
X-Gm-Features: Aa3M54onM4J-Ch9XfvE2RH88sQZuXI_iQE2ss_qn6Icj38s--vjUGfimGYMzl9w
Message-ID: <CALE0LRsPj=NBapLaDqcX=Uwv8f8zYgGSz+XZy14WFczz9PtHpw@mail.gmail.com>
Subject: Re: [PATCH v2 6/7] arm64: dts: s32n79-rdb: enable the MRU MSI controller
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
X-Mimecast-MFC-PROC-ID: M2IZvVwxiFUMCUAUlJnLY-FRWV4xxk8_XiF-r4RS05w_1796925901
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ghennadi,

Thank you for your patches.

On Thu, Dec 10, 2026 at 12:57=E2=80=AFPM Ghennadi Procopciuc via B4 Relay
<devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org> wrote:
>
> From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
>
> Enable the MRU MSI controller and its eight MRU instances on the
> S32N79-RDB. The board uses them for the MSIs of its NETC endpoints.
>
> Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

Tested on S32N79-RDB. I locally enabled the NETC IEP18 node
(status =3D "okay") to exercise the MRU MSI path end-to-end =E2=80=94 ENETC
interfaces come up and network traffic flows with interrupts delivered
through the MRU MSI domain.

Tested-by: Enric Balletbo i Serra <eballetb@redhat.com>

> ---
>  arch/arm64/boot/dts/freescale/s32n79-rdb.dts | 36 ++++++++++++++++++++++=
++++++
>  1 file changed, 36 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/freescale/s32n79-rdb.dts b/arch/arm64/bo=
ot/dts/freescale/s32n79-rdb.dts
> index 897ba24ac03a..1a679079c0ed 100644
> --- a/arch/arm64/boot/dts/freescale/s32n79-rdb.dts
> +++ b/arch/arm64/boot/dts/freescale/s32n79-rdb.dts
> @@ -47,6 +47,42 @@ &irqsteer_coss {
>         status =3D "okay";
>  };
>
> +&mru_msi {
> +       status =3D "okay";
> +
> +       mailbox@0 {
> +               status =3D "okay";
> +       };
> +
> +       mailbox@40000 {
> +               status =3D "okay";
> +       };
> +
> +       mailbox@80000 {
> +               status =3D "okay";
> +       };
> +
> +       mailbox@c0000 {
> +               status =3D "okay";
> +       };
> +
> +       mailbox@1000000 {
> +               status =3D "okay";
> +       };
> +
> +       mailbox@1040000 {
> +               status =3D "okay";
> +       };
> +
> +       mailbox@1080000 {
> +               status =3D "okay";
> +       };
> +
> +       mailbox@10c0000 {
> +               status =3D "okay";
> +       };
> +};
> +
>  &uart0 {
>         status =3D "okay";
>  };
>
> --
> 2.43.0
>
>
