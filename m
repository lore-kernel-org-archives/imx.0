Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018564;
	b=hdMaNlWFgcuq0S4s5PRyngl53+60AZXCBkpHAHKJD5oIIXHte/m69c/1BkOpzxiVQpP6
	 GgKvBuQYlca5Mqex93IjEegL4AaPyR920MOx6UFYmiW5qm191liuirpMLPjDq/Q9uIcuH
	 z68P7+0LN/1jzrlmYb5rrC3q+zEPGN6QPBorFqVuE4VE9U5b+sQ/iWhTLm394cUbfw0as
	 Ubi9eamx9kLi45kY9IgGinVvoCQk3ukQl97+bZYLCDEtB/0h9dSoDYT9CF+6L/h4T9OWC
	 k0ciiOr5kWkIiQECXgx+IRTgqROnsVSAZSQOGp0RrJGKyi35L1rAB/NQ8259sm0qwjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018564;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=376FnHpZwb4aGUgIzKTP8aQnCB0Z/C4vddC4Ur8MP6E=;
	b=fCRnqtnO1chkBua5hj6xkEhbyf8767QOXWOJ0JYp6I1K7BiS2T9zC0nnns2qazdD1yb/
	 oNl6wDCB8b83K9DXWBmCDdq7QPJPHAyGJUpo/Md8lnGncS51qo3L5x+umPWQxO/vcc17Y
	 0HanYJrMtwJQ1ToY69XHpsZU/kdzB5PAEYb6tRYDGdz+ZRQRJvXDL2E5Z/yTkLJpuTz9O
	 7quT2R3bUfuSfp8cvKhjuKPenVvbchxZuZTc361p0KOd6JS1b9S+Ibx8QvQ1cUcj8Z+2T
	 STWWAewBKPN9QLzlaaq9zphAUMFPjseIotxVbzGcOg9MDjBmj6JTdKDcP4Xbt+LhdsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HTdlNbFq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ekVckBv5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECF21606A337
	for <imx@lists.linux.dev>; Wed, 23 Dec 2026 09:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECF21606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HTdlNbFq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ekVckBv5
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN92vHX1792874
	for <imx@lists.linux.dev>; Wed, 23 Dec 2026 09:36:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=376FnHpZwb4aGUgIzKTP8aQn
	CB0Z/C4vddC4Ur8MP6E=; b=HTdlNbFqU22xVfGcFDurbDyoMtXE3Nx4fx8xSCOL
	wKFi2aBwgDodkqgaItdrDf5/ziribEpTuEqxUYYobjDvp/rhBGabzHpl/2mptEjT
	FUqwUK/DLm4CDTQDM+WlkjJBp8qzjxK4Abdx2VCT2iEeKL2VyWQp1ppfb/c44XC+
	EA/TyMTk0QwZMQDccDbO/+0W1FOF+81O/i6r1MzDi9eXPzfJ5WFBn2j9ZpvhJ5t+
	98U2ecPKSlqickd7QxhCVjDrEEtsWySDtTJPSyMte9+vubth9AiROcl/lRXH3QT0
	R8+H08XFkV2PC1Ia5zQcTxA9VwBPlYv6uev/MqKb/qSB0g==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbax83x7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Wed, 23 Dec 2026 09:36:02 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b6202bd000so3579075c88.0
        for <imx@lists.linux.dev>; Wed, 23 Dec 2026 01:36:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798018561; x=1798623361; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=376FnHpZwb4aGUgIzKTP8aQnCB0Z/C4vddC4Ur8MP6E=;
        b=ekVckBv5kVLlAmznPlHz7WXoXDv9mJWSWJCyshbVrDu6dc/etEao/mYF4GOJDntd/s
         MDNT0OIB78miTjmmIvEd3pStc70dRxyEdLIJk73yee2Th7gOPF619AkoZVk0e/ZUCnp8
         TICYbLaRehtcgsXjjQd9HFmsIBsVRT/AKo4Uu+3sVO0P0DNYEJeWYW1fPGuN/RUESSAj
         p2Sp/AsgsfN8WxoEj5O1gBYd322PlJ0UfmeUlIwKbB72z042MxCNTgnOyubnab4trWA6
         6s37rG/luhA0OVyBXjYj/qCdEoBDlM9vcJvRdVmroGLi4oUhg5OPSnNWGBOoZvkdv7tu
         1ufg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018561; x=1798623361;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=376FnHpZwb4aGUgIzKTP8aQnCB0Z/C4vddC4Ur8MP6E=;
        b=ynsp7fOLkSS8/fO+LPXzCTPbO++F+Xpo5hGZ7q4xsr2a4yFrLxM0A+uRCFI6oKVVR7
         6hQvYogPzWxwc3vH3Hfqz40VRamD1YhNe9zc0dCVgO+Uw+Dz5Bim+HkvYbIOf5lvBew0
         oy9/5oA397Yq+CxYzkxp4f+vKwAyZ0OcH60mKpZ5wjgZzRKfYaDxxMOKANFkTMzWDCSn
         Wit0eZrpVBhQGCRkPqk+mQRO9qT6t6hQ96YvuV/0hUe6wra7scuGD/fRu+gO6E5THUJw
         9K4tIftY2fnJdWQMBWjX5Vyq/1xDpIwFGUi50ch1Z6wVFTyeSDZcOkiDltkPMe+8NzPw
         PheA==
