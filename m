Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571094;
	b=DbeOvtYpS+ZUn3gZm0T8GuEAzxtySCwqPEkvoOatopY+2/FycQ3kl7HDPhlXLfuDIUTE
	 WaSxrz5auIWJ95PhjT++QwXV9/N5xGDSLG8x4xsS/pPhgfwzeFDFs+sYGQRy6nMDLIXa5
	 sG0ft0RVrgQ38PfNs7DvVPp1mRZUu/NuD6/o9kGLg9CQpSkrrF/pr3GjPAUgJZYdKkJ+e
	 rnOOzcUtKrXX1BlSpTuQAb1ruu3idQclp57OvMSJuBGPwavmrLq4mtpMcSeG+mWCP193A
	 qBj34+rkRk1fSCuJqsd2aGVxEhjLN+EL5gOHcBXMWpMo1Ee/YBObMPQ5Vf96tNBb46g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=z2iv+zUlM/bZt1f41YaTi1cujX52YWjT2F3MJuq7pJs=;
	b=GqXDHNjlOAGZtFwrNPN3B5/uZV83RjVucr42O64F/EQhg+4Q+bzQS4ucoSP9I+ykx/qy
	 lSifcCv96uyhquWs1ssCM657s3Xq2cf/jqtrJ5lTTXEwm7m2i05vRJoZzgdDZ7GZ/xOr6
	 zcgPL1NOgOzqFYMG88eV5VHORb6N/WAAleSXJ6y+M6wxXcb3rfufzYctfwOvu3x6PeDmy
	 lkVuJNL6uEMW5HjNyeUmbn6uvjqIK7/W5Oqzs7bbIXDTlBSDaP+osIMZtTsWf7HY6uJpP
	 Xvj2cAwCn0FjfxG8VlaUWhh+Ph8FypAhU+3FlvCqSnXzWxTSWGPHk0baE82/ypYWX3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q5lOL9R+;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECDFE606A682
	for <imx@lists.linux.dev>; Tue, 29 Dec 2026 19:04:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECDFE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q5lOL9R+
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93cb7f9bb86so1346972785a.2
        for <imx@lists.linux.dev>; Tue, 29 Dec 2026 11:04:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798571092; x=1799175892; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z2iv+zUlM/bZt1f41YaTi1cujX52YWjT2F3MJuq7pJs=;
        b=Q5lOL9R+UqtQJuuBUt8mDLjiLUgfS/LzQgQ3Lw2mRAtWu5Yjzi7ogXlUmIW9ltSyPF
         6CbWwGo+QJ7iHMxP4zqyMzP6OR5WYyK/tzTbfBp+mwNj0KHorinBryVM6K6E0U2M9KcX
         t/Bo4SDJlgFuMyy+DvG3yQHr1oeiSV2J+cfWOz7wkHtwI5TJwwZ0iX8dCMF49lHeSnET
         NvvqGnsMrHTbwg+TVMUSx6QQZPL48JQuMrmWZ27TqvqHTp+tsTg6fBaWkbw0nlccw/EZ
         a4Rr4DdcQ6N84NUa6cWUDF/tMwEF8/02G7xcEE/Yy9TLEegUaPVqy3sH60sFXlHawe3A
         9pxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571092; x=1799175892;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z2iv+zUlM/bZt1f41YaTi1cujX52YWjT2F3MJuq7pJs=;
        b=RQBT92cZfr5GIMUVSLUBn8mb3jVEQ8GRJgrf5ZXIeqzAEotOMaiwspoNc7tDry+7Eq
         +2XmTuF6X/Pzcab5nLunJQf2Or2S+uVrm5YD/mZOcq+LsCoQgKVM/rSsYB25FI/wffsV
         AMnfNhnxOrXTwa49+g27kR8VYNn44WCBcESZ0gXe83sjusmYxPJ1u5E0OH1TXbOsGPnF
         mCGyWSupmBwoqhMovJB6ndQMk7G8Vnew0yyGJp/CmPyIFod/mFU3DuoYgU7GGVs2nOnE
         KCLnbUK45C/RVk5AtBysb69qR4X0YuJGZNtFe7gF9Bi7RE7EEh+H2HtrpETkPVOpzKaY
         R8jA==
