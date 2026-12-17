Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490910;
	b=U9oHVoOkMesn3mHZKRzrRv7eNy0FbjUIYoZrs8UlbcgjGsA4FmI73f4/h+h4e3HFJg1D
	 RC/mpuOvDYEt0gG7mKd+q5DwgbAvid4Io8JLQE7KrHzfDAaOQAG6Qdh86YUDPJYyuOBLm
	 ZC/cGotV0tikY2M/kYeAQR5oFu7bEDpOx4XjuvWIlkgUevD1g9ByqjVmnnXtmIbgOcoQ6
	 WRe7NrldZ8JbctBZByoPkp16FfXo2s2giHpz09Yh/bBjh37t3Z7UAVw0Qguc1rkOULIlc
	 dLfc2apQ9nXkrXm8deZ9kYfZdZzT0PJ0ar0loWywNI7w0ooTQrhYDnvPnpul4oG2qGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490910;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=t4zCtGjwci8cZnqqc1X4sUEj3J3T0leaqxeuNfb8ovY=;
	b=3VqNeaR4BnMNHx11N8m/i0kBKWWZyzo2gs3DobaUOU7rF8HVBG8AvFTpGWrc/t5CylEC
	 3AsAWxTV5hhpkSFqvnDvCn3HwxQrvR4aHtwce4VSwthdUS0lDQoo+Ar3pWgALZ5Wyz2qV
	 buoOfHMBY2l1BJUIZ7Vqtw8VlRVAepYa8tFnfMU03V5/SsqHHR5Es23+nlnvHwGwlheq8
	 d5kEpaHDRUij7fbpyLuoprGkJAHB0uVZ4aiqK7KoyQ9uOFdzxwGXHcHax/PUlC5EY7NZl
	 UEjxOSuTaukAwI9EY5Oka2axgNJnsq69fJqLA6FV+QYyt1yxDKnEuBVev0qspYYQ+Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gM6OaUdc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LKAM2a1N;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F3A8606A31D
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 07:01:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F3A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gM6OaUdc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LKAM2a1N
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bCXu1849572
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 07:01:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=t4zCtGjwci8cZnqqc1X4sUEj
	3J3T0leaqxeuNfb8ovY=; b=gM6OaUdcx9C57XQCcSSP2yBy2syqcFfBxctybCi6
	4laZuU5Z7wYG3C1kYBJETYxKTnOn/bLBKtT+aX7pITF3ovmXlmfIPEGsv5iedbDo
	zRU3exo4m6r/2Qohl1wvnOvyIIjNmNnm2VbvjN6XxeFBw4UdrfvCfvfJLyJB6MD/
	2FmkqY+3W6zpQxgjbOt2xbj9JJngP2mBeBNqCMKE3wYesLsCQvYOcJz2geR2/OXc
	m8tZow8i8qoNb47nPmI0Stx65MNGD4gCIwpF6GT3j8mabVdvK/embKn3A/GDMC2O
	pbtCc0My5if5NQY0xCyLJ/Koq6zD0sqCflvgYvYaBjZQrQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxk118-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 07:01:21 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so640779eec.1
        for <imx@lists.linux.dev>; Wed, 16 Dec 2026 23:01:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797490881; x=1798095681; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t4zCtGjwci8cZnqqc1X4sUEj3J3T0leaqxeuNfb8ovY=;
        b=LKAM2a1N91DRQaNDqYKeXaKhHzlLGoSGExFgi++aIcReZZpY9OPmb87119fyMaiEKk
         OLZvz7Pd8BwzkZoyWROCXAdpEgW1cVy4ZQpiSleybbRyPRQFPdhGgT56vFYX5wvPx3nf
         ECAxYib16oUH1QKe6X5MduJ/ewK43ee2Zf2x8g8fAcE7EUm1H+Fkz3IZR5MryJqohf6t
         mq7s4C/gWrVtzSH9UhXWcFBmzaWcKGRv2a1WharF1NIC1T4ruiMagOCjDE3C8i1rhHxb
         JCtwIjSP8PUi5HnkFY83ozweLqqsq+OEippW0dyGYDRbgoprHWXb592TgskMGzNEPeig
         L5Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797490881; x=1798095681;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t4zCtGjwci8cZnqqc1X4sUEj3J3T0leaqxeuNfb8ovY=;
        b=QApx3GdTRafkrCmFwkQp3pa0ayQc0lmC7r3SABjlR9uvztZEy0zQDXedbzbwmbDd5e
         lkziZDt0sRkB6NcSC1LkPnqSXNiC1esrDBYf0P1iHB16Mijm0ueULMLKDMSoMsBo/oLU
         OBczKakhikguubRaW6mIF8QTchvxx55MbuCiobTXL+Bd1oCNYKzlGeM2wa+TZwfIBgKy
         T3wXNcDc9LqEeAUsXlnsVGYVW8NYpzfC4IG93sPfQkXSYvcAlLQgsg3+CkfEdtBJnNjN
         PB5d4kAWLd18/o5F1C5ANkPEYlj/+0LtMB/ZBjXkXmFBDFIkn7rI7DbygiO7LG2aGSBM
         /V4Q==