X-Forwarded-Encrypted: i=1; AL+hErHSVlDSyNcG7bzvmsdMFRHAlHNSdF4GX7pb4oLtzfmnMrtjMQkJbgzbPrLjWBR0T3GhtYg=@lists.linux.dev
X-Gm-Message-State: AB4q+uFgnDQfeqQpjc+OBQnSwxX0H3klf7J7YSwgOz8MaG+DV6OCs/Zt
	HJbB5TYMvIclb+MkDhrhArGR1OBUhalCk7ptM2BGL2HutVyCebroRqO0H7Ch3kPr3P22R7YywFY
	f8LGWmp+HS58n0o85poPE8uc9tGF4Bjj1/TASbLrMUjpZzgGZ6KiK268=
X-Gm-Gg: AZFdTZfQQfEHh8CpYWOR8+AMYDpW6MojPnxfScJ0x9zR+DAdgWeFgty/i299onTwPVD
	HzNdC/MIgXeCsdK17bq5wF+JuRqaJOPeyGKfrx5fad5tCCq/5QXzjg6XKNxzeFCUeHHuEQj06vu
	AzpJ7L8rMLZ+eQEuHKx2VAUb+oGGS5bT0s3DHPTrLJv00ZKKIgWd64ERTybAWtoMggQ9tzyM/FT
	USSpylYr6PSYn35UKFHOdwSiIeyrLMu8bAKL/Y/cnDvMI7o6UqeOFa0DP6NLSsUgilvgfesAch3
	SjlkO9jpUBYW9pomHoveQ/xL1qMvqPRr1lBr6fIYCZy5OAPGRzk4KEdMLFaU9uv4uytu1P2HRCz
	UhDXPkWwAsBviFWFi8ruMFYCLu69zbB/Zd4GdOO3g/EN3n/90jBqRi3PbsmkjZ5KOWKF3KQyUQg
	ZD6MpYDpOko1tPGmJ3KmVNG2ikm0AqwUjKxw==
X-Received: by 2002:a05:7023:c9da:10b0:1b6:2f11:662 with SMTP id a92af1059eb24-1c9b3734733mr4480214c88.2.1798018561341;
        Wed, 23 Dec 2026 01:36:01 -0800 (PST)
X-Received: by 2002:a05:7023:c9da:10b0:1b6:2f11:662 with SMTP id a92af1059eb24-1c9b3734733mr4480183c88.2.1798018560727;
        Wed, 23 Dec 2026 01:36:00 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm39148066c88.13.2026.12.23.01.35.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:36:00 -0800 (PST)
Date: Wed, 23 Dec 2026 01:35:57 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: Xu Yang <xu.yang_2@oss.nxp.com>
Cc: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org, Frank.Li@nxp.com,
        s.hauer@pengutronix.de, kernel@pengutronix.de, festevam@gmail.com,
        linux-usb@vger.kernel.org, imx@lists.linux.dev,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        jun.li@nxp.com, advaitd@mechasystems.com
Subject: Re: [PATCH v4] usb: dwc3: wait for the port to leave RxDetect before
 xHCI reset
