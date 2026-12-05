Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796507065;
	b=y/V5EBpXaBEJ3WR23OMFrYsZfv0QpKPxhQowke6vYfaA8ySvW3gZLBregCpAHTiByDWC
	 DdD6PqXdU53JK3/hl02iklXFaLl1ANpCpLFZHHMzWDpN3dHkrClnnG8XZb9mpaY2yWC4z
	 DHbUqgFYHIBD3gVWbDqsa5qNINhAL4H4+vOg3RtVLMDFMk3mHGgrlSUPn3Ovg5nyUK+AE
	 jfvS7j2yp0AvVgUQpGJk6PZ1W7U3jRtDiQG9AZgmBgUFYXjkuQu6aG1fKD+oIU/e5o7Al
	 AD1bUIgdDu0tSJ1EHcC5gHpY5pT/x8A/vb1gAtjWIZ4wZRCheNz3MCRVk1DYfoykBOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796507065;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4I39g3xeqZeajRIn0tYZDGMUnEX+he0tULtWI7bFRaM=;
	b=hK8cka2WkVkMYMzaxXSewaGfgJwksWvfuiY0mLmESdII9FsQaalVIGrkA+BjtLRJ8LSk
	 2y5kxUxSTSwalsV+2Uz5YKfHCu00aZTfOcN//e0S9pli5yrIQbHeo4SfDSNwGWvpFqzl/
	 sNlw/zNpKVWsfvLZV0HY6F2AFJt/eIwbWa6xf/TkHHyzVwR/tcx36g0TvXypM3qmjfnM3
	 dWkmICryhhQ0/HDxzWfsvMRdt0TUkpKc98p/Z01M9470nvTlIuTqoRMrGLvzOtfBnBWce
	 d7CXuN2tXCkfA/nRUfIujXxPlAfY5OgmzZTqC/C5b1d3TbryNii4If2XVh+WyISmehw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UQWqiU4A;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GvCqojW5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65405606A31F
	for <imx@lists.linux.dev>; Sat,  5 Dec 2026 21:44:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65405606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UQWqiU4A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GvCqojW5
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K615t3617038
	for <imx@lists.linux.dev>; Sat, 5 Dec 2026 21:44:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4I39g3xeqZeajRIn0tYZDGMUnEX+he0tULtWI7bFRaM=; b=UQWqiU4AsO65hn2M
	cIj41WMsDerZcg/le3QgLuvA6cEQd62l0eNHyTsEZ95CkTcGRp+tCXfU5Kz8hg/b
	p4M+A8HcLznyONGnOtWdyIio8/HLJKlPq0D58uiwshuqB+TXnsSeRYK5qJ85ILSp
	Xn08BEJuEhWU1F9NWfdeoKJUEepNmmVeof4WG67QOtA99WFar+WIdpGPesbDAB2U
	eVjX1s4o188Zlj9B41jc270Akpwa0YcPDOrXajXb3jomtdVjHDj6cPb1zfKJlTSd
	tbXnDGPzir4GukzsWnA0SJzFTdXhN1L5Eb3n28/kLDZ+qYKVGUOoGx4B/5uacRwk
	PQQgHg==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjh2610-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Sat, 05 Dec 2026 21:44:23 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99e0a55e4b4so341284241.0
        for <imx@lists.linux.dev>; Sat, 05 Dec 2026 13:44:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796507062; x=1797111862; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4I39g3xeqZeajRIn0tYZDGMUnEX+he0tULtWI7bFRaM=;
        b=GvCqojW5n1ZH38DGoMQOAbqeamikKm5u9pEusC33Xo7znx9H7iV5d0/RQLRDCUZsFl
         Rrwzpch+HYocIfKp+Az8C/LK6bFwQNbjqobzSDfkRYGTvqduVmIxTYXN7kLu9m57Pjip
         8PyU8vZBRU6Ip8SibxONECnt3npQfibQcQxpTcDxsbkgywbknlUwxraNeS1ynDCzdW9K
         ROJ9dOASgvsSHh0FH1mMcry50V2R5prW2W5wH5ffWrkvCETGCXpzsZt1swThKcroVJuc
         Nw4UkYvgCo4InhdtfBr01TG9Dfzqy/5Ri0A0SSTjI2fi/6Z1P63UxMdBG3Dwod4fBAgX
         Gc5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796507062; x=1797111862;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4I39g3xeqZeajRIn0tYZDGMUnEX+he0tULtWI7bFRaM=;
        b=ioLlo/lSg7cMRJVCZExPyj9YYtvPsIak8PF6wRCzpMVErt2+h5qeyIWUVTc3NCGyQX
         zw6VTxdQyul+DBVqmCXtcoJj0dW3+d8hyGnVABC/QpGwSi2pf8Hx1GNlwUIUy74zhZc1
         eDpi+wzHXZ6xiM4Qqsw4SItd0nnvgT3yWOkYwD6DstqhGY69k+lda5g3/MWFU+ARD1vO
         5XrGWGEArBiwp6kQQX4Uua1T4YVqk5Ka0gnrXTIAWdxjhSDemy9A3zbRu+fFEZ9rfJEU
         8CgeRjFKeX8gWIgEpNIxZjY+W174j/NTDz6rvs603oS99wxuJn3KQqA65z66Gyc2+l4c
         32/g==
