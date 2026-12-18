Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588447;
	b=K4AD5h1r7yAwAtLPO7VbinCZo6AS4VUa3f7enNaxs4Mnsl7wB2O8mQqdXoTtA3iWOUEU
	 oZg7D/TbkrPACVmuEX2OnMFXbqokl3PMs/pdvy09zVEq84BiYHcw87zpYA4980r3Efgzm
	 n6VjRJNP3gUnEQTamE/WRP7OAWIHpuRtZ2gQbVL1i8YNyW1GqLgmOQDApIRqvR5Ty1aBR
	 Eg9z43MDakJ1SBS92FSzVQ9MJidU5+daIYhyT9TKrZI9GyXfscKdM7eeQjIfC5WNt5GKP
	 QGWehFpmzUTo82SMeNAKT7a0Fp3E8Pypui1fJera+Fp1h8o4FDQhQa4sSh8yN1Sl8Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QVdmhI9SmrUB1Hkz3+y0hXnsyWcZaMXp1lLbX92c6jg=;
	b=v5F8EdWDsbnguWZgl5GpvitRp7l+Gk4ka9dXun/UmGAMTTKw2Ob3VqUbgdYVFWZKadVu
	 1uCSmW2H1DMX1Gi66tPhugJbyc36OJrTLukS8htD0ktKsRi2li0XvOZcIIKsIVF32RNaq
	 f0FnNaATBlcveOzKijqKC7fnmHuS4Qa/guSJy29FVW7ORG9+7/PUqTTIGvsLofT93+72L
	 jfhuLxpVb/0Pofw67OQFeIIA8F/YUciC+572657PI0riljw01Zg52hD7uHA9++5R2aCgt
	 GOHd5+Bd6LoVF8TFj6Jb4CwsHn/9DyIy4wC3pBIUgJKWq/5mdbCAbYtLzkz2mMq3uTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b9SwtLg+;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A44AB606A32E
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 10:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A44AB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b9SwtLg+
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso257628a91.1
        for <imx@lists.linux.dev>; Fri, 18 Dec 2026 02:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588446; x=1798193246; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QVdmhI9SmrUB1Hkz3+y0hXnsyWcZaMXp1lLbX92c6jg=;
        b=b9SwtLg+uNWdaSPos/sqBx8lAUGYFHPSo3R8Flc5J4Y5AjIZ9mOjMfRl2u9Y3VkP+3
         3BIf+NCNQ7MmALeBHc218lCVWLQ3sc+b+0bUnlvXqzJUkU2myAHKey5l+sK5zFePma5X
         ZO78WNYO1E448c1dvM1+wq8yloL3L5lYyJ93BkxaZnTjWLB+aGwwPEYy+gGioIYnLuQr
         lthYfWzTJUwOOfuEMhekVM9X89IQkrYCckkTYjW+UybcxbnawHGlcDi/7/DMxntsspq8
         l6dAfyel51yIfPQGhgVym2U/I0+A+GggcPfXVAFgIORmSFxLpDbPmnRTeAyA7zT/Lyrw
         nAww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588446; x=1798193246;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QVdmhI9SmrUB1Hkz3+y0hXnsyWcZaMXp1lLbX92c6jg=;
        b=WWw4eRalbbDeDewQzCtM15e1bOrNFxs+/1WfnDKu424zQAMn6fNh1w/TYz8oTECRAb
         LB6euA0JwaQhllBgdnDqduQ4ojejYw2m4fESaQoyfzG2fiuTfWG2ETV3InT0/wt5akOE
         Pb5R/FugkKUiToGlnwTR7XHKz8G6ZF/11CANVibsxERUoSOoj60m3jY2DHJx4XyA7FR7
         Ltf815sDZeOrV/e0HmB+DC7EePB0UATu/cZClUnDuvVhTiVtv1BfWueFmR/PGpd2GRNF
         Hl+LojsnVWvg863aq9zYdEQtWcTN09m65kCFFpTePuAtM2o5uR3ma9S5Jl+15K2dC98j
         qPvg==
X-Forwarded-Encrypted: i=1; AL+hErHVpX1JEgS78GHhxQ/dFDFeEfoKpsXPj1nOvrdEQ3TX38JQdu8BbZW7zRFhADCl6pB31O4=@lists.linux.dev
X-Gm-Message-State: AB4q+uEc34Yih4hfuMgB8BTIsJW75COIlzbcs/0OQFS0VqzoQUq8mF2y
	a47EVIWKaRt3vTaNgw1Y9VYKuXJ6tEApRlaRnyNiuXvjkErfj0Ghy/Ro
