Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796808586;
	b=LX/re9ulY37eqsLO8P6sZ40K4AoQjwb8rPQabsMR0hOMGicAbRIxCrC+r51EtN0vd804
	 UtspIw7qrwObyplqR7zx73gYPLysW4XiZbNmJE3fFcxgY1f9pQID0N0ys6ErI2KnYfZi0
	 bxg1NerqSU9PqolPbddQoPXwQyCv6Lb3mwns0C1k1zaKNAtRIz0UBNkKRg7tl5wh7GXQH
	 OLMJQDShsmwjBDN3O6HfQ4FLYXdM8LI1c/GY+N8tRdd0spQ3I3aqLwvn1lGkC0XYcuXfK
	 z42iwb61ftRF7rL6B3LU43S7Hw2gRXdJmn80hPVEwW8UbX/BVpgq4X+GpgxQoS7HntQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808586;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=ykz7t/9cRHyuRyLxYoliIsrxq4uui0cLYCHMRtWcNhM=;
	b=Azl1PO6Hb+QY9WmElViNAl+SHf19gQa/+r0QKLqaM/ScXxtgUzdPtrTGcELtenkICn8Q
	 hu4pGAqCUsEwqXQpgjKDl1d1inwtwR1VRz8S05D3o20FED/6EaocALVHV1WpwCHHmPjhS
	 Fn3cZ6jHbLXUSIRtIol8yW9hrRZLW1otCWp9dfqkc4zTa07ld377UCATYlJCsIWb3l4n8
	 eqOzUp4pZu1j42rYsr+kKQYzUN3C/U/eO1BegDXGAM4YI8PqRM6yz8MTxdcG9gXPYZFDW
	 IVmZ8cWQBPsblUVYc8Eo/NQArDe9+ebjV76fLcCnCZvvvjoSUkpfIwQuhvxquEg7XNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=NBFZf1YO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A28606A31D
	for <imx@lists.linux.dev>; Wed,  9 Dec 2026 09:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09A28606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=NBFZf1YO
Received: from localhost (unknown [IPv6:2a0a:edc0:0:701:f9a:93b4:6dbd:54b1])
	(Authenticated sender: fdi@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 97C7020025B;
	Wed, 09 Dec 2026 10:29:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796808582;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ykz7t/9cRHyuRyLxYoliIsrxq4uui0cLYCHMRtWcNhM=;
	b=NBFZf1YOdy2xgFRdQSJ+lJ3CFkCYca1/emE90mQwJn57IPGEtfB7ZjMvZXpE2wAmokQAgp
	Ja1p49NPAUatBOl250ZUKy2rrnqL9d+4bBLOXH3EdYiTHaOcr0Bh3coJ/jgj8UvQ8piEWS
	6BboQepCZDaPENsiJkcbVXPpRDl6BnIweU1rhNIQfjzsKoJOdp8WlDzhMjgJrVlGpFq3VQ
	cIg2t3VF3l3Q8lQ9WOw0DC5awTpJjd+w+epmVG2UUEVVpxgs6VmZcv3HRAPPEZmwJR1qwD
	6wsradW9RZLBDbw+4bObBigVqSoq3FFikTki+71XsgkrZl/CWIxWq6uigvG2dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796808582;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ykz7t/9cRHyuRyLxYoliIsrxq4uui0cLYCHMRtWcNhM=;
	b=Q2MVPgRZTKviYs0PlKB/EpiF0hRLdOrPGjBjKpat3J1tsyf7/3c2+RPABRD09IvERT2Syf
	noMNYeL7PXo/vUMIrP/vFq9RWOes6chk+Qc3hqEOZNrJ6MYGLANRJsIROfOL5d5+KV7Ctf
	mcB6Xs1TMzDU4CbLsI992lSAsZRQsDHk/NxFRZ5V8dKYthfGQ4jTG+pDuoBD+VTTPR7qb0
	5P4bXGpirGa9WkF3nVn8UEhAeAuXlAMiBvbmVvpZfhe4oyJFs0gpoJ6qxXTmZnA0qlBTfS
	pXfbPxdFprnnIY9NhhekK/vLfE7MJ2dmJ0YiCCJP56I729NKpOje4NAG2QemXA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=fdi@pengutronix.de smtp.mailfrom=f.diener@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796808582; a=rsa-sha256;
	cv=none;
	b=La/zADmcXZWy2fkD0DMUDeEhr3b2u38eP27ryHuECOaPecjkIwyl/SNg7CRFLvL7vbzQiz
	GZ3oLIDTpAZOj23hTf4Z7VVBbFDBXCQnKlJVoyfuVOwEBcgFSBe7ImKTWBmUjU/5wiDtTQ
	obf927NLt0AIC289QlDHKKTBzhquMZPMAQYoxqPhsk6W7lbK0kyD5NKxLAFXvmfzNJyWsw
	eJQFxCOkom/+x6SwzzK4eiPgg2m/qj4/vdj67D0FYrqYWdUhWT7l3bz9e7qGftgkyyTQWu
	q3A+n1SylHca1OZjpxjUX1XwA5BIDtg7AZTKozNeIwCgA4Wul4/yg/l31WEQfQ==
From: Freimut Diener <f.diener@pengutronix.de>
To: Francesco Valla <francesco@valla.it>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, Sascha
 Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team
 <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, Shawn Guo
 <shawnguo@kernel.org>, Francesco Valla <francesco@valla.it>,
 devicetree@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Marco
 Felsch <m.felsch@pengutronix.de>
Subject: Re: [PATCH v3 1/3] arm64: dts: freescale: imx93-11x11-frdm-common:
 Enable I2C level shifter
In-Reply-To: <179675526494.223001.11882690463236409236.b4-review@b4>
References: <20261208-imx93-frdm-fixes-v3-0-5e42fe477166@pengutronix.de>
 <20261208-imx93-frdm-fixes-v3-1-5e42fe477166@pengutronix.de>
 <179675526494.223001.11882690463236409236.b4-review@b4>
Date: Wed, 09 Dec 2026 10:29:42 +0100
Message-ID: <877bhipzsp.fsf@theta.mail-host-address-is-not-set>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Francesco Valla <francesco@valla.it> writes:

>> Without the PMIC's I2C level translator enabled, probing the GPIO
>> expander fails with input/output error:
>> 
>>        pca953x 0-0020: failed writing register: -5
>>        pca953x 0-0020: probe with driver pca953x failed with error -5
>>
>
> I assume you are booting using Barebox? I did not see this with U-Boot,
> but there the board setup code manually enables the level shifter.

Yes, indeed, I encountered this when booting from unpatched barebox.

While including this in the respective barebox devicetree makes the
error go away, I did not submit a separate patch to barebox, as this
change will arrive there through the linux devicetree sync once this is
merged.

Best,
Freimut
