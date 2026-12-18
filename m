Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616178;
	b=gkwBxgBPsPzUSUf/bY9E1o+ukhzTVg9G+wWivuOdj4snVyOw2T53CyzC7YmUtO525+CV
	 A/2ZN9s4KNOTrnY4IZicXfYFmNn8vZzaBWdTneVc6AgEhvFIQ1ype+jlURPqfKUDlIHnQ
	 Ns7cPTUf+3UACojwfr2kScVrJvnsqTXZneDsr7flE4gcZfcGPUr+TieyXcbYfjtcmymST
	 xXHpnKAnxGeErGwvhp1Gmdvl9XYF5b3UhwIGEtaTRKGdCtc8HueKLxUiYqSRUxQL4tsaZ
	 ggPJ4AfarGjiJ0la1v/edmS0zwl/olNnYF3NRSSXyfgQ7y+4sexbaWSTIfWlhBqo8eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616178;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
	b=NJyObkG/zPZv1uDY+UEMkcyW7SenBSbl+5zbYs3daMk4ehMvHa604Td9VVGYaR1TQ5Ey
	 CkEWTWuuIY27JzaxfLaFIddpdQWWxp3Em6pg8yeWDpaAuyxLJLJV5xDytzi+gPRi/B7Na
	 5mBb1LKjrvrXKPne6JZib3SQizT6wSidhJWbmwkVAm7jruyYqU/Y2hAFPEcXzO7RyqMKn
	 ZNEM3/jWJFKooaRZN26XbpqZQpUPFM9349vYz1rQxSKPNGMyOjv77oYGn8bfOyEJ3n2rT
	 DsV8GOWGiKMTrueAofZlZ6u8aHCO62PZz5XxPKVtYSJpaZjY+H7fNW1qCMrZOg2NWOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLAxnLJO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TYCXuc9k;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C552606A33D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 17:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C552606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLAxnLJO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TYCXuc9k
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFu7UI4041475
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 17:49:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=; b=HLAxnLJOGM8TuE2l
	DGJzrtg1KV5RjtdP+XEdRLIGjH2bjc8gBuczODLymRTe9vLYxiWuHCwmSk7G8fLn
	J2WPVwomUb66exRAfNtfosEYnd0+niyGCEcCrM26TQ/AYgZUP9R53iOze58wBPQK
	+LRdQSnf7mnYNWDTGRI9eSYcCBcupe2mnbzzudMOdN2dtT8noomIU2odDVDiUPFM
	HtGKsy7FrqNklE1N3u1FX2HfZVYD0H37xTU00BOIbIpLKUwIj1Fr+ErP/SdOjp0y
	SNCVOfVFwAid9UbkZd6CDIRGg0rrJENCyZ8XDz27CCnxhPPe4RSF5XlqnQb3qKp5
	I/NwdQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbaqb2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 17:49:37 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so2602083eec.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797616176; x=1798220976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
        b=TYCXuc9kfYC46JlXtJwWUxqJBAQmWthzIAXYVFQUQ3R/1+mACvoxm15QSEXFx5RGW6
         qgsAVPNSVldm3PUwn5SKG9AKevTvXSASuEl4TP5xkKDSIluNU52o472cy2r0csjTY/Zb
         wyvejg2JhFJpydxkYDfhyqtiYOyPCUuLriDkSYs6qFxCPEf1UGUPq6iqDAnqRQGsSS9T
         3sexFP6aO+t+4WdRAnBExTYOap7H3zI84vUEYD6J/TLpR/bLx4ZUxXcwoAgigyUWhJ/7
         SJSL4IEBjszMu0WgyUArAfc1rIOJarefr1a+TwFBv602yRy8jbvahGfB4qkZ1WRFRqjm
         v/4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616176; x=1798220976;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
        b=b5bkJyGIw6zXB2yQYsdBiRWX86Apf/MfYEmbDbWUy9zh3M90lWmSQJNcg+AdgK6UFh
         jT/j77OykkkZ8iV3gW44m3bvjO4LM/ZLaUkAAcD94PiYXEIY4JVCN4/eUEanq2lGRTV5
         1TnjoMintCxzheWO42XgRyND+gx4lg5ZPR71zBBhSbK1RPe0ujEnPkxrvFaf3XA04x6d
         9HNqcvao7Z6E+vAAmKcVyJzmjWvhFGEF0bdKaj/Wr94kZNqfJWFFXD/VSxG6YxczKtRi
         i1xLFQniRjpCii/ayyHbigRDRh3Ro38Cm0kmgaQcCsBmwa+xTtK1t/rEokUrJvjn3Rg4
         Qq2w==
X-Forwarded-Encrypted: i=1; AL+hErEJl/oW8EM8IS63Wigne3540FKX9B9Bkoo6PUAkQMpnNhGXczDbGiGClTi4xQwlMrKhdQM/9Us=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4GjImIbuNgkFGXSxtikdnV+nzWtzOs5k00H4YcYHJRMo47uFZ
	avR7ouYXjiVImDFGjaZR7aiPDtYtikl8fOdoo3LmWNJDfyTNOg0Pf0W0NPOtwXFDgYM45zV1OWY
	GguEaJU9oDXKmRdJOvTh52tuiAHWh0358Shs91nEKNu6qk7Q36NRKfBvHebU=