X-Forwarded-Encrypted: i=1; AL+hErGXmReZydmgmBzSf+1gU7xZYJ/5Ku/N/l0tyFmxv1D542opCegXA4iTjvl4qdW0r+GtATg=@lists.linux.dev
X-Gm-Message-State: AB4q+uEslbBDzrbNJUtDAscQ+iHCBkluGnmf2tUatwQDRgxcjMCqv7fX
	kRLT1wCsVY10xwhsex1ptnqOVGbuP6YERE52MtTX8LQqHZeuONyp2Atfc8h0SLKsmuNoWSmJ4n7
	kiIMCWXCyCgma7+o6fjpqLw5p+R0ODtr8GKZL8Oqxew8TNMNjXBrWInE=
X-Gm-Gg: AZFdTZeblmR1dSBTsx2yX6fuEUp0bl5OguBr7n6Fgf37BdBx5A5Vukt/GJGt/sQUU0E
	IOpfFpYnQSlS1qptU2eceorBojqQVIAcJ8dHDvhD8/i9nAomNDyhkRUO9MCPwKF106PcFikenZl
	TGtmQHxfegxWqTexoQ8kNvIUrn3xqLKgFATEW6DEko0lS/zbbkzL77N9EAX2uyMWBqskWIlxsTc
	+P8B1X7ydmFC0qqo3zivyGMy+iJU1RRX0oaa9a2obVxmouGNRxEQ/hTWE//HzCxBoBJ34IKrLTn
	UdqfUrqOSqE8brBV1XGwEfTVCy7RoOiwSN6vrpDZYtGMHo60hWWm84CdMHNA+zwmD8Pa7PWhrA1
	qMBtrB2SRtoUFGtePcGlGNNEbRpJfexwzxmhfVi6eUdPldI3A49BN61Bu0TT6NYM+HuCTavT1dS
	ZO8NOI1dlIwi3W8V0qjyPBce4u9CtjhZmG
X-Received: by 2002:a05:7300:6da2:b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a7259458cmr1081173eec.10.1797490880246;
        Wed, 16 Dec 2026 23:01:20 -0800 (PST)
X-Received: by 2002:a05:7300:6da2:b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a7259458cmr1081128eec.10.1797490879540;
        Wed, 16 Dec 2026 23:01:19 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5fd0a24fsm7923862eec.16.2026.12.16.23.01.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:01:19 -0800 (PST)
Date: Wed, 16 Dec 2026 23:01:16 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: Xu Yang <xu.yang_2@oss.nxp.com>, Thinh.Nguyen@synopsys.com
Cc: gregkh@linuxfoundation.org, Frank.Li@nxp.com, s.hauer@pengutronix.de,
        kernel@pengutronix.de, festevam@gmail.com, linux-usb@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, jun.li@nxp.com, advaitd@mechasystems.com
