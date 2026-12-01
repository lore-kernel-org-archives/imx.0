Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144923;
	b=oJ26s1xHhSYjjbDmjwfIXKDPHMo3vUy+gKA3sEonpn2YQA3I7ruqgtEbMEh/rFnKpDju
	 tEmax/J0PTl27Fp5F0SeW05PUJcwdDnLIgYmxi4C31Z2u4Y6WdzXFyIecMsInNARAWhRF
	 w4OUDM3eexki3rjkFPVzjBP+Q2HydNyoOEA70VxjlKyxStoF0JGstC9HnIeG46TfsHtoP
	 RwVsZmIZPgVJHYXs9zZgIbB4S/vI4C4oWw/C8mm121UZa2C1G1JNk+Cm2ZUAVcRbGzI1U
	 cfOKYq+Vr2axRcvGQVXfnOtdD66MVKr6BTuSfszOLXTOSvGys96C1NWm5bAqiqZ7LOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=vbSUmbWMenn17Z9Ryio7pznJtciW5/RODvym5cq56yk=;
	b=WGDpImOoM5I/nb+7GTM/BDTpV6Eecq7J3zHDirkWAEYkqTZcuvshUYYKkkIYMmQuXj8r
	 7hscFJx3K8+Cc7HAX6y9mJwRIy4c/yBnpRGXrsA1SHe4jpBAFxPCwNXG4gHElu/f/Ra06
	 u/DXCfbE8n49CYM5MMKSX014ajTxeeoicSY4TbYO6fww6rC0gDwPQLWNe+iqEhIUIYz3B
	 vR0BWfY2s/DHEKtdIaWAucbPoen0vbCntUgL+umfp2Ra0MQxNk+jwgYJ7O4UhYce2v3WX
	 4xkXDL881pE4SvrA5ac+oSbWJJL3HlGJN1+z7KY7mt9nG1iEx4S+dq6BWwTJGjg038g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lb5zPZ7c;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C63B2606A33B
	for <imx@lists.linux.dev>; Tue,  1 Dec 2026 17:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C63B2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lb5zPZ7c
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso2142444a91.1
        for <imx@lists.linux.dev>; Tue, 01 Dec 2026 09:08:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796144922; x=1796749722; darn=lists.linux.dev;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vbSUmbWMenn17Z9Ryio7pznJtciW5/RODvym5cq56yk=;
        b=Lb5zPZ7cXUNiGXtB0M3mz0LnnzDzodqbpn8qkm2NQwLDPuIJGwylTD/yEhyzKzXLXH
         2mfIl9NUCh3d1LsDDmQ/CHj9Luth/a/1EgoEnMPJoYCf6lhvYC3+87dg/IPzb9gpD39s
         6Md2FdOyjJhYUyeC2xkNAklJc0a2oOGzzuJcpwBSYO7e8G7kIsGRvZ0bHVdzsvTahLuw
         +m8dSKqu0tAWJzMVmoqOZD68PREj9R10+dAwpic84BU47PNwESmfw8qz58tTJnqKRVw4
         67XVpwlpLnVOmWKUcQXQ3iuku38TphkwPOQcFtZNGHMDwQEKrFxWdMetLMB5m6Lalv0r
         56NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144922; x=1796749722;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vbSUmbWMenn17Z9Ryio7pznJtciW5/RODvym5cq56yk=;
        b=X7dLTMGL5jqOv62i3fIyjye3mYHkaTav/g2JzIiTIxMJv1GKLqDjAVhsMED8l4x9hv
         OZj3EL6aUaXdZXCW9YWxAWNwUwK2EdHyRmnar1kDy05RQVL4K6RHRNwbgOJCUeQ3ex9E
         chPSxkr4fYUb6cRSpYwupKbZ4ibvWk/RV8qCeDFNFPufjOrNYhQ5uiR7Anb7ftpi9lwG
         e45tlVdr5vf4+uDVNu81Ve6bBTj9YYozxMJ40LHeFHtWHrt5ATf+YIi+1u4srehNZw5Q
         hBEQsiH9CwmXzJDMfd2g0d3nni7BBMA6uEem0Pld4+Yls7DN5h0tYpKxcQbfFK/YT4Vq
         uCjQ==
X-Forwarded-Encrypted: i=1; AL+hErFxBq7HcDcYYMOcIjytw/3yrW/kBwoOFpHIHElJV4o3baQojKnFoBjzB/6jSClYi8nzGrY=@lists.linux.dev
X-Gm-Message-State: APuU4Z8RRmZly9/8XjLCZdGaDhENLQtQBpTp9MbjUDzztd6ZkRGyLT8y
	I2/b+gTS/BPR/Mia4bs/UI/eTMNpa/MPL+0UITIOG/9PQ51rWmNVtkI=
