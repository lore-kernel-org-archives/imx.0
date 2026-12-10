Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912018;
	b=yIPGVEPjWIfyttwg0/ZwmbPNZ2JihJj7dVthCeQjs2VadfxqKX0sJ2+H2dUcAcC/t6xF
	 imo1Jnf/0sGzQlDQos5WJ1EmMt2x0ZQDOx7IhflhKB2+dWklWiTkJFQV/8y3mO1IpFQrT
	 3KK/+NcP9NJDF605Bl5qvj2CcLIHTiCninrK6/rddTmIbcVvLexo+oQLKpAgpqUqH35uh
	 p0OOxYH+mUloaMwvjt3f27smdqgLXHGm+YdO0pggXMXAgrqzb8fpS5VSe1aF41Kgj3WpN
	 GEisf6YZMzq2VEpi8FLvnLBM6Kffx79lzwmi6/rsjJ38FMvcgDJ4Eiu48N4Rs4g9BOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zAn8tZzH5g1fmpxcnUGYu3FvnYG8b0IZLImrR/0ljtY=;
	b=1P98g2fgb65RCHyNPLJecuoLJj9FZ9EmAAKBDK/hWjQdCF11tfcGJP8YmXEtpzMXBJhC
	 HUYXbGVZ5pAZnYIfDwHXWVYd9ajRCDYlclM4t73qXySrqdQU9lK7N7nMP8QH77EiY8p/G
	 ddQAA0Xh4El6PMUWta62TeBnWnFNsZBURczgL8Wo1l0Ad8VVov/gIwOB4VhB73cR0bLYZ
	 X8VPqlfJpr06bET+EV0WEnBMiQFc2WLVateOT7XHSOyqS6H5bf/7y362lkrztVEF+d0YV
	 AIAD0yfTcEDvJMQ1CKEdXLUSn+dhsO3Q9Df6c4HT5UNMg35BODKuikGuP8OFK/fhxRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=cnMSP4Kv;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C4D6606A325
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 14:13:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C4D6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=cnMSP4Kv
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1394916f8f.3
        for <imx@lists.linux.dev>; Thu, 10 Dec 2026 06:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796912016; x=1797516816; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :references:cc:to:content-language:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zAn8tZzH5g1fmpxcnUGYu3FvnYG8b0IZLImrR/0ljtY=;
        b=cnMSP4Kv//jeD6MTChYKz2cq5+j7YxxY2Ymp13VGbhrcHl9qFxuTDlO7p1x0norOs4
         gS9/MDRJHOD9q1bHcyLvppkdg5d5yrXm+5M8Av6g+Jc4MhtUet4adcBuj0NFKd3Bht5F
         MgCw2jcDqe7ZVezoR16z6UD+loUviRuZYa9RBnNv4bBEU0MUwD1g09fFfWQprSzt1fdy
         d3+FZee/zWWUxR23OxG4tUsyyUThIHnXaLoyzcpLM1LbUGjddq7+yC+d9SGjpmRb+Kod
         LMzP3vULWXQVmWZFRBlglPah+WAAITu35OElZmSfn/gi7fTGJpuhibI04dYxNKOgcXRJ
         vEYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912016; x=1797516816;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :references:cc:to:content-language:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zAn8tZzH5g1fmpxcnUGYu3FvnYG8b0IZLImrR/0ljtY=;
        b=BfvCqpQi/1bEuo0AnGisLd71QjjMey/6vb/SyKrgHOYXe/R+1YKueXZVN0F1+wyCVt
         gVhF22Wc4Jj8r4qVAHem0ePEOceupn879J31nlMeA0yKF+b6eQVXW7kgQkvJJPFZvVF5
         K6O0uvz0TWuUpwHGx3SwlY0FhYB2Gw9TjoS3jSRicuRtsEe3rnYzQHeGvsS0VTNhRpiK
         e/yMBLlWTAdnsC9TXQxEBnxlJ2JDVwrZ+WDt05O3feEYk9Pf0IyX0g4mTbue2KhnPG9i
         zfHEarQqULuOjEYAvHbqlL+U8lWLxxBJOZdWoWJM+FxFPUr0IdMsp8qZVM137kJ4pgc6
         lFIA==
X-Forwarded-Encrypted: i=1; AL+hErEQn8vY2mDdKRkKh3+Nz2tw1ku31PJC2wGIwnk70JWY0QrHDNfa1A5Shn9CKOv/0OjGXis=@lists.linux.dev
X-Gm-Message-State: APuU4Z+PIX8G4gofTq9Z6Xf3gBIc9D5Jc9TlGFstfPion/Hs1zlB7pq2
	H1+c1z0bFn4eWL7uionp2ra5YoJdOBfEi0uFAfSyfEQdNzDjdiNHLTpVTpjzEnqmBxk=
