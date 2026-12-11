Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985117;
	b=FPrc9znXxzbpRx+D9Zov105a2G3MYBWkHLJF7+ZXirVPeb/KeYFqLq9T24aT9VKRXVcP
	 uFTrsZV+EBm4tfnTweaas7OrlfquEhgF2egUxYEbZO4VYmgCVmL77GbkDTnU4EH75/Y9d
	 B0mm3Ly/rGSGI8qiem5qr1zA+eQYIGemKeeYC4jHQGNqzVPbT9LbOs6/TUc/yUz8O2Bne
	 ArbojC2JDeDZlurXc4s4Hsko0r+J0F3rZrwCqI1Em/SGCxVhzB2FbiRCWlRVN9NB6kulq
	 ZqWHrrlBeBqZqUXI6uIZeXq+Xabq8LkYuH5vt6sfNoVDYRVSaag4/fOn59Gv1lHt45g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985117;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k/qZ6w2f331snKy0HVBM5bL/l6mId00Vu1bEE9aGYvM=;
	b=aiJw0UcLWUyWn1wuamVT42ZxnWNvwTSp9LtI9laA6tSzMvA5ZGC9CPq0qhvZpyOiOBH4
	 4De6YIGBJ/PYaOOWEOTz9jrJvZfZm95yte4tXv4b4KMFgQ/GpvwsDkTzHsWRfAYS712Ze
	 8Sz2LeunDq+DkvcZFMk7RZfvw8CzSVZ9LqZtWt+jm9YjRx5Fq3Pq02OpT/fpWuFNfoYi4
	 xkaxxsuyuMydKlSpmuNDfvG12H7gg+N7Z7pal5Hp55iuyehDva/5lBcJTa9O4ujR9LTE1
	 kHTY2nT8UkLZ85YpNyJMb+HKgZg4LP1cqNVFNisiwiFarxAZAp9Kiu7ZTVB1DzFigTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BE7r+ZSg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DZpIkTqZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74893606A325
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74893606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BE7r+ZSg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DZpIkTqZ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pXIG2956628
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:31:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k/qZ6w2f331snKy0HVBM5bL/l6mId00Vu1bEE9aGYvM=; b=BE7r+ZSgfGQF/6gf
	nQ3XH0DdopR3KEDeG1BJQlh/OBuSE/ZIvhub/hCDU51+amBjsz5lSNwBBv8b/fCp
	vqlKAMYU0i/T20Ke3Q7OxHTpUVchJtv39oHr03N/Rsx/rF4QMq+lbDPWmbzE2esE
	7LRoNbdSAgfCrtmQlbXDkWLe6Qaf1xxtb27cSJIkZbAbNZknAVzKndOW+KijFok3
	NpjhwaanLjHiIv8nOp5stjLDubf8bzIT6B0bftrz8uV9OkZS6SRgL14LpV/NcNGs
	T44qC3kMnmENSET9l2i88jUEydBrUXjuxo7sP/ldbubA89VZrq+f5NlkwdJ7rhGL
	/QaS+w==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw2k4y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:31:56 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5476f5bd009so2953801cf.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 02:31:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985116; x=1797589916; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k/qZ6w2f331snKy0HVBM5bL/l6mId00Vu1bEE9aGYvM=;
        b=DZpIkTqZ1fZx19Js07W7Vrt8bWxMDS5pOAzX/0xz+f1gZKheZ/+QV6Gz1SBooSe2LA
         9DjiZ3TX4JURY2aDmF7Beg70vfOQzwoxCsUvJ32nwLYazP4xsov+MQrLc9ZY3jT+uDkJ
         HloEANXdJ4ua7I4SYLPyFDRD41J9J/GshKPHCh7O4hevMNuhrXMi9/1lJdW1bUECC2pA
         TwWNGFCC9KLRLEX7k1HoSc7XAmFbz2QhGra8cGCqoPHXDki7KKj9INpqndOIvMqj9/35
         LbKLCDaWb0CXtXgSrk+nYVsiNoCbGpCIyfIgLBIkEg2j4pvxR0C+5+J7CWNIzwSYq7aF
         onSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985116; x=1797589916;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k/qZ6w2f331snKy0HVBM5bL/l6mId00Vu1bEE9aGYvM=;
        b=OlilHS09vwfwYinJfWN1NwLyT1WDxFhJeIJs9TuKnWw1RvCYVgU2KKn4lDFiABGiNu
         fhNQfH2YIW4ID/NQlaSsP4UbH9dlXj1Nkoy86kdll3e8VyeaS44Ay+zMtoBHfZxR67EW
         khQ9xzFja6mGCEtTcg8ZR6Rzx8JUzGIQL22JWK1o6P2Mor1KLxDMB5opZWkHv2BdUCbP
         NQQ4c5RfwCafHvnKU0gNdubF82fTT864p2PjUiSsp20gOfAdY8DNYNntMCwykM4a2dkg
         jk9keyHCvyMygikAm64SAOlokiUUKOaoElJHV5l+yyVlQT6nFI/SU25dnEqd1LOwHow1
         JRpw==
