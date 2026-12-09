Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815063;
	b=0hOTHRrc+CTmDup3U7yeQ2nt+FMji3sOt6auxbGFCTldiJWnXxcMj/cFWUcQpJb0rOWV
	 C5omrkrNWmGAitTpOWEtvkEgDjhpNyNd9Jl0SMmINFw8c3bNCP8hK/TjiKGgnP5cclp1H
	 LTjQHlngdFzD96kkVNhy/PncCapjN4tpU08WyZcV8djsOg0LqrFEnZt/3zceWx3t5JUS0
	 /iWkB9WPcogGhn5GClzl2mV51t6BjpJlRC3Kbsj33C5ulfU0zWmW4LtNMl7jxepfzom9V
	 D8DrpWRfILkEPCqYXCdqMlfhN+Ez3CXMVhBKnqXs3pc8zp+qCdJ+Q0Hjf11VOK389bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=CaxEyZWjINF7oxnHWETjuxPjsn0Ru8FfvQDoie5sWCA=;
	b=OLsb8bb6zWmeaB/AS7WMMGOqAC2hpReQM4riaP41in1HSgYDrLAMwf4JTyIKv0rHzdeF
	 IlHiPLJ0H7hmEjKgbcYJisTSaN3pLq/8NHPl/ugRqWntzLaMQNDmP7bSXrn/A+9iyip0G
	 7KGrWjJE93G/hr8oOQYjCQTY4FaJJVvtN7eW1r38IKIibAKbfT34mZfaKD1R7GelHTtia
	 /Avwocp+R6BPuv2Mzj+yLZ0NMiDSd7VmQlf6uJucnFzdwjGkROGACND/jeVZiHrvkyvKB
	 X6YIGQ/ZRWMhcbKNVYPlxzDaFcTVP+ET/w+wEH1wJXdoicaGup37KbToUZqe1F+k0/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=erG8xQLh;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B85B606A32D
	for <imx@lists.linux.dev>; Wed,  9 Dec 2026 11:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B85B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=erG8xQLh
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso490585f8f.1
        for <imx@lists.linux.dev>; Wed, 09 Dec 2026 03:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796815062; x=1797419862; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CaxEyZWjINF7oxnHWETjuxPjsn0Ru8FfvQDoie5sWCA=;
        b=erG8xQLhL4XUoF7OnmHI5GLepTDpQOcTErfDVfCE8STmS2IEtiYBNKrLTaNP8iP/hK
         xvoO3vArMd04u/ahxVHmrYf0GO/3YAtTTU1X/iDnZNe6SUfvoGXXmWvToxwlj8KWdn8q
         L1mqUHhvGDBCjhVC1zF9PU76AtbQPKI3gqgc4d/rjCkQu83dJyOsQBvaiTa6K3UdDiN3
         aZkX4Gb7/0tOAqzoagyTEZyR19360405gsh1Rg716javpfDrk6N3Q1QQ3eeRP9rGTcda
         d7/APSEtguvM9IqcuOos8r8kHaUI4ve0b42y7LyX5wkbjOJjGGINMDRBtyOGpzb7rk/I
         HZdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815062; x=1797419862;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CaxEyZWjINF7oxnHWETjuxPjsn0Ru8FfvQDoie5sWCA=;
        b=WHjij7YW8ptmAdRdTKMXQccdkNR1pAjfY+n5BfyYEUHK4FgmtiQhdrtpj9qBHWc30J
         1as+TNJFzKHi/PpGTBFj7fdSmUo7CFSFFc5Bte53ptG3b2DC6/rAvgg+dTpwRdv3ZQGx
         LoPx3bqqELkbw7rkH/g9vy4byb7Ar3cDw2Yl+b4SnHav8BVFEdaXanYsuPn+NXV0Q/0d
         pOCMNW8jYTJ+HAQIU4HMtlhVYj0SXawBq8K5DVCyrMxsNlTTggzsI0RPPW2QfZJxFS1+
         GuonlHq2FBOMhLffXOZ/M3ptzkbM+e5penNSQqwN0bJEkJyLpHF0zeUI/sWkQBi8/wvC
         kjTQ==
X-Forwarded-Encrypted: i=1; AL+hErHwtIhfkjNDCkNQYgShJhGLkB3uvLz0lPbIcge0+MW/aysEkrqCX+YdC0anzS7o3ZwxKkg=@lists.linux.dev
X-Gm-Message-State: AB4q+uEmG+GD9fh+956iVI2XOzagDqqMToeX99kZROhvSbVEX8wode9G
	UPNKGOJzJzybgk6ZgAjR+hyFm6KM8DMj16iaUUD5rYvfD6fbITG+UXF6