X-Gm-Gg: AZFdTZfYuUowOdHnh1ArCjaBqq0F2iJjGN7+zi3utYjde7pvSr9CwrWLH0XuMrbdSFL
	4CzX2/rKK40NBZ2lIqbN11pJ6q67349iBVDEQKbkHTWQIoMtNESbL4JEgL8r9OvkwxcN2nkaObE
	MsFimsKksBM9QG5NEVvdTO6gf0s8DV+5Zq+9GrJwinUMaRSiC6NlhyMmkqtZcTrEKQgzzjaXV6d
	8zxW+W5myCaYc/UgDXNS5R4M7dM9ZEYmRWrZQE4G/KT4qJZfhrFqwEZ8HJi/wXkaJDXImZ6x5nE
	f3qxAq3KLsL2BdfsiSB81gtoNbJVgUFO7JfeR26k0AxcqYPh3Jm9N+QIQpuDimAT01+cxWOJVIw
	LHQTL944Rn6PHqqfyxwTaCJKDmcVrTiK25apRrUb1jgYRlMjqHojj/znonBhK4tJ1Gbm4dd+lOh
	kOHGQ6PmTa7x4PfBQSyHgIDFVUtQHeBAo5UNm865cNeDpnL0sf4arNwfqvOHX6m4zkrTSfQ1qYr
	q8H83n1ysLbvwRvw3VnP6XDVPkzPbwQEpeqb6rQBJHXQAal2z74nYYTm6Wth2yZDLpFWmp+8suP
	O8S5F9X1J+9G4585JznhQC4Q8zPHpgwhlTMnP+ffEB1l5kW82Ju5kg6CI5cNmiS05vugsea3eVP
	PnfNRG/E10ExrChJ7TXk5Qfs=
X-Received: by 2002:a05:600c:630f:b0:4ba:6d8:dfad with SMTP id 5b1f17b1804b1-4bc0ed114femr112024155e9.14.1796912016362;
        Thu, 10 Dec 2026 06:13:36 -0800 (PST)
Received: from [192.168.1.147] (48.85-85-171.dynamic.clientes.euskaltel.es. [85.85.171.48])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4c3b95sm64974435e9.10.2026.12.10.06.13.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:13:35 -0800 (PST)
Message-ID: <196c9496-2af3-4f08-a53a-536136b3a843@suse.com>
Date: Thu, 10 Dec 2026 15:13:33 +0100
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] rtc: s32g: switch to devm_device_init_wakeup
Content-Language: en-US
To: Ciprian Costea <ciprianmarian.costea@oss.nxp.com>,
 Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: NXP S32 Linux Team <s32@nxp.com>, linux-arm-kernel@lists.infradead.org,
 linux-rtc@vger.kernel.org, imx@lists.linux.dev,
 Enric Balletbo <eballetb@redhat.com>
References: <20261210103006.2030397-1-ciprianmarian.costea@oss.nxp.com>
From: "Matthias Brugger (SUSE)" <mbrugger@suse.com>
Autocrypt: addr=mbrugger@suse.com; keydata=
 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
 PVrr2NoUqi/bxI8fFQJD1jVj8K0=
In-Reply-To: <20261210103006.2030397-1-ciprianmarian.costea@oss.nxp.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/10/26 11:30 AM, Ciprian Costea wrote:
> From: Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>
> 
> Switch to devres managed version devm_device_init_wakeup() to avoid a
> possible memory leak as wakeup is never disabled.
> 
> Signed-off-by: Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>

Reviewed-by: Matthias Brugger <mbrugger@suse.com>

> ---
>   drivers/rtc/rtc-s32g.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/rtc/rtc-s32g.c b/drivers/rtc/rtc-s32g.c
> index a8a67d496eae..6c6cc04dc019 100644
> --- a/drivers/rtc/rtc-s32g.c
> +++ b/drivers/rtc/rtc-s32g.c
> @@ -284,7 +284,9 @@ static int s32g_rtc_probe(struct platform_device *pdev)
>   	if (IS_ERR(priv->rtc_base))
>   		return PTR_ERR(priv->rtc_base);
>   
> -	device_init_wakeup(dev, true);
> +	ret = devm_device_init_wakeup(dev);
> +	if (ret)
> +		return ret;
>   
>   	ret = rtc_clk_dts_setup(priv, dev);
>   	if (ret)