X-Forwarded-Encrypted: i=1; AL+hErHw1w29x4iwhYeY0KWsGTPnobSgV6AAkM5TS7wnyuqFgcmw5jov76oK8+NljcdCvRPssA5YWMA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/O8k1wg/wnY4Ohf4+JRoji7tELrLh84DeqTQgoJxTpxquHtzVz
	lQQzoHFB2o1mXGd/RdtBMyLzk3WEczGtkFBPeKTaB70h0UIaR2Zu8QJjF3iPg7txB02lFnDyPIu
	KuyzmFl53Wyi3uotLzKdzCz0AbHqe6nCTqo0IwMF/A2KDW89PogIEsLrpMLE=
X-Gm-Gg: AZFdTZdfoVQzUWwFA3dqlro/3/OnZSBQx5FxadrRzknkdfSns+VQGmh1x6BTOiAvf3E
	/eyTsWItURe1oRf9wKKGIDcugrn9WAuvukg+Nc6cNdfp24uU6jfuDL8HG2PciBobZNepoKeSrXG
	vStZmd48HiYbidY31G56c5RJ08J/izPEu7PEDN6xe8iLLKU0qpDoJkilympy9Pqzf69BNnJfl3R
	OJuNEvF6Jo+NZs5m2mLbPrxY5Z7a2BRtd95FSpxrsqTOgdjwIqpK09fzea3kHU8HaxUC5DVMuk0
	/i6q1KmjQQ4AHpRmwOCwFhhgvfmSZJMHD/QqLmqUaPo3PynNoPfreZP4rylB2kVQT6LROviiTBv
	Y7lP/FDATqSpEGwVDe+uLbyT2hs9Ewzv64y37w0GkgaDtlgWT6QX9Ud0CsR/HLtnZrh5CwlM=
X-Received: by 2002:a05:622a:1f91:b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e9fcee4admr11950591cf.3.1796985115681;
        Fri, 11 Dec 2026 02:31:55 -0800 (PST)
X-Received: by 2002:a05:622a:1f91:b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e9fcee4admr11950101cf.3.1796985115204;
        Fri, 11 Dec 2026 02:31:55 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15fda1d28sm624404a12.13.2026.12.11.02.31.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:31:54 -0800 (PST)
Message-ID: <47579ba0-0048-4549-822d-688b9a8da106@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:31:48 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 2/7] bus: mhi: host: pci_generic: add a DT-selected
 flashless SDX55M profile
To: me@dawidwrobel.com, Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Abel Vesa <abelvesa@kernel.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Kishore Batta <kishore.batta@oss.qualcomm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Johan Hovold <johan@kernel.org>,
        Chris Lew <christopher.lew@oss.qualcomm.com>,
        Daniel J Blueman <daniel@quora.org>,
        Sergey Ryazanov
 <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>, mhi@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261211-work-sdx55m-rfc-b4-v1-0-760486466777@dawidwrobel.com>
 <20261211-work-sdx55m-rfc-b4-v1-2-760486466777@dawidwrobel.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-work-sdx55m-rfc-b4-v1-2-760486466777@dawidwrobel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX8xFquJ07gb/6
 cS+f3FQkMTCwDYGoJUKmaxq6U3hNoCHj4MxnQCYZueiZJVFOHAc+ERtJ8IKQsi4e/mVZyrlVk+0
 9ISMnSML/w57YoPYawxnGfWOWWQ/ywSKASh1xuaP8dGd8D9Ep5RavV7KmMUMhoWlVEqEs3ZZBHI
 aiUMfWUmolV40lzk3TzsQabQ6zZqL2bnXuv2yGbrEQRBMYGX5gqgjElYYSPXzudoR9RcMfEBktK
 OWzBs14S4DrGfRc4Y5HHG79bhClUXUXFzSPWkF+TlofAr43YfbCvqih8glGluZoKeIOR0Kt4cCK
 WPLLpS4O+Ffj9hvAboFJlgbAUVcsixmNwjsQ4pntlM4YqPw+N8zmASfuwIEpXKt+dN5fzIFrrxo
 9dgVFOiuQZ/m8eyCvDrm66zRH9qMvhu8ycd/Wq1IkCBhJbg8c0eUiJXiYlWjfw0rUJ/00sNIOa/
 d61MxzS9YjRn53XkRwA==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bd11c cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=br21HGidAAAA:8 a=ALsuQThUxScZ7_nNM8IA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=rq5_1Q1BYlbxkLLkNd_B:22
X-Proofpoint-ORIG-GUID: bDZsuncimGMU1Ay7UIgNAc83o5NpC1hb
X-Proofpoint-GUID: bDZsuncimGMU1Ay7UIgNAc83o5NpC1hb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfXxEc+37A3hHuT
 YEhGk5SdsTLT1dzmCkdWNpY3h4v6N7g6z6VUBggCE9pPgGYaj5w7ktCkbUbw+2S9zxfz3SZ6FHu
 3jtdg0VuxZJicyzxNvDocheMqxVyBgw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110041

On 12/11/26 2:51 AM, Dawid Wróbel via B4 Relay wrote:
> From: Dawid Wróbel <me@dawidwrobel.com>
> 
> Embedded SDX55M modems without flash of their own boot from the host:
> MHI pushes sbl1 over BHI, and SBL then requests the rest of the boot
> chain from the host over Sahara on channels 2/3. These modems report
> the same PCI IDs, including the subsystem pair 17cb:0306/17cb:010c, as
> the on-board SDX55 of the SC8280XP CRD, which boots from its own flash,
> so the PCI ID table alone cannot tell them apart.

Can we not discern them by the fact that the flashless one requests
more images then? (i.e. runtime detection, no dt flag)

Konrad