X-Gm-Gg: AZFdTZcQ/mmYClld3F+3LtMCia5CSNLSonpTTtcEsC1vVaejP6DOLiUtccv+JFfCpmZ
	RCpODe8tM1fQB2lpiq6Otqww5EtB8/JaKq2jhTQ35/G8ikuEUasigJse2zcEKfzHIMHsiNC33OZ
	xtfUA2euNODebrXaTkOd6wf6JeNY5zyp66hrbX8ZpxZwQ/jKDpxgAZH7YWlwjpo0xeNp8vG/Nu6
	+5g3D0gGcHjlid2Q2UTWSTpkmmaXkpxgiOFLMhgGh3QVs4mu+JZrIi6PXau/YaTsERvdG6WL82H
	uXF0DsWzb/dtu6+1zOLnlZPsY8m29aM3ScNhs+BAz9aaE28kG0x/4f+KdJ0VK4ARqCM7lVLCiCZ
	dFqWYnazk5T9KBOpULF4VYIMY2ZNbHmR1bnvkoRKLe+HCCtsrZzC0ZfdViZa/baxcMgba2EjOc9
	0V5BaQ3xhcFK56KU2twh/EUZWYOZnSm3pP2z5hpHXNRR+4w2KxD+Re3r1jJkS6pvsZbI2aohhaH
	c/UQLwsLlapedptyttND/FPtjcqnAOL8c2LfSYhC4P6JTx7z2VDDKvje0UhkYQns+z6lOItHTyg
	pXnzTOjfbJUJW1RFjSWGPUqBNFXcC9WV4sAWQjw/7G1VMymiCCVuBzJWqJBxNsMW
X-Received: by 2002:a05:6000:18a3:b0:4a6:5a2a:f5a3 with SMTP id ffacd0b85a97d-4e04034f62cmr6606671f8f.3.1796815061760;
        Wed, 09 Dec 2026 03:17:41 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0291f151fsm5626043f8f.39.2026.12.09.03.17.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:17:41 -0800 (PST)
Date: Wed, 9 Dec 2026 11:17:40 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Angelo Dureghello <angelo@kernel-space.org>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, Greg Ungerer
 <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>, Frank Li
 <Frank.Li@kernel.org>, Frank Li <Frank.Li@nxp.com>,
 linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org,
 dmaengine@vger.kernel.org, imx@lists.linux.dev, Sashiko AI Review
 <sashiko-bot@kernel.org>
Subject: Re: [PATCH v2 09/11] dmaengine: mcf-edma: fix wrong BIT() usage on
 u64
Message-ID: <20261209111740.1995ab4a@pumpkin>
In-Reply-To: <20261208-wip-ks-stmark2-dma-fix-v2-9-0256b3500e53@kernel-space.org>
References: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
	<20261208-wip-ks-stmark2-dma-fix-v2-9-0256b3500e53@kernel-space.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 08 Dec 2026 21:35:13 +0100
Angelo Dureghello <angelo@kernel-space.org> wrote:

> Fix wrong BIT() macro usage on u64.
> 
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Reported-by: Sashiko AI Review <sashiko-bot@kernel.org>
> Link: https://sashiko.dev/#/patchset/20260907134037.1855408-4-gerg@linux-m68k.org?part=1
> Fixes: e7a3ff92eaf1 ("dmaengine: fsl-edma: add ColdFire mcf5441x edma support")
> Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
> ---
>  drivers/dma/mcf-edma-main.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/dma/mcf-edma-main.c b/drivers/dma/mcf-edma-main.c
> index cf2048bd77bb..82fadfe4552b 100644
> --- a/drivers/dma/mcf-edma-main.c
> +++ b/drivers/dma/mcf-edma-main.c
> @@ -29,7 +29,7 @@ static irqreturn_t mcf_edma_tx_handler(int irq, void *dev_id)
>  		return IRQ_NONE;
>  
>  	for (ch = 0; ch < mcf_edma->n_chans; ch++) {
> -		if (intmap & BIT(ch)) {
> +		if (intmap & BIT_U64(ch)) {

That is going to generate horrid code on 32bit.

>  			iowrite8(EDMA_MASK_CH(ch), regs->cint);
>  			fsl_edma_tx_chan_handler(&mcf_edma->chans[ch]);
>  		}
> 

I also can't see what limits n_chans to 64.

David

