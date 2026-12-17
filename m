Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511638;
	b=Ft3Zf/3f9XYaAzAUfmEzZCHnkqPT7AhJKJwGao8/BhHZejJpbyW5mrV4vf9fHPWdQ2l0
	 zaMf5IzIrg4QEUob3mPWlXcYZkRX8FtwhhDCj9jr2J25l48PEHl+QgBAxmM/8ATHgjE85
	 KDlh+RSe4aH55TCt0UEUim9VBnrdAtRRwyxmry3KAQHtOf2yWC/AgymjgPOs8FXrZmVh7
	 iP8/vxm/9X6Q4bH4+y4u9yKsZXMejZlocu4MG7keCTDlZJ2Qr6Bb3H0ynh1IhMGUoUk8w
	 5+Ak8MECzQhEPWdkIE+VDN+YFi2a+1Rz6XCpK/mPG3m/RVCRY6M4qcCdfXRX5moSzTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511638;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Language:Content-Type:
	 Content-Transfer-Encoding;
	bh=VRKRIBSfhRYyy/SPIzTKzcN1qmkD3iaHOFhLHkDH7oE=;
	b=aY1KNjGxsg273nXWj9DGmXBJvcoSwnZuv1H+KxtxRNwdxt8z/lhLLSHOtcMeX1FUsKRE
	 U8UsZSDUOYvg6EPn7KEYdX9gnJFkYqG56dkPyh4f+m7lNLw4UORGkpJUBoq7zv1T9z7I2
	 QEQwWoKLIdzVfUVWDrQyAOosBuwP/truoZ8s+RtoLeWrl2C6WhvnDv/uzp1yEbzyoimji
	 s3wUUke9HOs1Gas/E79nUhevbZxdw+IvQOkwj8KKNI5cTYoumSMO0w5sP2b/aVrST2Bi0
	 bXmEeXsGjP+K+uheWHPjUt9JuzbkR8S9WEURKRSy7xkaE7VjhVGxxkJF/m/QBAFih+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FCDyG0DE;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98723606A329
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 12:47:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98723606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FCDyG0DE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797511636;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VRKRIBSfhRYyy/SPIzTKzcN1qmkD3iaHOFhLHkDH7oE=;
	b=FCDyG0DEentYsTXXrjcbyoytJn59/SJa2vyOaFau7zVy8mKJE3iJjSURWP2vZU7Zyw/S2w
	jQXBrhIxBaRnUgVJQfFGV/+z9Bg9BJpE/f9XS+e6ui9b5nM4WY9paNSX8oUWa8RmM6rDBC
	w/Fh1UBvoubHwH8zyLxqTm8EqwmNuPU=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-383-Bn80sTZVNpmTnUlzTFJIgg-1; Thu, 17 Dec 2026 12:47:15 +0000
X-MC-Unique: Bn80sTZVNpmTnUlzTFJIgg-1
X-Mimecast-MFC-AGG-ID: Bn80sTZVNpmTnUlzTFJIgg_1797511634
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-490c1867460so468541f8f.2
        for <imx@lists.linux.dev>; Thu, 17 Dec 2026 04:47:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511634; x=1798116434;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VRKRIBSfhRYyy/SPIzTKzcN1qmkD3iaHOFhLHkDH7oE=;
        b=QtYLNRKRLa7tFjShhVIt27kx0FQ2gdKJDAs/QUUnSD9ZZiSy0u+XD9yc9VPwlWrNfE
         6F/7WcQ0kpbtJhcMP8ks063+EoLtZWSCXQ6xUzh8d0yOM/Vre+Q+25u4Oyte4q2HEdCw
         fV7k3FPYST0Bwt+7C0AtI22UN0FSnUS+4rOzmWEdOUmEYeMlDxIXexJ+KIfxI+0uoy4m
         QINV++vHvf4VzdYCBppu6pbQc8DKpimt2MvWpSH74MG6kWQuBMWX2q/+SEIfW2WqkVvf
         9L5Bl0mw8DGkso74nl9cKNumQ5KxHYMTgXSxhRV+SEEaJgJToQImHhCZqEd6Y48TMOV3
         m07A==