Message-ID: <ayuV_d0lLVbgJSVA@hu-petche-lv.qualcomm.com>
References: <20261221072544.4187664-1-xu.yang_2@oss.nxp.com>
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
In-Reply-To: <20261221072544.4187664-1-xu.yang_2@oss.nxp.com>
X-Proofpoint-GUID: T7WFL1-3MNq9sdlXHLgyw-vP0Sbj6yBE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX9VhKstz1qETx
 WShx7d+hOi2/Oso5vMNBWk8pY2O0Jf1mJpdG1p8JQGDqn5wuU4cQlc315423CYa+ds/w70dtIpr
 c/YJUZfsr+AiYq4saiKV2gVz1WUPYCQ=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2b9602 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=hEdfcAjkDTFuX0a5:21 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=8AirrxEcAAAA:8 a=1sDxc9piAAAA:8
 a=EUspDBNiAAAA:8 a=7l2gB5CsgU559HODsBwA:9 a=CjuIK1q_8ugA:10
 a=Fk4IpSoW4aLDllm1B1p-:22 a=ST-jHhOKWsTCqRlWije3:22 a=SbZ2-jNbB10f3ECG57Fo:22
X-Proofpoint-ORIG-GUID: T7WFL1-3MNq9sdlXHLgyw-vP0Sbj6yBE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX95WSFqlg2oUU
 TXnweftxAprGOK3rwSztpDaYxy8HoPE7RSNwzIuXWIsxGuK2uSI8C4oPXR7wnrEU2/AWsBmRofT
 8C2wR42vstnp+Wf7qTKBctxDSJpyR/mkpjThtRYdgyEGemGRs3Rw5xkM+md44liixkYUHGBVzss
 VUX9lEoaJ3RFNPPWUkDOPNS35bZdpT1Z3+Ypr+d/XfhinuXyXb9RyTzVea9SkzzLR3Blq5RH1hC
 FIDtbUDEUnxlXXTYEzamRH7FOu778iOco7KeAicbNXvqjAvyUtkOnazzj38qJTnAaRPVDxe62jS
 k9J7oVcn7aQOZ7QyompNvOiLQBHmQK7IhQk5zEACbXo623pcL06IMSm1OHM6Qn3kevELrPkLrbF
 xJ3x+Fpg/Ere6yNHe12Zg6Y6D4O0uur8sc3uSTWzSBJcdkZwn2Mu5uyYe5hZ38sxhifRQplZEvK
 wzE8K3+MJtiafajlKbw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230036

On 26-12-21 15:25:44, Xu Yang wrote:
> From: Xu Yang <xu.yang_2@nxp.com>
> 
> When the host controller loses power during system suspend, the port
> state is not retained. After power is restored, the port starts in the
> Disconnected (RxDetect) state instead of its previous Enabled (U3)
> state.
> 
> After the controller is switched back to host mode, testing on an i.MX8/9
> SoC shows that it takes about 2 ms for the port to leave RxDetect and
> enter Polling.

At Qualcomm platform, if I assert/de-assert reset to controller during
system suspend/resume, I can see your results, it takes ~1.8ms for
port enter Polling after set host mode.

After calling dwc3_set_prtcap(dwc, DWC3_GCTL_PRTCAP_HOST, true):
DBG-PLS usb3 port1 t=+0us: 0x00000280 0x00000280 Speed=0 Link=Disabled PP
DBG-PLS usb3 port1 t=+309us: 0x000002a0 0x000002a0 Speed=0 Link=RxDetect PP
DBG-PLS usb3 port1 t=+1774us: 0x000002e0 0x000002e0 Speed=0 Link=Polling PP
DBG-PLS usb3 port1 t=+25951us: 0x00021203 0x00021203 Speed=4 Link=U0 CCS PP PED CSC

At default Qualcomm platform, although we power off controller, the register
content has NOT lost, it seems there are retention logic for it.

> If xHCI is reset while the port is still in RxDetect, the
> port does not issue a Warm Reset.

I have also tried this, it is common behaviours.

- PLS=RxDetect before issue HCRST = 1
t0: PRTCAPDIR=host written
early: t=0 PRTCAPDIR=host, RxDetect at +357us, dwell 0us, HCRST written at +358us, done at +2801us (ret=0), traced until +52803us
early: usb3 port1 W t=+2us PORTSC=0x00000280 0x00000280 Speed=0 Link=Disabled PP
early: usb3 port1 W t=+357us PORTSC=0x000002a0 0x000002a0 Speed=0 Link=RxDetect PP
early: usb3 port1 D t=+359us PORTSC=0x00000000 0x00000000 Speed=0 Link=U0 /* HCRST = 1 */
early: usb3 port1 D t=+2800us PORTSC=0x000002a0 0x000002a0 Speed=0 Link=RxDetect PP
early: usb3 port1 D t=+2802us PORTSC=0x000002a0 0x000002a0 Speed=0 Link=RxDetect PP
early: usb3 port1 A t=+4756us PORTSC=0x000002e0 0x000002e0 Speed=0 Link=Polling PP
early: usb3 port1 A t=+29085us PORTSC=0x00021203 0x00021203 Speed=4 Link=U0 CCS PP PED CSC

