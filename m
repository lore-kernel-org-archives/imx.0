Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796728433;
	b=YFoZEZFRwblzXO2U9yKaefBLEnekGxEJmAdv1VrLf0WsE03knapn0yk7K++MbZwH6xZH
	 YiM3y/iUzESnncLkkN+38fHk56mfLYF7igmTJJ/+NNfqZYZPIRxVGQCRRbKKHCpD3mUeO
	 DwcZFWmd790hcMZ7o2stGLYLUsjq6jNzDvlwC+iEW8kSJvDpcFdXJqyPwJSEhccjl0n7B
	 3pRZgcDG1agY1EkJiEBICqBhA0FI5H0goH2M+8Vg8BYekLxxmLAPRMygZmUOyytv9dOPn
	 ggkjMqVwg2hf3SOJswg1zuAtExnmcUD7C6w6bA3PSOtZU+cBPMbfHsX+QjOw9A55rSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EGA6HXxO4vm1XSnu5JnlILIapx0/LTD6qxlJdnHTJsM=;
	b=OsDV350ZACA2dDVf7+jxo+Uxu8bBPOVOF69/jRLCvjYwNKDbKVTnI7cUj/dQd3ww+0YK
	 FliQbaNWPd24xRAnAWViYhpwmCkd3cYROl75YBC9dHOKwKjfu4p3sv85LPC2cF81lQc/u
	 Hqxei/BQXrL0Webz5K6aojWKVwiCaAmnwMxXr1KMfHEdtnlu/m1OnMec0khYbZk4/DSVH
	 zlHuzurypJrtQMqDH8MTxgs+SZJ8J2eAqMQazGHaHseimt3ZVyK5+PQIC2E9/Lye50pFH
	 qFIUEhXQtCNHnqNE9Z2+wRraPteK3V19XrWMv1d5/QrcRf4htDSdj7+qFyKAmlMPIFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WEgTv6v6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E05A1606A68A
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 11:13:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E05A1606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WEgTv6v6
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c3a2d1c96dso984333e87.2
        for <imx@lists.linux.dev>; Tue, 08 Dec 2026 03:13:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796728431; cv=none;
        d=google.com; s=arc-20260327;
        b=cxI0o9m24TRi8U6a0/egahaCn6pXERqN7vpncV+dkVenZlegYGFH8Bm7vT+a+naTNR
         W0Imbs9gBysuO3OWtAxddKc8zsClwq6NPWYKkXOJDcC4uiXAujjZEu7gV5HCr3AIJx05
         TaY/HBp8vMkxQ7rA4BfH+Lbm+dUpwDpPadrdyfOE3KxlsUeS9kVkE4udQnHlFlUUna7/
         N8ko+WTzhkNTZbk9zoAv2yZOqanpphUth6dizdn3R3kOUN8ZjVYuKeEO60iwkH/knIM1
         6LncQcwwBP9Z8dVCatwkNY7jH5HK+xVRlK/gh2pIX3yFbC8i5++4mExL4CU0nwKAvIqm
         0FNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EGA6HXxO4vm1XSnu5JnlILIapx0/LTD6qxlJdnHTJsM=;
        fh=KPRNVfUDZivDVu+N3oOS/No2/LoHEmqQmnWnn6RimTY=;
        b=WSOdcfyZA7dVmTaQEmwB+eYgFOezb//LWqzqtZMjxcul/DKmXQ29jCqc1luYC8Ke1J
         nfGYKc7MMxRk34x0DqS+azknJqkPKfISALVyvXwZWlz94XuWGZFPeASz5OC9HBpLRSPp
         e5dvFpR/WfhmiDUqDbpXIio4SRMRZPEdmfHrLbUt5aaPFdzalHGUecnRn2EVCJor5pDp
         RFveLK/c8BOrUpXQe4ppj3EI+A/zyJO16J8rAnSkrPVMeeGBV+VyxFc9NJNtJ29/4Oug
         RM7wKGhMsARYdy5ATySRr24iypglFnuOPYbDfKiGnRG2QBmQnUQnIgoe0J+UhQFk7C6+
         Ls3g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728431; x=1797333231; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EGA6HXxO4vm1XSnu5JnlILIapx0/LTD6qxlJdnHTJsM=;
        b=WEgTv6v6ubwhyuozU7neJbAsZRB8Uj/LMCw5tnA0HMNWxXSLw2UoLPVZ6mVWBCDrhj
         uySxBjwC6HSWhiTzk6DjN6x10h68LluG+OOA+mZEYbEpHoTauJODFHBGlptiajK4BptJ
         lWFE4gfHIWcQA8DmKJvE4lfTbmlASvnSxGuOElRRFAeOc10yKd22KcoCj0RMU+uW8jvI
         9KKEkxXjYY4QhwjEUx/SLcdzto3KIqhmdv6m2PemDM1cMTfwtDN+rqZ0s+hEI0k+JWZE
         l6snbJz3OTllas/KF3HyPO8fvry3RwGrrsdhqND+gNUzJNZmuF1Nr3rHEwkSP0xNwxxK
         mqmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728431; x=1797333231;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EGA6HXxO4vm1XSnu5JnlILIapx0/LTD6qxlJdnHTJsM=;
        b=Lg6mKhKjeYuTwB0aQvQFdhWPMlw54BlGTfIPAmBlCEFo+Xl3axZs9x4R4+OU63CnTA
         a2PYObxkPqWKK22YfiZmklSWVo9Nq2kv++ySwHby4k3OCN2eBhEG1cG/ps9tvydptq3d
         edVT0yamI1oxMRMd9AOEQmytZRI8+5QYVeYk2f8PcyqVDWqAJMfeF34WxBfkSxFWYLED
         Rau7Cmshd/RvblNphz1G5UGTWDa7CRkImn8VlPPeO3CJducAUc88kykb0XXwuN/KxXXA
         TkTG0iGhoUuejufAoXNTBniNubTzyxF2+V7vTQJjG2/5AYUW0JXyjn4cs+68WFemUegl
         mpKA==
