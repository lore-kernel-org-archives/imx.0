Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559864;
	b=4Ko8uTODN9sce62poJEBeTXXyKx7vhud8WtvLDste76hE3FYjhUcwbqeND4is826LOYr
	 sWdh8fgIZ/2HNOBtl4yRhGy3mpAPA4AnAWZrQ9Ao91vANNG7XFwjjgz/7szjN+kR1682s
	 bwN2jgwkdLZJNFWjLOU8p97jXvWSBbspZudM0MF4p7n0oZdNOiZjgPVow4gME1VgxOuWh
	 qNaSeNXvYai9pPHHqz2dX6EHUiICd1zJLGlmUzCbO9YMxlUdm9viPq/qN5YFNOuQe3lYx
	 WkbKHuaYkuDFa6EFE5/EEID2nWbSO0pUZRoZ6eBWGFTlHAMztQWKX2SxCmnDwfiySzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559864;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=J9w/h+F/VOGZawA49iQZx7jCS2EHxXlcr6htLw+1cNo=;
	b=uDuQaBbfNlmxVyv1kMqPMcaW7+I9/3YxyQBp6mgLrxsPNu9xD/zzXR+NvDk4ZFrvz8B9
	 pJBZKV9+afXGyhdT8PCKEPm4YfWUH3XNzlfmwgbcusHeL/T8MlYSA+MUWKNFnzm0VbQ8b
	 EHkopFM2Mn5UEF+FFQ9+teGMN83Q+RMxKuat2sNVmujJigsUX5Xkg78EHMnJ92MRWRMAA
	 VLJgYZzHxRNA8ltaOPqdSluixKWtQQr/5x2emuuVj3iUNRHhVskmBPsO0HBpD4EPCOFJ5
	 GdH8K/kP2znFs0qLIdI/vl96xvXPaa9gTzOcbERFLDVOppYFNg8W2NRZhQY0nN8PYZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QRbwp52g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IkSF7ATP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC8D8606A31D
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 02:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC8D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QRbwp52g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IkSF7ATP
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNu88F2097205
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 02:11:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=J9w/h+F/VOGZawA49iQZx7jC
	S2EHxXlcr6htLw+1cNo=; b=QRbwp52g6Q6V7rmKapBK6/V3M6hTz8ONCPYj8kP6
	1Pm4ITlqhURpEgrxRljWDq8jvUwy6PneuqJTZW1XqGBKeaSqfmLf3JSQETmi+eDI
	WbkEVvA1vMLcL/QlmMyi8KcJtZYtjyNolPr15k6L3AYFo/xzA4fukVaMFTiZ1e/E
	jF9vNs5l1d+dVmsv3PNCZlG08JXKa4vWb+2TroSYFhpt6qRZT74/98Ny+h63G5Cv
	ja9gekq/rZZuO839RNgz6gmcC3tc3r+pcN9YPYwd8Yx3XN0uLbnPnUW/FH/H3NLn
	Q4k3kPoQGqSA87upr/SADYlGt/cYL9EEPznSADJ6qIRCGw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunujyg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 02:11:03 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so1984264eec.0
        for <imx@lists.linux.dev>; Thu, 17 Dec 2026 18:11:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797559862; x=1798164662; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J9w/h+F/VOGZawA49iQZx7jCS2EHxXlcr6htLw+1cNo=;
        b=IkSF7ATPnFmCINsQX4TNqy6yH/PYhLtfOe7U1TBEyFuQK7MJwDZzhWTviPJNwjpGAb
         baDYEScNlUPBB4jRz1ohJf+6JLc63NWFW4BAeJ+lfOcx8PcWfk/OaoydBIQNMnO60/+e
         eVKfkOb7B8feQUKYW2JslSByinXahNtl6Y029a+3lx7Ft6WfX3Zkz/oq42RGcxPPyR8V
         a7V9qDrLxGAlCvXQV77u14Rx4kgO6gUAUvaLPsyJMDWPCdX5IXEdTDTIzeV3DI6JXU+Z
         rsIIDl+eo3osUp4MTEcRLRbRy4T3SdHjsXcV56s+/jOB6CGo5v3CL1k2Wh4FYls48KmX
         hqFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559862; x=1798164662;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J9w/h+F/VOGZawA49iQZx7jCS2EHxXlcr6htLw+1cNo=;
        b=ommRE4vE3DStDVjjdCPoRDbbBUWkJBvvZYRsKhPlJ8sjA2kcYcD2/V92GgY6xjK8Bw
         1ELoolIec1HhEGxk+t/OovX//Jtw7gVEXwXxYDhMJojyitAXngGVjx6T2x+v15jBlEfa
         fwVy29+VnDI6iTHC5Ebth5pcRzqQsZvmP6LY8CUwKWSB9iTiFYioDhaqCIIxN9ZK7GvZ
         1CS4tcUgT+nWoavI8o6VOo3oUScGKK/dew8ipLzm5Qbqz9sX7eGYurLcPHNoWCkO0Kc5
         9Exa6OvkrdUBOmRwGu3nqaJpe3Zu7CpOvORt22y/I85X5uivbPy9JZZH5qpMq1Iy6bDj
         lqkw==