- PLS=Polling before issue HCRST = 1
trace: usb3 port1 B t=+0us PORTSC=0x000002e0 0x000002e0 Speed=0 Link=Polling PP
trace: usb3 port1 D t=+0us PORTSC=0x00000000 0x00000000 Speed=0 Link=U0 /* HCRST = 1 */
trace: usb3 port1 D t=+2355us PORTSC=0x000002b0 0x000002b0 Speed=0 Link=RxDetect PP PR
trace: usb3 port1 D t=+2357us PORTSC=0x000002b0 0x000002b0 Speed=0 Link=RxDetect PP PR
trace: usb3 port1 H t=+20006us PORTSC=0x000002b0 0x000002b0 Speed=0 Link=RxDetect PP PR
trace: usb3 port1 R t=+104958us PORTSC=0x000002f0 0x000002f0 Speed=0 Link=Polling PP PR
trace: usb3 port1 R t=+110374us PORTSC=0x002a1203 0x002a1203 Speed=4 Link=U0 CCS PP PED CSC WRC PRC

I was wrong before, it looks like a common requirement that we need ~2ms to
wait PLS for Polling, and Polling status is the pre-requirement for port
reset when issue HCRST.

> 
> This prevents the link from recovering because the USB3 device may
> still be in U3. Once the port enters Polling, it sends LFPS.Polling, but
> the device does not respond as expected. After three Polling attempts,
> each taking about 360 ms (tPollingLFPSTimeout), the controller reports
> the device as disconnected.
> 
> If xHCI is reset after the port has entered Polling, the port issues a
> Warm Reset and the link recovers quickly after the device responds.
> 
> Note that the link keep at U3 in system suspend state because the analog
> circuit of PHY still remains powered on i.MX8/9 SoCs, while the digital
> part of controller and PHY are powered down. Also between the controller
> and PHY, there is an isolation module which preserve certain signal states
> before they are powered down.
> 
> Add a 2 ms delay in dwc3_resume_common() right after PRTCAPDIR is restored
> to host, since that's where the issue start. This allows the port to leave
> RxDetect so that a Warm Reset can be issued, avoiding an unnecessary device
> disconnect during system resume.
> 
> Closes: https://lore.kernel.org/linux-usb/CAAPs2HRD0tdyT8sz2phFUQhkSPQ_nx7+GSA=OimAqV4kxcyoeg@mail.gmail.com/
> Tested-by: Advait Dhamorikar <advaitd@mechasystems.com>
> Signed-off-by: Xu Yang <xu.yang_2@nxp.com>

Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>

Peter
> 
> ---
> Change in v4:
>  - Move fsleep() into dwc3_resume_common()
>  - Improve commit message
>  - Keep Advait's test as no big change
> Changes in v3:
>  - Check dwc->xhci_power_lost as suggested by Sashiko AI, it's more
>    meaningful than previous check condition.
>  - Drop the addition of the needs_full_reinit flag in dwc3-imx8mp.c
>  - Use fsleep() as suggested by Frank.
>  - Add Advait's tag
> Changes in v2:
>  - Rebase to latest usb-testing branch
>  - Add it to newly added dwc3_xhci_resume_quirk()
> ---
>  drivers/usb/dwc3/core.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
> index 46d793d20576..6b8c3d35bbc9 100644
> --- a/drivers/usb/dwc3/core.c
> +++ b/drivers/usb/dwc3/core.c
> @@ -2713,6 +2713,14 @@ static int dwc3_resume_common(struct dwc3 *dwc, pm_message_t msg)
>  			if (ret)
>  				return ret;
>  			dwc3_set_prtcap(dwc, DWC3_GCTL_PRTCAP_HOST, true);
> +
> +			/*
> +			 * Give the usb3 port some time to leave RxDetect before
> +			 * the xhci driver issues HCRST so a connected device in
> +			 * U3 can receive a warm reset.
> +			 */
> +			if (dwc->num_usb3_ports)
> +				fsleep(2000);
>  			break;
>  		}
>  		/* Restore GUSB2PHYCFG bits that were modified in suspend */
> -- 
> 2.34.1
> 
> 

-- 

Thanks,
Peter Chen