X-Gm-Message-State: AB4q+uHv7XPYCa9f3efdFoiRUqoYeZRzDKqyA+qmBOLEt/uLJBL6raZP
	jjTC+7nuF9xNDk/cEJU4x7qV2CyMXr5oG5eQ7UUzdGg+CbUust7q2VfJRJRQghsKkEXMEScUAdq
	zVmuJ7jLzcSDKSBSiPw7+dFkk95V/bq3Oby/QdIdkvlgpry57BrW+WQ==
X-Gm-Gg: AZFdTZfR2cGvXT39Tcv41BIRqpoayzV4JQ3rTxlElgTmHcs2WUNc/VxQIT7ULMsvFDR
	G6gKMXhQ/WxfqxRPC446XzsHDPvLA6AaEVyF6QiQTGXaQnEdV9o2/smgExmEaWNX77b7Ij9yDMO
	RJxTG4r7aEJ+/WV/Yeos53RTimvCUYXi79vJQIsOE0LphhVERs+rNxmuqCjw3xSMtgSZx6UYgt1
	wKyPZqBgj6nSy6SsAtPG2rVjEn11j1L8ni61uvUESBuB3vkHmalW5BfmQBYrtiacPqyervPHoBW
	Y0g/JDcAWbEf16hgpmphXF7oK/H+C9Z41xVuR0k27lXZ64LrJ6n4hikHj6ou5yWbHVnip9shNtS
	bdsOx+bCflN3GwsDgJ/tESTq3XZ1YJrrHpRVGn6gzSKx6UdctOKGm3IlDBCxvP/ZsvU0YQBbNJi
	AD26vC3x+SGdGxkFkIVwh0l/HHRi8pNCJwcvFQUYO3l04r1Ci2Md6RLC4=
X-Received: by 2002:a05:600c:c174:b0:4bb:be79:2d with SMTP id 5b1f17b1804b1-4bd9e0cc8f6mr27220065e9.12.1797511633638;
        Thu, 17 Dec 2026 04:47:13 -0800 (PST)
X-Received: by 2002:a05:600c:c174:b0:4bb:be79:2d with SMTP id 5b1f17b1804b1-4bd9e0cc8f6mr27219725e9.12.1797511633201;
        Thu, 17 Dec 2026 04:47:13 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm227683625e9.11.2026.12.17.04.47.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 04:47:12 -0800 (PST)
Message-ID: <0377b52e-3f4b-45c1-9677-cfeb2c7d4cbc@redhat.com>
Date: Thu, 17 Dec 2026 13:47:08 +0100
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
Subject: Re: [PATCH net] net: dsa: netc: Hide multicast entries from FDB dump
From: Paolo Abeni <pabeni@redhat.com>
To: Alex Guo <alexguo1023@gmail.com>, Wei Fang <wei.fang@nxp.com>,
 Clark Wang <xiaoning.wang@nxp.com>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>
Cc: imx@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <179707892888.2591688.1855358136182186576@gmail.com>
 <a306cde5-ef77-45ae-90d2-cfbf9deb9365@redhat.com>
In-Reply-To: <a306cde5-ef77-45ae-90d2-cfbf9deb9365@redhat.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: R9_xCGvyw-lp36fhNxlduVjjNAmzwmvRRsbPCctkBqs_1797511634
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 12:55, Paolo Abeni wrote:
> On 12/12/26 13:35, Alex Guo wrote:
>> The NETC switch keeps FDB and MDB entries in the same hardware FDB
>> table: netc_port_mdb_add() simply calls netc_port_fdb_add().
>> netc_port_fdb_dump() walks the table for the port and reports every
>> entry it finds to the DSA dump callback, so groups added with "bridge
>> mdb add" (or by snooping) show up in "bridge fdb show" as static FDB
>> entries of the port.
>>
>> Skip multicast addresses in the dump, as done for sja1105 and in commit
>> d42bce414d1c ("net: dsa: b53: skip multicast entries for fdb_dump()").
>> The skipped entries still count against the loop limit.
>>
>> Fixes: 46d6407692c8 ("net: dsa: netc: add FDB, STP, MTU, port setup and host flooding support")
>> Signed-off-by: Alex Guo <alexguo1023@gmail.com>
> @nxp: could you please TAL here?
whoops, for some reasons I missed the earlier ack. Sorry for the noise.

Paolo
