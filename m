Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859874;
	b=jQuku6pHJh1c7rp7OAPeh0dNcuwZj8BWXzYrgvVF4eGBwwD38MF7uVJ7LwgAzG3t00XQ
	 S7VOmwn+cY3qA8ocKZ4vdoa8OtZiAZ8HN2YQr+qziD6UAAcOybexn4R0zvC+puf9PWy0D
	 3xBp73r5DvhXLineUqi5MiodIzeKsa4I27RdmwIVo1iOrA/6azgfU3QoTqK6nU/1VtO+o
	 dmu+A64gMQq/AD9ybyoVdrA0AI78MD8DQl+0DS3MQHSHz7Yq5Pzc/lqEtYBsuqYub3S5Q
	 z7Wl1idkKql92aqYj1pTlJ94UOT38Ae1oVWheUoOwy8GcKCaEVup7U5Lsv1SqWvasJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859874;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=+BTP7unuURpCl6bBdmpkWdE/p4z0LAxffxwYM8xBGNc=;
	b=OJi2m0S3itzKqT2gKSQ4XIciw9hYrrm7+w1fEypJw/g/RPoQJ/sCMEkGyWOnLsTEelGr
	 tDjuCAFMdfTIwwpAuWSsHDKKbay+PNisNlqbPUK92eWAMUhx90Sro3O20UVLdwJaupxJx
	 BBYayf97haHoW0wM4d7lpVrK+jSHegSg6r48kbFOiuYyEL1eJbYgPfT2JMwZFre/+T0vl
	 w8E8QPecL3XxxzZW9whTPpb4L6OFbVEGlxed6kYWnvNyDXqebyXN0DGMV/JLcAchwlraS
	 /fPIznh+1gsmmoIFvAXPqzx+Q8CAegUtMWOdtrfKMjqRAEyVwh4UXoo0z678td2146w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=R9vMevAT;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F01E9606A333
	for <imx@lists.linux.dev>; Mon, 21 Dec 2026 13:31:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F01E9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=R9vMevAT
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71b41369e;
	Mon, 21 Dec 2026 21:31:10 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: greg@kroah.com
Cc: stable@vger.kernel.org,
	sashal@kernel.org,
	abelvesa@kernel.org,
	peng.fan@nxp.com,
	shengjiu.wang@nxp.com,
	sboyd@kernel.org,
	linux-clk@vger.kernel.org,
	imx@lists.linux.dev,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH v2 6.12.y 6.18.y] clk: imx: audiomix: Prevent a double free on reset device add failure
Date: Mon, 21 Dec 2026 21:31:09 +0800
Message-ID: <20261221133109.1013121-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026121011-cover-gloater-6f45@gregkh>
References: <20261210125141.181653-1-liguangshuo@mail.sdu.edu.cn> <2026121011-cover-gloater-6f45@gregkh>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa298cc865c03a1kunm9a1d8b3afd28a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCQh5LVh8eHU9PShpCTxhOT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=R9vMevATcFdTel1a8DTNgOY6NxeJZ+OLg0HwTS2RC3CU2RL8XuKhOA0Avy7Tbm4ohBafGRfQaLZeSHe0nOMdT+Fi1BbzNoYyYTjnPwRJY+6iI04yn832dYL9/BI3TYKpVXEB5px1Ua1X9JR51H81d+uUHQ1tBEmGBZtnY/zGNxo=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=+BTP7unuURpCl6bBdmpkWdE/p4z0LAxffxwYM8xBGNc=;
	h=date:mime-version:subject:message-id:from;

Hi Greg,

On Thu, Dec 10, 2026 at 02:03:36PM +0100, Greg KH wrote:
> No, use the real patch for 6.18.y, and add the helper for 6.12.y.
> Please never do one-off patches for simple stuff like this.

Understood, thanks for the guidance.

I have dropped this one-off patch and sent the upstream backports
separately for each branch:
- for 6.18.y: a direct cherry-pick of commit 9d97a2fe48ae ("clk: imx:
  imx8mp-audiomix: use devm_auxiliary_device_create() to simple code");
- for 6.12.y: a 4-patch series backporting commit eaa0d30216c1 ("driver
  core: auxiliary bus: add device creation helpers"), its two follow-up
  fixes 2806c6b8f3d1 and 6beb4ec0f9fd, and commit 9d97a2fe48ae.

Thanks,
Guangshuo