X-Forwarded-Encrypted: i=1; AL+hErF/ZtoOyutIAZa6zhyC/HyyQehzFkGnpupcIx+s0jX/HHg2barMnN3ptJWmNy65aK/xXNs=@lists.linux.dev
X-Gm-Message-State: AB4q+uEuVNcQVI6if3L1BOxX4g0sGaRbocZ/4uwiBee2+eMaeGPrtUKr
	WIqSNtxNL6n+NdfYhqLep1htg15gZWRl3nzV+haYkF7HU6lCdn4GlViKSQ7lJD3vLKIUi1I0DKs
	rSklqrUN1KKmcbEbMrB0bqFlyh8TaCsk=
X-Gm-Gg: AZFdTZerYsOcOEjIuRVwYO9sWoiusnzcl3yfGyZTviM06wnr5IQC9PlCqzkCN3eGbkE
	BlbCFOgtXKaj4GnlLkB+qwt2pVFvStixWGKDmZ7yNK2qS/UVDCimMfaLndPyxFoDR9HJWyvfY7x
	lhzkfjnMaLaG6nlv1CPJ+E4M2ffTJPfuYRcQ1/sNnoK96QOJVH720DIx6WMVhETsZGyJ2Co0Bpl
	AHHHEJ9wNMS0ArWN2sPW/GPRpZ0k34Er6ybNKH6lBmEv8V22ZJjjZMOUkyRxyaDuwQ4sjsrQbEo
	+ervfd1n8e2uzapzE5FfM8aJe03IdRQgZRe5rg0p9f3qt+vLGDysI2ElBsfl1CdsOePdCvXwPrn
	qZjAcERv8t66YNKXHeUke8bCcsPdToMDxzAufk7jZh0IBYR1dLVFOt9tRAbnb8Q9v56m3pG1bAH
	2FO5Bybe5mNJgwKyCcEXaIJN2VBQ==
X-Received: by 2002:a05:6512:1095:b0:5c1:ace3:131a with SMTP id
 2adb3069b0e04-5c3861efdffmr3031228e87.48.1796728430757; Tue, 08 Dec 2026
 03:13:50 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207193010.158276-1-festevam@gmail.com> <axcRKv8CICV28Zgz@SMW015318>
 <CAOMZO5Bk1+kgr3Kfn=oeJMHC=QqLYRqvL9vq0yX0LLMd+zSBxg@mail.gmail.com> <axfMG-xfzK9O_ePQ@owl5>
In-Reply-To: <axfMG-xfzK9O_ePQ@owl5>
From: Fabio Estevam <festevam@gmail.com>
Date: Tue, 8 Dec 2026 08:13:39 -0300
X-Gm-Features: Aa3M54rbIc7s33PColT_fm-I03wEk5qIqG7rTAu_J1DJOithUJvSseCZIdJtdiU
Message-ID: <CAOMZO5CyjSbzF8fS2BwKBUT4K0wyP-17qeV2qEcmTeGNtAWStQ@mail.gmail.com>
Subject: Re: [PATCH] ARM: dts: imx6qdl-sabrelite: Remove undocumented 'gp-gpios'
To: Gary Bisson <bisson.gary@gmail.com>
Cc: Frank Li <Frank.li@oss.nxp.com>, Eric Nelson <eric@nelint.com>, Frank.Li@nxp.com, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Gary,

On Tue, Dec 8, 2026 at 6:21=E2=80=AFAM Gary Bisson <bisson.gary@gmail.com> =
wrote:

> The camera module was a KLT JAL-OV5642 V2.0 module, with a daugher board
> adapting from J5 to the KLT connector. That J5-33 is actually going to
> pin1 of the module.
>
> According to the module pinout, this is the strobe signal, which is why
> it can be removed as neither the driver nor the firmware support it.

Thanks for the clarification.

I have sent v2 with your explanation and Acked-by.

Thanks
