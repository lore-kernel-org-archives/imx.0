Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302069;
	b=Vkuh1JnxoEynoKsaSZxUpPR+tCTtZz/iS9ZaMrLUPWo2FNL40LlcyBNiKmsGCeynIWBS
	 qEILvitB3qRWIu19A7eNIZJRskJm5f9ibqgSQGoxynoBvk7JmDLk/V0hRVjkMLdwwsuJ0
	 uKX04GmSIOw6LJnoCBuUEp1REVhQZKlasQoDJkUDE9BlBtjxd4ZOSbLZ/QuDgYTAtCtt1
	 Yp0T6r6Ay4hQtYrih5ilof5T2WL3jkcVwHBXbLS+lgI0HOtEnhhQ9ROnAwaJVlqC2VCa5
	 yjnzSFrOxo0LnNh9knUU/tWM/t669PAQEL2O7BnMzEgpf/mKNqJtgd0spTREV7E1WYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=m4x9r7MLZ3P6K7CElqHLa2Izsc2ENLKUalb2ucyK22s=;
	b=zBAPHR7QiNoGlhIMRzUHI3Apq3gwUhMJ1ddyTGsaS0XTr8BHTiMKcBRLCcqSu+ECDCyA
	 fE4szk/ASgwFsnUNBc6KjKO0spkwEuWHC25VxwpOuzZtaWEfmMXIf/+p66m5wuUJY58o8
	 luAXBUuo4JWA/FBWmRMqz+BAeBnFLzmBEx9vtx4MGJSEorNKl7vEx7S7sceGXwLMCpK5h
	 A7p2WnOYPALiXo+b87FJaF/QcTOtuXahPgsiFZ+DJ7IA4uDajNwzOjppryemtUe/yR6d6
	 wCc3mXI2uIa18PvLD18/db26NYQUFeCMlOc9Y9beZl0b4lM6cXRw0ynTZM2cvg+ThWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rUR071fb;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01CFB606A33E
	for <imx@lists.linux.dev>; Thu,  3 Dec 2026 12:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01CFB606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rUR071fb
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso7380632a12.0
        for <imx@lists.linux.dev>; Thu, 03 Dec 2026 04:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302068; x=1796906868; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m4x9r7MLZ3P6K7CElqHLa2Izsc2ENLKUalb2ucyK22s=;
        b=rUR071fbHnUauPHWLAqkL39ExjYFZS0hrPGVmwo4fE+xeRIlaRmBWSVnBPZXgp+swm
         UC+QON/DckqrM/ADxazlZFQVXXXHTV0V+El81UFhMJs309LtL+MN7dhj2TqiQwSxMZbz
         5gPaq7Dc5X9f9Q1Bc2rwz1wyUnkljjKa0BbduZD9ABRXInU4b4OQRwABDqIx9Xwgq/C3
         Hc56EdkD37TKJud0Dyhjk5gIz+ePabIr6gWuOuGesqJLIp0pmMjcgaIOMcA6HfOBuPdL
         nglY5LbjsWMqBUDbp7ZMR+peA5DyERHD3XSmgf8Vu0ASWCY/B0TvJl6uBBkbn5RvUYOh
         546A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302068; x=1796906868;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m4x9r7MLZ3P6K7CElqHLa2Izsc2ENLKUalb2ucyK22s=;
        b=KehHKo62nocvCvYFqEfS5yI39ge6H9fw9wg1TSU3o7PHTy8BaVtKfG5e1HZ1R8+h2P
         GScLnVXix7Tk9KGQ67DwzjBDF7/vuPuD7nQPSGLIkzKNXgsVqBcrHUpwhkyp1xLDnvUc
         zuGxM7SsCi589pLmQt/2tHJ6nApQBXY/qgQ4Xohd65CjVWovITeKxZivTbSdG3+PxcxZ
         EGkdtd5+t/8ra7CVVJxCFs7Gr+w2KDqYkwKpFgDI1kVMYev9m1gVqaNkPNLcYtuvq4g/
         LCw5exbjZbLk5DC0m1FAQToQUOxmy7XTfUuLvamaSDvYYkKHiBp7Fun5F/JdyaXg6JD7
         f5BQ==
X-Forwarded-Encrypted: i=1; AL+hErER/scxvY+BIsmFcSWt/cNc7e5/rWtDhSTVHlsEh3R4ddnBQDiyKZ8kIdZAhw5vivBI9fk=@lists.linux.dev
X-Gm-Message-State: APuU4Z8tOuiRbhFPlLoCT2SEeQvhvKnnhttRz5BBOrF6NGBY5v50e1+D
	jkIWiIphDarnfKrEHy6qykr8clFsHZOnO+Ko1U6XUsx0BZqbDPxnEImI