X-Gm-Gg: AZFdTZd5dsiceyrU+SMyqMuTLLmAlka3xq673RAzcaBxPbYWa1FQ1aIgeYHezYpNPqU
	itKIPXPVXRW+fVO4CgARcskdgguDkkOBlevmNgJqZ5b1wGdW32pN+P96RE4+jxUEIFMP/cHXjgF
	ykzG68Qhwg0GZDzxcjIe+ckxDkfE0G9/HmSY0uNIx8eH9vHffNIv31CV9Q/N33HGS396ysYEIog
	r5N3zyX0dV2bsxRygzLAEpRZUXRdyzybgY/87Gz8QaO8tvuhyj4GBZ/jyZtyz7sSairS0ywnboK
	jYz/3bAZyYIvrGiUMXJfqYjqzcLTubAzk8jxNtJzk0Hqq1zjg/amW17Lc3XDlUufvh5EwA/NHF2
	RlkEBXXyAnPg0jzy3nTbdw40eujeCAQFZofVsHwDNP0+BkfPYlSmUL9tw5jkApxilj63yx1wz3m
	ibMyMIAQZrUsqXRd5BbpuAs+VpBbqXfSYLCNKa76GnyYrZFDcXKrepOGPK3ik7ioO1CEUAfxdTE
	wg6We1SUCJRcdCduU26QD1rg1/0+DoGykYIIAwK/EsBMUZj1GsQ9nrAwMHA+RLzmHWoBadV0DOk
	1RDGe/dOQwWO4Fmdt9dJFxlpYUEmCk4ABaKv19tyC/APa4jYsbq0KW+Ez151
X-Received: by 2002:a17:90b:2407:b0:3b5:728d:2d30 with SMTP id 98e67ed59e1d1-3b5728d2f81mr7177799a91.40.1796144921868;
        Tue, 01 Dec 2026 09:08:41 -0800 (PST)
Received: from smtpclient.apple ([2406:3003:2002:639c:cdc7:5dd9:6daf:e8c9])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde797af60dsm18619969a12.29.2026.12.01.09.08.38
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:08:41 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.600.51.1.1\))
Subject: Re: [PATCH] interconnect: imx: Hold a device reference for main NoC
 QoS
From: Yige Jiang <yigejiang86@gmail.com>
In-Reply-To: <aw71FFXhTWEVqUm0@SMW015318>
Date: Wed, 2 Dec 2026 01:08:27 +0800
Cc: Georgi Djakov <djakov@kernel.org>,
 Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>,
 linux-pm@vger.kernel.org,
 imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <AD91653C-3173-422A-A77B-6A9A0D4FEBE1@gmail.com>
References: <20261201183829.474c6efd48b8.imx-icc@gmail.com>
 <aw71FFXhTWEVqUm0@SMW015318>
To: Frank Li <Frank.li@oss.nxp.com>
X-Mailer: Apple Mail (2.3864.600.51.1.1)

Will send v2, thanks for pointing this out.

Yige

> On Dec 2, 2026, at 12:25=E2=80=AFAM, Frank Li <Frank.li@oss.nxp.com> =
wrote:
>=20
> On Tue, Dec 01, 2026 at 07:22:42PM +0800, Yige Jiang wrote:
>> [You don't often get email from yigejiang86@gmail.com. Learn why this =
is important at https://aka.ms/LearnAboutSenderIdentification ]
>>=20
>> imx_icc_node_destroy() drops the device reference held in qos_dev. =
For
>> nodes found by of_find_device_by_node(), the lookup supplies that
>> reference. For the main NoC node, imx_icc_node_init_qos() stores the
>> provider device without taking a reference. Removing the provider =
then
>> drops a reference belonging to another owner.
>>=20
>> Take a reference to the provider device when assigning it to qos_dev =
so
>> that both paths own the reference released at teardown.
>=20
> Move this after ---, needn't log into commit message.
>=20
> Frank
>=20
>>=20
>> Tool use: Codex helped prepare the commit message and check the diff
>> against the interconnect tree.
>>=20
>> Fixes: f0d8048525d7 ("interconnect: Add imx core driver")
>> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
>> ---
>> drivers/interconnect/imx/imx.c | 2 +-
>> 1 file changed, 1 insertion(+), 1 deletion(-)
>>=20
>> diff --git a/drivers/interconnect/imx/imx.c =
b/drivers/interconnect/imx/imx.c
>> index 9511f80cf041..f930a947a622 100644
>> --- a/drivers/interconnect/imx/imx.c
>> +++ b/drivers/interconnect/imx/imx.c
>> @@ -124,7 +124,7 @@ static int imx_icc_node_init_qos(struct =
icc_provider *provider,
>>        struct platform_device *pdev;
>>=20
>>        if (adj->main_noc) {
>> -               node_data->qos_dev =3D dev;
>> +               node_data->qos_dev =3D get_device(dev);
>>                dev_dbg(dev, "icc node %s[%d] is main noc itself\n",
>>                        node->name, node->id);
>>        } else {
>>=20