X-Forwarded-Encrypted: i=1; AL+hErE/N1uOQzVZAFMQFKy4o0uts++0PtWLsLGXPf/hWY9iA6LBPRvzOICHrAodwXzNzvZZ+W8=@lists.linux.dev
X-Gm-Message-State: AB4q+uE29kyQ+b5WaYx0DYJpWB/wT3Qc9BEO/iIUhRfr2C+DKSBnnirv
	ArvpsqWVwd1U+Kli/Y+g4GLdrHN5/lGLWVfoPjx7UuwA7ghDBaKgak52XLNXBr8MjXZvLFuPOtS
	Ohk0E8KReWTxx2JVgJOh69YLXqS0tbrddOn84DEFPapVImfRhEkKqZTv+A4Z2luFuew==
X-Gm-Gg: AZFdTZd9ZGYx8U6tcQtZVpunUDo5A9netXTbM8D57J+RnJv8Z4Jkc7+K0lvOU25jc5w
	1VVxda2/Hp3yFJxxIyfYPkrNBl7SVrXwad5HLpIwuaHVw3Ff/RIQgqkYwwha6nIzJ6rigOFWkrE
	+zruF3pOiaLRV6tmCyKCxHqSGQRelfhah1HsjZY2XGi2EiYXDZrxLC1bw5P3Io/5KtDLf15vKZW
	391iNnzqs0GnstWPswyBM4vlGdqC5MSq0aF0p1qRZihoBkOX1nZ8/yRHoEfQh2FffihrBnbs5p6
	0/KvZ31bsLs0c+lt5Vr6A2+6b/ai3eSJPhnflv2/XMInrkTILNWqEeenx0qcYKlnU+GqRe4ciJK
	dJrXPNRlso27LdLMu9ZnpumVsbCSnmLllob7CAJf+UnovdS0sEdA/zWhi/Mz7FOFkiqLkC2o139
	0XWr1Eb68CSobf9+Hlg+79nEba2GVEhjlj
X-Received: by 2002:a05:7300:f60b:b0:389:f672:a6af with SMTP id 5a478bee46e88-38a726a8166mr4532197eec.25.1797559862244;
        Thu, 17 Dec 2026 18:11:02 -0800 (PST)
X-Received: by 2002:a05:7300:f60b:b0:389:f672:a6af with SMTP id 5a478bee46e88-38a726a8166mr4532170eec.25.1797559861665;
        Thu, 17 Dec 2026 18:11:01 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5e9da03bsm14722764eec.3.2026.12.17.18.10.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 18:11:01 -0800 (PST)
Date: Thu, 17 Dec 2026 18:10:58 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: Xu Yang <xu.yang_2@oss.nxp.com>
Cc: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org, Frank.Li@nxp.com,
        s.hauer@pengutronix.de, kernel@pengutronix.de, festevam@gmail.com,
        linux-usb@vger.kernel.org, imx@lists.linux.dev,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        jun.li@nxp.com, advaitd@mechasystems.com
Subject: Re: [PATCH v3] usb: dwc3: wait for the port to leave RxDetect before
 xHCI reset
