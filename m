Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580279;
	b=Lk+JIdqd80IGoydKbYN/C1SzuCRSNBc/pFICYm2aLhv5a5koXIJK3H1Wem2QR4g1Xjq/
	 sIpPTVUXKL2oaqhSYN17Mp0xCcNNll2xePDNgDIWYgDyip/amaSSxoHyQv6N3B5If/dw8
	 sJuDGFD+eaXLryVStEhyhYLxhIwNj7kRII6hpoSCkrcojvjhuKMMZQj0+Q04Z3aOd3RHi
	 n54QD1KosoI/irx7NZLHdx5EqS+o95GYubpVR2Vld7vrQD4f6gqdeUGShRU/jOdY9rBsp
	 +xxihov6q9C9lJTTfcz8b7kVDa4x6seB78pi5VLW7BkrogDH8YHLuHmJPQlDGuF+ADg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9SsTxHZE5WgeHHevGWImJd9IGBxJd+diHFxeH5IP+yQ=;
	b=eb28mwfaVkPvuwD59SFEWsi0GLQvkgReiMA5WZMGBpIuHbPS+Tff2JmrzoTz3msn0oLO
	 GPHbidkRntuHhI9nel7YUtyy2U9hA+D5thzBc6Z8QlgAULKJOwI5n3WSVsf7igPLMzkYw
	 qtPW1hUE8DsxZDw/PKnJ7mEXqmhTRY59TY6BwlFXVKNNJIVqFp0Lt3CSzjEtd45aiJTHQ
	 WIIXG7ukCV89S0VVfa4DSxLIIwHj4IQue9ZVpt8ycecq8r55hOi4Qc1MqLZRnjnWMc76b
	 gEl8t+h8tlmaRaGpNv/U2q1wv9bmINpM+Ky6pZcg9lJBxvBVfH0S6N8D/oV2f+14v5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZbr2VX9;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2245606A33D
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 07:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2245606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZbr2VX9
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b2f59de176so1157800b3a.2
        for <imx@lists.linux.dev>; Thu, 17 Dec 2026 23:51:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797580278; x=1798185078; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9SsTxHZE5WgeHHevGWImJd9IGBxJd+diHFxeH5IP+yQ=;
        b=KZbr2VX9zXwZaTzhwL8GjsAEgC4l8mlgDx3SVjOxK2VlUp2khGozBlIT86/A7EjWFS
         iHPmL9BC8lZAtDEsKY36/E5KGoqDlRy29GJ11ii3U5TwE6GtfxtNLVg0DcyvLChtMdIo
         orTneZP9eO6JeeFLVXM37pYoz3djmf1u3D+PNf3oIdkiRdN3WwLUWjURpBJe/vaWVpov
         TWALBoHU5nLmTyAMBxB0zTuy/TuzwA0lFMKGI/QpeFJfQTUB/1cYP/gWuuHRnhd8cd3H
         XcK3sGvOmPTg3JUG41PtbHRjvf1AP707TPwFQG+8q5xP0IrEYcg5BP/Mqc3U3jUBRGzp
         kMvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797580278; x=1798185078;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9SsTxHZE5WgeHHevGWImJd9IGBxJd+diHFxeH5IP+yQ=;
        b=TQRi6aF3ZbuiChwzKXnceynV98kKOQZcN/Bt+ozXTgq999AC9lg6INkD4rmpTOQ+6+
         pWqKeq9EFQZk5Feh4ZXedHm2Yr7Mlax+Wrj5Q8tCB3FQ3TZps3WTLVXeZq3PyhrnYVjV
         TedvK/bHmK3cYfU8YVZSTIifxFw9pg5vh//8j9u2qCYk9JX6eQFirxmJVdnrr8sTcYjt
         U6O73LfMUh3M12v7t0t66/zcka+OtGcyYXA5aW/yfPN73tO0xO580ttakme5gedyPD7i
         y84F/Js6tUDI+/NVh6K+D0Fp9qnDeEsqEi7+HtIbKGy4DRfKuuiN5sW4sqXZBVNog+1e
         sX9Q==