X-Forwarded-Encrypted: i=1; AL+hErF8RxhXjFOABGPYuGrv0P4v3emF7BUmtD+nTieBTfj02mhapdiVsbnJp/sIx/O7Xg8NNOA=@lists.linux.dev
X-Gm-Message-State: AB4q+uE7cH0Zr9BmhWRk+9TOuRXpw9MiPtLTiVdrIAPdvWTnGGoxbEWf
	/ofioXuO1Uv6AJ+lScQpPMvRjg7jeX6De0b4lef5ZNcey8jB9xOx4Ezh0hC+gx82HuK0ggGQ4tV
	KGS+4Rdjnmg==
X-Received: from qkks8.prod.google.com ([2002:a05:620a:1308:b0:94c:9193:91e9])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:29d3:b0:94d:319e:8738
 with SMTP id af79cd13be357-9562b83dc6cmr4359593085a.30.1798571091608; Tue, 29
 Dec 2026 11:04:51 -0800 (PST)
Date: Tue, 29 Dec 2026 14:04:50 -0500
In-Reply-To: <20261217132558.2526772-1-claudiu.manoil@nxp.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261217132558.2526772-1-claudiu.manoil@nxp.com>
Message-ID: <willemb.35eff5fe3d2a9@google.com>
Subject: Re: [PATCH net-next v2 0/2] Fix ENETC v4 VF reset for erratum ERR053454
From: Willem de Bruijn <willemb@google.com>
To: Claudiu Manoil <claudiu.manoil@nxp.com>, linux-pci@vger.kernel.org, 
	netdev@vger.kernel.org
Cc: bhelgaas@google.com, vladimir.oltean@nxp.com, wei.fang@nxp.com, 
	xiaoning.wang@nxp.com, imx@lists.linux.dev, s32@nxp.com
Content-Type: text/plain; charset="utf-8"

Claudiu Manoil wrote:
> On ENETC v4 devices with a hardware coherent interconnect (currently only
> S32N7), a VSI FLR loads SIBCAR and SICCAR with the register map reset
> values instead of the values programmed in the IERB. The DMA accesses of
> the VF then do not match the coherency setup of the interconnect and the
> VF does not work (erratum ERR053454). The workaround is to save both
> registers before the FLR and restore them afterwards.
> 
> v1 implemented the workaround in the enetc driver, in enetc_pci_probe().
> That missed the cases where the VF is reset outside of the ENETC driver,
> such as VFIO device assignment (vfio-pci) or the sysfs "reset" attribute,
> where the host has no ENETC driver bound to the VF.
> 
> v2 therefore moves the workaround to the PCI core, as a device-specific
> reset method (patch 1), so that every VF reset that goes through the PCI
> core applies it, including the vfio-pci case. Patch 2 makes
> enetc_pci_probe() reset ENETC v4 VFs through the PCI core as well, so the
> driver uses the quirk too.
> 
> Patch 2 depends on patch 1. Bjorn, an Acked-by on patch 1 would let the
> whole series go through net-next, if you agree.
> 
> Note for reviewers: patch 2 is sent via net-next because the erratum
> currently affects only the S32N7 chip, whose support (ENETC v4.4) was
> added in this development cycle and is, for now, available in net-next
> only.
> 
> Changes in v2:
> - Move the workaround from the enetc driver to a PCI reset quirk, so
>   that the vfio-pci and sysfs reset cases, missed in v1, are covered.
> - Split the change into a PCI patch and an enetc patch.
> 
> v1: https://patchwork.kernel.org/project/netdevbpf/patch/20261208153150.2635334-1-claudiu.manoil@nxp.com/
> 
> Claudiu Manoil (2):
>   PCI: Add reset quirk for NXP ENETC v4 VFs (erratum ERR053454)
>   net: enetc: Reset ENETC v4 VFs through the PCI core at probe
> 
>  drivers/net/ethernet/freescale/enetc/enetc.c | 14 ++++++-
>  drivers/pci/quirks.c                         | 43 ++++++++++++++++++++
>  2 files changed, 56 insertions(+), 1 deletion(-)
> 
> -- 
> 2.34.1
> 

Please address the Sashiko medium and higher findings in the next version,
or rebut them.

pw-bot: cr

