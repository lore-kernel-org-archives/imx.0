Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568649;
	b=42xY3eDC7sEE27RKZocY4IeX8ITLfL7z6wMftW9xLkLnq1+1IEHtLQ0M+b8cwEeZ1a7x
	 VYUqp2QsTf7QEjegU45Vg1Ny6S8JCp2q2uNhsEe+FlrtuT3l6KAi/Xm2YzM9g3D+b7rNV
	 wbt3+Wzs+rVDdb+YJOU/K389b6W5rAl5CK97MWi2dcBR8GFuT4WUvGnVtDRHK0dfip2VT
	 j0qczfKj7U/6/5OXXHW6Ab+NHW0Qoa+yKij/Oji24vK785HZ5PGkVIwN8ZzGPDk2RYblH
	 bpFPrPG5KmunHvrwZ9+pj/oPfXQJlJfC+e2w3G0mgo4hJkhY+SoyQgorveTEQYuB/kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568649;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=I1Ii3NOSM8+h09Xf9yO4WRPiUwYMEghKNP+Q5ec1B+s=;
	b=r2nMIjDsStNcb5l1dMEGm38d1SDCmt/PhH8MZYHwQYMC64IfHnKmzCpAgxTruK9GOyUx
	 ACTNl7O+/C4eUzK2JLfHmvPzUCNqdc3m6M6I9SMFjFOZlM4nCa0rDKwer/CQhU/3xrW5n
	 pGyYFLMGNgUFKs/L9x7IgTuuzzCfFCODmJPfomAmHWZ34hX+vYZtYyMnn+wPTMcz+5CVG
	 LgJnq039yJs2CkU0UvdzPS4B7HukSO1lQmZL0FCGW+e0t8VhXmOGPZOYzuPDONquScuD3
	 669kECUqMsE6TCKnMF3iNAHTIgEV4pIt67Lywb0uYbt8OwZoqJD95Ny8NKCVpIgSuvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j5lMs8VD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jNERsSaW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B643606A32C
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 04:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B643606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j5lMs8VD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jNERsSaW
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3b69c391926
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 04:37:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=I1Ii3NOSM8+h09Xf9yO4WRPi
	UwYMEghKNP+Q5ec1B+s=; b=j5lMs8VD4WZ6RvWupoGu4WWMZlNSRjxQfULAZ/ab
	1auf73efclXUNIqHIQKBSD9a5rgKWw/Uzpx1uUm6IhmEL//61GqaU3MPs/GuWt8s
	T/8eN32E0/n+8z+qh0QFXleiaHbAi3eGvUqfGLS7BhMBz9pw5hTwkvGZcWl+w8Dl
	eNa2fX6fdOpBxUBip8aEhKQU+JYxefQIIM9nn69ECF0CbuHwpGT6QdF9S4J/j0YF
	2dQujNfma2Wcnxr9KFA+TTbKa9gH0fvHdoikEjsDk9MwargbwSpuRTWYYejwk1TF
	rG/Fqg+zuAcaQaIkCiBo0c9ERInbxwU7/8aNxkVAhzijAg==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hsrr1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 04:37:27 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5fdc87a66so3638635c88.1
        for <imx@lists.linux.dev>; Thu, 17 Dec 2026 20:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797568647; x=1798173447; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I1Ii3NOSM8+h09Xf9yO4WRPiUwYMEghKNP+Q5ec1B+s=;
        b=jNERsSaWqyjJ3wpvyCiLMujZ/uoeqnWNU6ykbBnqB1NBpOAyNcEtYmO4GMjMBES3M5
         Cq+HDspdGA6Fb+GF0aqba2U3qA85JilaNAY3GSLRFWZMnCVnqhKL4bFsYLhk/ciY5p3J
         aNv0ZIwT+D4SGUm98CSu9sEGjIezp9FpUWK6lAXdpqk4/lh+kPAzn3ofpl5lEm2MNPPY
         7faS45U05rfOlb8NRpF/KglOfQ9kclTMBWxRhdKf2U6fmqSzok33raX8A6ulFmhEKwH4
         2HlbZmf5ClHMYjEt0loVQyxwn0abEnREeeqWq92QmZlWUbFk2GMh62hct+il8fLPyeda
         vhqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568647; x=1798173447;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I1Ii3NOSM8+h09Xf9yO4WRPiUwYMEghKNP+Q5ec1B+s=;
        b=ihO1RE72HoONGSwKW5ucxHZ/G0dGp2WlmzfXRU4DeQra+M9tL39z6ts9m678Jm1j/M
         bxOHIXkd/xdRN39bu58woZ2Q5otoIEGsbk2c6D2CE33VAdnONd1VUt4Z5QYzfaGaecte
         VCNYBkr0uViSTCzAX4T8UYnZgdIo10Y4ZrqAeK6lsp37cPWLyd3AAXfShopCUjcKzCWC
         Jdg7LOI4U7EoZ/q27t0TsuWe2rm9bgtIz3xin9PImcYlRuwi6LAqErFfqVCmjUKghdbP
         JnqaOBT5337oD9zusYT3n2UU/dilTmlKca+LMaNYwnfSzw8cG+u72FEbdwZI5YZOGNsc
         XKRg==