Message-ID: <aySWMp653s5Pm9Kh@hu-petche-lv.qualcomm.com>
References: <20261216095703.1215657-1-xu.yang_2@oss.nxp.com>
 <ayOIvMlXvHi7H371@hu-petche-lv.qualcomm.com>
 <5ttyqb7m7d4d6k5dlqodyyfyyfc5wf2xxa6obz3656ctjqajgp@kmojzuiojitr>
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
In-Reply-To: <5ttyqb7m7d4d6k5dlqodyyfyyfc5wf2xxa6obz3656ctjqajgp@kmojzuiojitr>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAwOCBTYWx0ZWRfX7pH8D99Z1pf1
 6EptG5vIb3VV32ybwT9y3HinnqNrtUC0zTi8ReJVbb6Gae7u+kYe8uRDmptYNPZxiEpFrKjfEGk
 vDDH6TAEfUK8oaC6cgFJgG9B3d7iZIw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAwOCBTYWx0ZWRfX2qZPGm+TY4EM
 ue9QeIqT0wmb7IdPnX2sGKZWdReoD2/jqyQiqf9E1CYtFmPYxPaopZjdRUFpU8TmzYoxHg2uY+k
 DCs4nIm1xEEVGfQlKv1/F5YywJGvu8u4kI1bpc7lYTizwBz9NMq9eqHIksnDh/pqIe18vS6xNTl
 fR++kmLx/g1j6fmd18n4FoXxWxP0nv075MpTyaV3UV9XkQlQW6CvyJ8VYHzWT81AZrpfnCsgNUb
 ISwJyXeBONTRuAZ2LalOymhU8W8feic7pqsGY8hxrozfDSP2ueJI6VCrJHgycnKk6EVVSYGYrFN
 BY8cge92fcLt3ruz29ADHDusE7LmxDgTbTp7wcILXHA3a9Un8PvrTs/j6HE4MaiKhmxiJwcfSSt
 45vMKP4Ltsr85teGYo+v4bmn89OXYbYxuA+/sVYJJSlsICn0aEijHkc+POPX/vo02x/C+n+x3i3
 F1P2uNKG1jBtrpO1KmA==
X-Proofpoint-GUID: -xOkU2O8Yf5ww5uoHCU-YsS3fhYPeB9Q
X-Proofpoint-ORIG-GUID: -xOkU2O8Yf5ww5uoHCU-YsS3fhYPeB9Q
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b249637 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=hEdfcAjkDTFuX0a5:21 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=8AirrxEcAAAA:8 a=6lb1Hac2r3ysAUP6TZ4A:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180008

On 26-12-17 19:18:33, Xu Yang wrote:
> Hi Peter,
> 
> On Wed, Dec 16, 2026 at 11:01:16PM -0800, Peter Chen wrote:
> > On 26-12-16 17:57:03, Xu Yang wrote:
> > > From: Xu Yang <xu.yang_2@nxp.com>
> > > 
> > > When the host controller loses power during system suspend, the port
> > > state is not retained. After power is restored, the port starts in the
> > > Disconnected (RxDetect) state instead of its previous Enabled (U3)
> > > state.
> > > 
> > > After the controller is switched back to host mode, testing on an i.MX8/9
> > > SoC shows that it takes about 2 ms for the port to leave RxDetect and
> > > enter Polling.
> > 
> > It may depends on controller's status. I think the state machine is at
> > Polling after it has run (RUN_STOP = 1) and there is a USB3 device on
> > the port.
> 
> After restoring PRTCAPDIR to host mode, I observed that the port remained
> in the Disconnected (RxDetect) state instead of transitioning to Polling
> within 2 ms, even though HCRST and RUN_STOP had been set to 1.

It is strange that the xHCI register bits HCRST & RUN_STOP are 1 without
software intervention, especially it is from power loss. I dumped the
related registers at qcom platform for power loss situation:

[before fsleep] USBCMD=0x00000004 HCRST=0 RUN_STOP=0 USBSTS=0x00000011 HCH=1 CNR=0

> 
> I confirmed with Synopsys support that this approximately 2 ms delay is
> caused by negotiation between the USB controller and PHY, potentially
> involving power and clock initialization.
> 
> If HCRST and RUN_STOP are set to 1 during this period, the USB3 device
> will not exit the suspended state because it expects either a GoToU0 or
> a Warm Reset.

I suspect imx8/imx9's controller and phy's power are not really lost,
otherwise the link should be at disconnection state during system suspend.

> > 
> > It makes all vendor's dwc3 controllers wait 2ms after power loss, and the xhci_resume()
> > will do full reset later, the reason for waiting port status to leave from
> > RxDetect may not convince me. Thinh, what's your opinion?
> 
> Yes, it will apply to all. The issue is timing-dependent and not always reproducible
> due to the relatively short ~2 ms window. It is easily reproducible on i.MX8MP, but
> on i.MX95, I can only reproduce it by deliberately adjusting the timing.
> 
> Based on my discussion with Synopsys support, it seems that the same behavior applies
> to other DWC3 controllers. However, I'm fine with limiting the change to i.MX SoCs if
> needed.
> 

Like above, I still suspect it is i.mx USB specific power state requires
this timing, besides, if there is no device on the port, you may not need
this delay.

-- 

Thanks,
Peter Chen