X-Gm-Gg: AZFdTZf2kgFGNnCo9m5hNwIheMh9NHZS8zpusLLzmWnRu9QuYTH1fzO2THVrCUOPu1K
	MNq4cWePvPUaAO4ivGG7/dtTpXh6MPv8mIBkl7fR1DpVTfGpRJssghM7QCSz5PciFJfL0fp751o
	sB+OulUqxRbZittxtqMXE5zgPWYJdYgl9ajdI8LG42B3ZdzOT/OC6e0+cmHCE2vT2yYBgvVWRQI
	t97JdxwbpBNdBC+vFcKOF0TnVqZq+V9Og5n0eUbliHcRhj7u8vU/tqIjAtbLZGeT3K5EREktKI5
	ghBdC2JBfnnBGVq0ZAyjK22ziPUpXnB+hnQK+ATeQO2dBUKlYk4xAjBrnJXV0xP/soFKkVUZGD4
	MPXSwX9SQlktrN994fh38BKSyx0KWv/GY8emlaw9eGkl8PvDPWS9QA0Mk6DXInGO1BLidyNkai4
	9mX8oriPXrme3SpHumLxZiRcT9BsbYgoh00g==
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38a72650d55mr8010648eec.28.1797616175930;
        Fri, 18 Dec 2026 09:49:35 -0800 (PST)
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38a72650d55mr8010598eec.28.1797616175314;
        Fri, 18 Dec 2026 09:49:35 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm33340719eec.10.2026.12.18.09.49.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 09:49:34 -0800 (PST)
Message-ID: <1f462fa9-4afa-4279-a9ed-3fbcfc1fe54f@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:49:32 -0700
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
Subject: Re: [PATCH v4 3/7] PCI: Pass state restoration result to reset_done()
 callbacks
To: Richard Cheng <icheng@nvidia.com>, bhelgaas@google.com, dave@stgolabs.net,
        jic23@kernel.org, dave.jiang@intel.com, alison.schofield@intel.com,
        vishal.l.verma@intel.com, djbw@kernel.org,
        karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
        ogabbay@kernel.org, yangxingui@huawei.com,
        James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: iweiny@kernel.org, ming.li@zohomail.com, carl.vanderlip@oss.qualcomm.com,
        linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-cxl@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-crypto@vger.kernel.org, qat-linux@intel.com,
        dmaengine@vger.kernel.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
        linux-wireless@vger.kernel.org, linux-nvme@lists.infradead.org,
        linux-scsi@vger.kernel.org, linux-staging@lists.linux.dev,
        kvm@vger.kernel.org, virtualization@lists.linux.dev,
        intel-xe@lists.freedesktop.org, newtonl@nvidia.com,
        kristinc@nvidia.com, kaihengf@nvidia.com, kobak@nvidia.com
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-4-icheng@nvidia.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261217091617.24097-4-icheng@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: dLEeAonIhGiUXUzP9llLz6Q3vaYDN7T-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX4+/sarXxpY+A
 LaHmSICN1CpzrmrjbNjLRFWQ/X9a6/e4oXVPoITihaHPG/AGrQzu46lxOCGmSBd303fKDM/Ankr
 olkZPIEJz9zLZ6FBhKgkbRUKF7m6jaI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX4DoWaW/eh607
 JvCvYyB6BqCU+MwZfMnsQU9nXWGzZh+9gCPxYl1O5gVNR0KUeIRBvHgd9rLIKTqaPxBJJtwYNFE
 AkAWbfCffdX1L+cjHRUT2nD3cIxaagFTa1WBK7lOCcJpO6RgKk/HNT+HrdGywXRyFv8DrN1gml3
 xxUowLax1RMTeu7lkZ7N9tSsmxs5U8Rdzix6yfFtOK/LGAmu4+bpK44ihK9DeCcnAB8lqHTJcek
 fzLrTdns9/Hq5J2fq9RXpgQhY3LVnz16aGiyUPdLT1jBM2eVBtl1TO9JWxHBB2W6gOrv4kuZCMD
 QwUdxdlbjit5od2MHeGuaxJApb0WAHTfkwM2EBXMNSR60N8pEeDyPLdxYxitnrJKdl9m2WlSdJk
 suCKkdkZBup2kZNEiVcuNLGRh/J1NRXC/+x7Lo3kdfj5a3l82U9RcWCK1c7PShpmNjvnvSMjIog
 OqZ8OD9RkNSTXFNAJRg==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b257231 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=Gq4w8IQdo50gm2Gex1QA:9 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: dLEeAonIhGiUXUzP9llLz6Q3vaYDN7T-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180070

On 12/17/2026 2:16 AM, Richard Cheng wrote:
> diff --git a/include/linux/pci.h b/include/linux/pci.h
> index f4c86ac3dcfa..782e776fcc89 100644
> --- a/include/linux/pci.h
> +++ b/include/linux/pci.h
> @@ -964,7 +964,7 @@ struct pci_error_handlers {
>   
>   	/* PCI function reset prepare or completed */
>   	void (*reset_prepare)(struct pci_dev *dev);
> -	void (*reset_done)(struct pci_dev *dev);
> +	void (*reset_done)(struct pci_dev *dev, int restore_status);

This needs documentation.  As a consumer of this API in a driver, it is 
unclear to me what restore_status is supposed to be.  What values are 
valid?  What should I do with those values?

The error_detected API has an enum for the parameter, and the enum 
values are described.

 From the changes to qaic, it kind of looks like maybe restore_status is 
a bool, but you've defined it as an int.

Not only should the documentation be here, in code, but I think 
corresponding updates to pci-error-recovery in Documentation are also 
warranted.

I don't think I can properly evaluate the changes you've proposed to the 
driver I maintain without additional information.

-Jeff