X-Forwarded-Encrypted: i=1; AL+hErH5NoH+2dkxSNMhjB1oFytIRHOT1MreSR5m9Hd6cqPOAqeoLwXnW4G+TOo4URqeXDT38lo=@lists.linux.dev
X-Gm-Message-State: AB4q+uEWxC7uvmJFPB8k8IV1crWm4FjoAh8u0eUP4oVP4F5cxxbipiH9
	7/x+fy3i+ZeM2aXmB8xjoEBoBCgRR8ruX/fCTwKRMaYG9p1hxVRcCUdAqS11hSWJiftclv18Qj2
	G7glYbwbvDL5qncEA0Q5UwLZFslIJrg1h1p7W72sHPxV02ExSZDbvye0=
X-Gm-Gg: AZFdTZeDDWqVdUO44DYFy1YTmRkKfl4TvZDOx9fIfHNx0PJNx3AhmT/z7pK057E5mmP
	aLjyJmzIgi9V+h2LBGhmDelbKq1jvAGVLjx4xZCb8UWBV2fbzBh/0YQbQMUA00tLR5R32bGInYa
	ENQXYa4gd/3bnqeJyufYL/BzyqLC8R/wBcWvDJKY152EOgS/45T6WY0CPM5QlloyY0VCw4u/FwA
	rmY4zeAOrrhnSCFwwTqsa5wEP7QHa1VDU9juga8JmEZqGRoLJsqeFSvsh4A1Du/4pUkNzrELwtz
	+Uik8cRPSovVPP3CRUHcfa59Hu8GTZNh5dhYjT2A0tEj5fIg/3ClVJWPSDzf3uGi0jySKN6PJRW
	ghLZINgH39sr2j3gfnNWOT8NyrmGoBKPGdD+PisCl0yH9bfwFwoyhHtALouLsVvr5afmjtxQuPU
	O/7z3BBI24B0v08kA5Nxhj2fTN7CAApa/INA==
X-Received: by 2002:a05:701a:cc10:10b0:1b5:e9d:c641 with SMTP id a92af1059eb24-1bc0acc7da0mr4052109c88.18.1797568647022;
        Thu, 17 Dec 2026 20:37:27 -0800 (PST)
X-Received: by 2002:a05:701a:cc10:10b0:1b5:e9d:c641 with SMTP id a92af1059eb24-1bc0acc7da0mr4052081c88.18.1797568646440;
        Thu, 17 Dec 2026 20:37:26 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a92e5sm22728817c88.8.2026.12.17.20.37.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:37:25 -0800 (PST)
Date: Thu, 17 Dec 2026 20:37:24 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: Xu Yang <xu.yang_2@oss.nxp.com>,
        "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
        "Frank.Li@nxp.com" <Frank.Li@nxp.com>,
        "s.hauer@pengutronix.de" <s.hauer@pengutronix.de>,
        "kernel@pengutronix.de" <kernel@pengutronix.de>,
        "festevam@gmail.com" <festevam@gmail.com>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "imx@lists.linux.dev" <imx@lists.linux.dev>,
        "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "jun.li@nxp.com" <jun.li@nxp.com>,
        "advaitd@mechasystems.com" <advaitd@mechasystems.com>
Subject: Re: [PATCH v3] usb: dwc3: wait for the port to leave RxDetect before
 xHCI reset
Message-ID: <ayS4hLRyk2pFNQ-s@hu-petche-lv.qualcomm.com>
References: <20261216095703.1215657-1-xu.yang_2@oss.nxp.com>
 <ayOIvMlXvHi7H371@hu-petche-lv.qualcomm.com>
 <5ttyqb7m7d4d6k5dlqodyyfyyfc5wf2xxa6obz3656ctjqajgp@kmojzuiojitr>
 <aySWMp653s5Pm9Kh@hu-petche-lv.qualcomm.com>
 <aySaHgoSU8lkr-cz@vbox>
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
In-Reply-To: <aySaHgoSU8lkr-cz@vbox>
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b24b887 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=hEdfcAjkDTFuX0a5:21 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=DGreIBxERxXxc4WBkqMA:9 a=CjuIK1q_8ugA:10 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-ORIG-GUID: Z9pqLfqsW97ncVoTR39SMU73WofO3X3S
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxOCBTYWx0ZWRfX7P4Yycs0exTm
 pWo1cFXt6PCauUKL3yh8L26lN6CNcDnmR7s1F6ppEAkVM/6FVbkx0AG8yOpbzAjCbvhdWewmQyo
 t2frie9AdZk+akzQDGT+No+9lsi1BlAvLRJ/+TRqk8dCch5IqwN83GANRjl02kUkET94fUXf25E
 9laSth8dtmiQUuV3FVCGBLxLcu68S2kjrSujs4H2fFvGBPvjgVIgyll/O9my06nAvYbk2a3qLjj
 L4CdaCfg+PeBUfEjT6Gt4zBUS0nP5lTphisCJcW7YQxzxtJ6DHcV2nJbm6sFZmOYd5vYudzHA5+
 0soTB4ZBvL43EgB+S8Tm9EiPxWlB3s4ulopW+ayRNUhpMcKRK++6jmW+PFW3OsM7cwTwjhwLteX
 RMcUvWQxDJcXbecRa/poqUvXISK3cldQ+zN7o7t8AuvgBssJA/Ojfv7mzCmEc9TEnloZ+heJKrv
 pq7t/KPhZg5HIsjI9/w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxOCBTYWx0ZWRfX8NgYi8QIuXDf
 STZLqdb/73xcQrhQX06b4wESfUPY27IuX47dC01JTiP7UMkhPYUY94UQN4SE/FtUdb4GVof3hsG
 SEjqEN3qPNSuhtoisTxztkRB16ZUef0=