Subject: Re: [PATCH v3] usb: dwc3: wait for the port to leave RxDetect before
 xHCI reset
Message-ID: <ayOIvMlXvHi7H371@hu-petche-lv.qualcomm.com>
References: <20261216095703.1215657-1-xu.yang_2@oss.nxp.com>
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
In-Reply-To: <20261216095703.1215657-1-xu.yang_2@oss.nxp.com>
X-Proofpoint-GUID: kYygicPj5ZR5bX9GTN-YvfMyy5vZkZV3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNyBTYWx0ZWRfX89MmkxMHgYqj
 NobKf7Th7+Wht/vzODwBwpiVLkrEOxlYy/HPu0NM63yUK/kgdCbTg0VIUv6iHS37EyrnOdNT/vu
 TKWtTis0Sk35setN7Rs6sF/D3VVlF6Q=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b2388c1 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=hEdfcAjkDTFuX0a5:21 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=8AirrxEcAAAA:8 a=A-rJ7tJta96Rih2zpXgA:9 a=CjuIK1q_8ugA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNyBTYWx0ZWRfXw20wlgLYctOZ
 z4sKgr5ErrGc8UQCr8cWHkplUamRNHY7xKfHJVIt+Jm2MCJA/C5jdQtKCIvI6gsVeMSBOlSfN/m
 L3QosPyS7LgqnsA9+MBVWKpoccP2nPv8Nbmxw878aFZlS6x9qZ5nuH2SKyfa3VtVqxKIYoiXh1C
 Msw27pqOMrygpNFiZPhOwI3oqxI1icbUp8KXFRw9rXJom6Mjua2QVaPTY2RRz8utZT1GinB1gqG
 cr3UfaEH1dLzQnWNVDzTGgzSzoxm2vwVOzXSj3yf56aK76fK3kzDjPMkuOmP+/OYhI4fxoD7TBS
 +0AaOd/xLa4JEJvAM/ATqo8ciRkJhG7iY/7brUtDj0pYz8V/MGZ6E0cka0gk5tw4qRMyt2Obz9x
 0Az6N8ryVIQ4SxggBGkONsXn2s296v8bAMydrNxUag2+OjLnbYStJw+7ik4g1MaCNOBciSfOZeD
 czqiLB/4i5E/A5g95Bg==
X-Proofpoint-ORIG-GUID: kYygicPj5ZR5bX9GTN-YvfMyy5vZkZV3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1011 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170027

On 26-12-16 17:57:03, Xu Yang wrote:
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

It may depends on controller's status. I think the state machine is at
Polling after it has run (RUN_STOP = 1) and there is a USB3 device on
the port.

> If xHCI is reset while the port is still in RxDetect, the
> port does not issue a Warm Reset.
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
> Add a 2 ms delay through the xHCI resume quirk before resetting xHCI.
> This allows the port to leave RxDetect so that a Warm Reset can be
> issued, avoiding an unnecessary device disconnect during system
> resume.
> 
> @@ -80,6 +80,16 @@ static int dwc3_xhci_resume_quirk(struct usb_hcd *hcd)
>  {
>  	struct dwc3 *dwc = dev_get_drvdata(hcd->self.controller->parent);
>  
> +	if (dwc->xhci_power_lost) {
> +		/*
> +		 * The port needs some time to leave RxDetect after host mode
> +		 * is restored. Delay the xHCI reset until the port can enter
> +		 * Polling, allowing a Warm Reset to recover the USB3 link.
> +		 * The following value is tested with i.MX8/9 Soc.
> +		 */
> +		fsleep(2000);
> +	}

It makes all vendor's dwc3 controllers wait 2ms after power loss, and the xhci_resume()
will do full reset later, the reason for waiting port status to leave from
RxDetect may not convince me. Thinh, what's your opinion?

-- 

Thanks,
Peter Chen