X-Gm-Gg: AZFdTZd49lxieAMDSyTklWzZoQz2fJjFcdMxYrSIdgGHjsF7aqj4zMhiTmfY99x15Qt
	dS8htV+8obH+0GAVcE5DgJRkh5g9VA1heXkd4TvChzhR0H8lXnd/ifrCS2GuaIKaEx3hGKck4F0
	gJ65/NwWO0oRFdIvyO05YNKcOSh+g9WR2kGFzx48Fc3ax5eA6fzvJyHMGueLOiP84XjtSyerLJE
	vRQhP04a3MdAqp/iKbzePevLC8iJBE0hYDfpMFC3fVMCzSHcz3u1ag+0pmOVUt/X4MQE+nUj0Xb
	wA76y+igfmZomitGZZiMjoPqa+RqmjBqF4lzEd0siRBRS2y45fQXLy+tPMpn50DH0FN1mjX3LqA
	WY0Z5p1bEHTIGstMi7Sab7aSCAIsWKVp5hslxkxx0b9YdZpsaMGvMSR0UHUmpnEv6cQ+f3OlRcU
	QwgMr/ylZgEZhckmJ5MSk7X3BlMvGSmI3i0FZTdGVIRGEYaTOy3P9xDc8UwngUP+RYnRRryoHr0
	PQEkad9vg+QdFV0vMehRPejV4nu9wREFLwmpFVhFJT1/AlZjdmASQkIxXTDTD2bzrYhpHVuOpdo
	a/M5l8wVX9QtrtIOnBpgmv8kGJ59U+hXEDDsKOU9PYkKrzcM7YFI0JGXuVsaI/tlVrpgCkBLQP2
	l8moNDncxKGs6LgfH
X-Received: by 2002:a17:90b:4ecf:b0:3b5:32db:130 with SMTP id 98e67ed59e1d1-3b970007201mr2650047a91.13.1797588445977;
        Fri, 18 Dec 2026 02:07:25 -0800 (PST)
Received: from [10.11.17.178] ([165.85.203.123])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c51b354sm1894307a91.4.2026.12.18.02.07.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:07:25 -0800 (PST)
Message-ID: <dacfc916-59c2-4078-b067-eae3d8d0d139@gmail.com>
Date: Fri, 18 Dec 2026 18:07:19 +0800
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
Subject: Re: [PATCH 6/6] media: amphion: Restore VPU setup after power loss
To: "Ming Qian(OSS)" <ming.qian@oss.nxp.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hans Verkuil <hverkuil@kernel.org>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>,
 Frank Li <Frank.Li@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>,
 linux-imx@nxp.com, imx@lists.linux.dev, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261218-amphion-pm-v1-0-280413ab07de@oss.nxp.com>
 <20261218-amphion-pm-v1-6-280413ab07de@oss.nxp.com>
 <95758186-21e6-4cba-a18e-7a16a67ba42f@gmail.com>
 <ayTp77KQfLzPFOYV@lsvm11u0000189.swis.ap-northeast-2.aws.nxp.com>
Content-Language: en-US
From: Chancel Liu <chancel.liu@gmail.com>
In-Reply-To: <ayTp77KQfLzPFOYV@lsvm11u0000189.swis.ap-northeast-2.aws.nxp.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

>>> @@ -708,6 +726,7 @@ static int vpu_core_probe(struct platform_device *pdev)
>>>       pm_runtime_put_sync(dev);
>>>  err_runtime_disable:
>>>       pm_runtime_disable(dev);
>>> +     vpu_core_release_active_resources(core);
>>>
>>>       return ret;
>>>  }
>>> @@ -721,6 +740,7 @@ static void vpu_core_remove(struct platform_device *pdev)
>>>
>>>       vpu_core_remove_dbgfs_file(core);
>>>       pm_runtime_disable(dev);
>>
>> You can use devm_pm_runtime_enable() to simplify code in probe/remove.
>>
>> Regards,
>> Chancel Liu
>>
> 
> Thanks for the suggestion.
> 
> The probe/remove PM calls predate this patch.
> And the new cleanup relies on runtime PM being disabled before it
> releases the core resources. A direct conversion to
> devm_pm_runtime_enable() would defer the disable until after .remove().
> I'd prefer to handle the conversion separately so we can preserve that
> ordering.

Indeed, it's another topic.

Regards,
Chancel Liu