X-Forwarded-Encrypted: i=1; AL+hErEugIvmCHgFTkbm7aesHGYRwx00UNfGYattYEG4O8PwOtsHVF0cRMkah1qdRY1poFrBuJA=@lists.linux.dev
X-Gm-Message-State: AB4q+uFO+ZIeqejEHpMXeXx4SlBynF0QohW0H1w0Z1KUMUOVDsFsBtxB
	9/KPgdggo5LKjGx8ILHYQBlGZibQ35uv3uQ79f7bCQCjxgNFt5LUHagl
X-Gm-Gg: AZFdTZfUm+ce2oD6Gz3W6co1jhj3w2To9xJnzaXjAp9pbqjB80OlxCFUEIEiMw7whjk
	EvUV8wkFEHFRCTeEvEauoVdBtnfnhL6EGdcGU/vfDHASP6ZqA335aakdAvHik4x0teSixjRcDdO
	Ws3Nw0T/WW11xbUZ6znF+578509r+QoVdqNvbL0xTZpUVJSc+aL0QPPOL8udMzXTA6BL6w2jKvg
	VOP23L+EksPkwvbat136tJzRD3eTla1PgFCyBTtqYP3oSjiiergiEQy+YV4ShDsW7qoTIWW3/eE
	iDkQkhbYzxWmsxYAUowtn2Qbwy8OmMqFSG9V2LqL4RHDe5CszImJ1eECEV7AB1Pqw8L7VOlQ5ZT
	uVgOS0jTtvJtaEe0Mtoz/DMsGHfMuxPDJWuvBpVPBED2hccgVPkp1G0DmEMnTQzYvN+2VEJccDM
	sBzZhM1AOhY1aECcHnV1uJSMq8RJNJCBGiukVEmK8dh+XxANf95FtC27k0qbyG9vG0/4MY0f8n+
	uW+YcNIP++sZt1eZCDn9BjPCJcaUSFK7YUtapuayWIqGmq3P9phBShCUwf8g9McmHBOUMYEHMKS
	KzeyZ/83XlSqwiEpvYBflfkdJdqYqMWpppgQHhogS/awj4F5u7vrHeuQ/qGhwywI/vCics8=
X-Received: by 2002:a05:6a00:22cc:b0:8e2:75e1:4799 with SMTP id d2e1a72fcca58-8f21308678amr3579572b3a.47.1797580277810;
        Thu, 17 Dec 2026 23:51:17 -0800 (PST)
Received: from [10.11.17.178] ([165.85.203.123])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f8337sm10548842b3a.21.2026.12.17.23.51.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:51:17 -0800 (PST)
Message-ID: <95758186-21e6-4cba-a18e-7a16a67ba42f@gmail.com>
Date: Fri, 18 Dec 2026 15:51:09 +0800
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
To: Ming Qian <ming.qian@oss.nxp.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>,
 Frank Li <Frank.Li@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>,
 linux-imx@nxp.com, imx@lists.linux.dev, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261218-amphion-pm-v1-0-280413ab07de@oss.nxp.com>
 <20261218-amphion-pm-v1-6-280413ab07de@oss.nxp.com>
Content-Language: en-US
From: Chancel Liu <chancel.liu@gmail.com>
In-Reply-To: <20261218-amphion-pm-v1-6-280413ab07de@oss.nxp.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

> @@ -708,6 +726,7 @@ static int vpu_core_probe(struct platform_device *pdev)
>  	pm_runtime_put_sync(dev);
>  err_runtime_disable:
>  	pm_runtime_disable(dev);
> +	vpu_core_release_active_resources(core);
>  
>  	return ret;
>  }
> @@ -721,6 +740,7 @@ static void vpu_core_remove(struct platform_device *pdev)
>  
>  	vpu_core_remove_dbgfs_file(core);
>  	pm_runtime_disable(dev);

You can use devm_pm_runtime_enable() to simplify code in probe/remove.

Regards,
Chancel Liu