X-Forwarded-Encrypted: i=1; AL+hErHyl754NoqKuoWjfdZDRglJVfTouXorgofcR1FBEIBT2DdDDeISSIB9KSJC4Dj25dskU24=@lists.linux.dev
X-Gm-Message-State: AB4q+uEs3wDqXIeYTmSLm7T/pRQQviQ/kiDURt9eusPPVzWCKki1J9eE
	esx30pNKmVizS4cHkSUMcIsH9bbK3XoFZoEO2j/4+2xaP+nm9cTAfGYjN3dAL9L/J6EhwvG4fXP
	sr0bi/B87M0wynQeScldIgckQth70zmR3d8wfKsIJHbMDiLvLq1H9PXw=
X-Gm-Gg: AZFdTZfuowETp5XMmAFoKz8+WoCObmYrEf50SHT8bhuVI25NbAs3JEf6DpFq9vLcsQd
	uEyZ9h7Jcc/z7zPZQnNFaIpZd55vNvY3Y128sD2yURs85Ho/1sQMd++JmV7tFOCnPe67j4g+Im0
	/67UDzu3GBxUV8ey/AMLoTPd0BLbJmSOWImjMpTlwMdwIr48Iqhvu7M4xXcnKDd3iIY9pV2tCc5
	9bmd/B6aHYhAEPtlXganWqkaYzy64UNPxpZsuYru0S8ZE+9hOcHTJja/ppO23PLcCcNnOdHWou8
	QaxVCnhETA2rwihtBq8pFLM8sZaG2SEY5cG7VTeFRfj9FClFtdqabsTi/O+jTPW7r2Lwmo2CjGH
	rWy9aQMp1aogkN0IXyRBXL9/yoSoUdrVbptrjfcZGgzV1lI0pDavGszWq13tS
X-Received: by 2002:a05:6102:3f0c:b0:7be:37d8:1567 with SMTP id ada2fe7eead31-7daec718daamr5374934137.10.1796507062335;
        Sat, 05 Dec 2026 13:44:22 -0800 (PST)
X-Received: by 2002:a05:6102:3f0c:b0:7be:37d8:1567 with SMTP id ada2fe7eead31-7daec718daamr5374919137.10.1796507061689;
        Sat, 05 Dec 2026 13:44:21 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm13469506f8f.52.2026.12.05.13.44.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:44:21 -0800 (PST)
Date: Sat, 5 Dec 2026 23:44:19 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>, linux-clk@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 07/10] clk: imx: scu: Allow untainted use of
 driver_override
Message-ID: <egthmfk33qbnlxf64dp2fr32er5jrefkuocqmadhpfpsokzxe2@yklsitjlnuyj>
References: <cover.1795171088.git.u.kleine-koenig@baylibre.com>
 <ddc76beb6482214e115d8ab205056456924c5db3.1795171088.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ddc76beb6482214e115d8ab205056456924c5db3.1795171088.git.u.kleine-koenig@baylibre.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA4NiBTYWx0ZWRfXwjQW9ACwYtoY
 x56xgL8lqxxNwp+qf6RB/GvVXC5NyDy+ag+qkO5vT9+pywsKtNcf0PGunzjphMbk3ozNEXK+6w3
 u7Z+rHTuqwk8M3OPIv+T4Wq4m02aIy8ASmKXLRybyA39ZfQhfODi7mKajI1uJ9Hx2NkTMDrgCIu
 oHRUAirjqcnseRyDGHeeVwGUzJU9GOTWDBl2J9VBm+UUtALl0sS2Rjju+XJbvUi4f5+Aopo5Yw2
 B9t7AzESL/rqxft8s2gHEK3sdSZeYQ129cDOhkx0Fzl3W9EMAIAG3Jn0u8mxZ99GH9MKWzGba2E
 oC2QJr6u9ipFK1rXgmTOeheXHM8wXCFKxmukWgeAuaBMtrXlxyN2b77IlLGVF2zK4TMNszvuStf
 miObAZSi1KTaBOEDhLt5HBy60gW+5o3Hg4lpxkmrQ3AI8rKnKkIf1elIo/PXXoaREzrWTfSieLD
 xrIiFH1C+/G6xNA000Q==
X-Authority-Analysis: v=2.4 cv=NYpzRGD4 c=1 sm=1 tr=0 ts=6b1485b7 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=IpJZQVW2AAAA:8 a=EUspDBNiAAAA:8 a=4BIntoXic0PzNE1Kr_UA:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=TOPH6uDL9cOC6tEoww4z:22 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-ORIG-GUID: YFLWHVYHr6hYtuOAr4FQ3bpeaYMQuLbn
X-Proofpoint-GUID: YFLWHVYHr6hYtuOAr4FQ3bpeaYMQuLbn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA4NiBTYWx0ZWRfX3HsIpmotBXtO
 v0PHaLj8R9vZMvAWL+JfBZFJnYc9V+AdkPwSjqblFO9bx5UMovNpmVo1R2t18LPaDiVisR60xBb
 tPBn+f2bSrX6tLO8K0M73uo5B5GXUp0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 adultscore=0 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050086

On 26-11-20 12:11:08, Uwe Kleine-König wrote:
> The driver makes use of device_set_driver_override and so should be
> allowed to match via that driver_override. Note that the .probe()
> function assumes that platform_data is set for the device to bind, so it
> can very likely allow root to oops the kernel. This is not a regression
> however.
> 
> Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