X-Gm-Gg: AZFdTZfhNRCVT0h3QNhBa3y24mwgO+YmO7Z53NTs5soeuGzLMC8+ezzEtQQTCmVFa7s
	Akom4WzXw4irkQNEejqa/2kcF6ZPc2oc9TGp/M5AYwBiH2GTWDIjgYhcwkPOoZshTKQZ7+P5ewU
	8nkeCtxyHp8uG/zoPjr0DwbewbJ71ohShDuSUfb0jfw7B4FSlPilC9UguWxfH8NkpeWSmyFce3J
	rOAHxjzZEmn/Ncpdru/MZ8GEHMgE8U0c6Tck+Ftchan6J4mNyWSqxnu9Z/Pv3+01FkMM/vxFwQs
	vK8iBRyuJzfTL7i3jp7BVoB3VK/NJQLFw6PUwHxfYugX4htOlhuJTYnSDUHr4U79tI1uLChWykv
	3YHI0skQ7f8ICjaEdNkSS9zfFCA9dhYSaSO723Y6EfFnvycAQx0qu7JATRXE2UYddhV9IokvmzV
	i3oS70eCTmXNwd6MN/WYDyTM0Kt3U81vAy7ASl16H+To1zB6wKV0tCrCqr3uaXX8l+62tb4Kfvq
	5JyuT1A6K8LrEyv2yN43Ypi1i3CEw8QsO6XmYpBROPspae/8gf8ZAe14CBW/4TtCA07/dOofb5P
	76kymTaC1azZO9ydI1B8AOhJhpo=
X-Received: by 2002:a17:90b:5346:b0:3b0:9976:c1c6 with SMTP id 98e67ed59e1d1-3b41c9bbe00mr41221824a91.66.1796302068221;
        Thu, 03 Dec 2026 04:47:48 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfebdbasm23853022a12.13.2026.12.03.04.47.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:47 -0800 (PST)
Date: Thu, 3 Dec 2026 20:47:41 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Niklas Cassel <cassel@kernel.org>, Hongxing Zhu <hongxing.zhu@nxp.com>
Cc: Frank Li <frank.li@nxp.com>, Vladimir Oltean <vladimir.oltean@nxp.com>, 
	Damien Le Moal <dlemoal@kernel.org>, "linux-ide@vger.kernel.org" <linux-ide@vger.kernel.org>, 
	"imx@lists.linux.dev" <imx@lists.linux.dev>, Inochi Amaoto <inochiama@gmail.com>
Subject: Re: [PATCH v6 8/8] ata: ahci_imx: Use bulk PHY APIs for calibration
 PHYs
Message-ID: <axFk2I8qqzLxQXI6@inochi.infowork>
References: <20261130063607.294823-1-inochiama@gmail.com>
 <20261130063607.294823-9-inochiama@gmail.com>
 <173fe224-6ec9-4f40-b63c-b2d88887901f@kernel.org>
 <aw0oMxRItHlSB_Da@inochi.infowork>
 <aw1a76ZPBh5EA8N2@ryzen>
 <GV2PR04MB1201951A2671E277C885BA5EF8C4D2@GV2PR04MB12019.eurprd04.prod.outlook.com>
 <axFjRdXuahpGEI3A@ryzen>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axFjRdXuahpGEI3A@ryzen>

On Thu, Dec 03, 2026 at 01:40:37PM +0100, Niklas Cassel wrote:
> On Tue, Dec 01, 2026 at 07:02:06AM +0000, Hongxing Zhu wrote:
> > > -----Original Message-----
> > > From: Niklas Cassel <cassel@kernel.org>
> > > Sent: Monday, November 30, 2026 7:16 PM
> > > To: Frank Li <frank.li@nxp.com>; Vladimir Oltean <vladimir.oltean@nxp.com>;
> > > Hongxing Zhu <hongxing.zhu@nxp.com>
> > > Cc: Damien Le Moal <dlemoal@kernel.org>; linux-ide@vger.kernel.org;
> > > imx@lists.linux.dev; Inochi Amaoto <inochiama@gmail.com>
> > > Subject: Re: [PATCH v6 8/8] ata: ahci_imx: Use bulk PHY APIs for calibration
> > > PHYs
> 
> (snip)
> 
> > > it would be nice if we could get a Tested-by from someone with HW.
> > Hi Niklas:
> > I run the tests on i.MX8QM MEK board based on v7.4-rc1 plus this patch-set.
> > Tested-by: Richard Zhu <hongxing.zhu@nxp.com> on i.MX8QM MEK with v7.4-rc1
> 
> Thank you Richard!
> 
> Since we have confirmation that this does not break i.MX boards,
> feel free to take this patch via the PHY tree, since it depends
> on the bulk API addition:
> 
> Acked-by: Niklas Cassel <cassel@kernel.org>

Thanks for the test and ack.

Regards,
Inochi