X-Proofpoint-GUID: Z9pqLfqsW97ncVoTR39SMU73WofO3X3S
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180018

On 26-12-18 02:37:57, Thinh Nguyen wrote:
> > > 
> > > After restoring PRTCAPDIR to host mode, I observed that the port remained
> > > in the Disconnected (RxDetect) state instead of transitioning to Polling
> > > within 2 ms, even though HCRST and RUN_STOP had been set to 1.
> > 
> > It is strange that the xHCI register bits HCRST & RUN_STOP are 1 without
> > software intervention, especially it is from power loss. I dumped the
> > related registers at qcom platform for power loss situation:
> > 
> > [before fsleep] USBCMD=0x00000004 HCRST=0 RUN_STOP=0 USBSTS=0x00000011 HCH=1 CNR=0
> 
> The xhci_resume() sets them. The problem is that it does so while the
> port is still in RxDetect.

Yang, after you add 2ms delay, when you see the PLS changes to polling?
Just after 2ms delay before xhci_resume() or after set RUN_STOP=1 at xhci_resume()?
I had thought before xhci_resume is called, so was I wrong?

> > > If HCRST and RUN_STOP are set to 1 during this period, the USB3 device
> > > will not exit the suspended state because it expects either a GoToU0 or
> > > a Warm Reset.
> > 
> > I suspect imx8/imx9's controller and phy's power are not really lost,
> > otherwise the link should be at disconnection state during system suspend.
> 
> The device stays powered by vbus and remains in U3 either way. If HCRST
> lands while the host port is still in RxDetect, no Warm Reset is issued,
> so the device stays stuck.
> 

If both of controller and phy are powered off, who powers rx/tx, how could link
is at U3?

> > > Yes, it will apply to all. The issue is timing-dependent and not always reproducible
> > > due to the relatively short ~2 ms window. It is easily reproducible on i.MX8MP, but
> > > on i.MX95, I can only reproduce it by deliberately adjusting the timing.
> > > 
> > > Based on my discussion with Synopsys support, it seems that the same behavior applies
> > > to other DWC3 controllers. However, I'm fine with limiting the change to i.MX SoCs if
> > > needed.
> > > 
> 
> I don't think the window is platform specific. After a reset, the
> controller only starts Rx detection once the phy clock is stable. That
> time depends on the phy, so other platforms may just not hit it.
> 

Do we need such delay at initialization?

> > 
> > Like above, I still suspect it is i.mx USB specific power state requires
> > this timing, besides, if there is no device on the port, you may not need
> > this delay.
> 
> We can't know whether a device is attached until Rx detection has run.
> 
> I'm fine with keeping this generic. But we should move the delay to
> dwc3_resume_common() right after PRTCAPDIR is restored to host, since
> that's where the window starts. Also skip it if there's no usb3 port.

If the delay is for waiting PHY stable, we may need it after PHY is active,
after below code at dwc3_resume_common().

		/* Restore GUSB2PHYCFG bits that were modified in suspend */
		for (i = 0; i < dwc->num_usb2_ports; i++) {
			reg = dwc3_readl(dwc, DWC3_GUSB2PHYCFG(i));
			if (dwc->dis_u2_susphy_quirk)
				reg &= ~DWC3_GUSB2PHYCFG_SUSPHY;

			if (dwc->dis_enblslpm_quirk)
				reg &= ~DWC3_GUSB2PHYCFG_ENBLSLPM;

			dwc3_writel(dwc, DWC3_GUSB2PHYCFG(i), reg);
		}

		for (i = 0; i < dwc->num_usb2_ports; i++)
			phy_pm_runtime_get_sync(dwc->usb2_generic_phy[i]);
		for (i = 0; i < dwc->num_usb3_ports; i++)
			phy_pm_runtime_get_sync(dwc->usb3_generic_phy[i]);
		break;

-- 

Thanks,
Peter Chen
