Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796070805;
	b=L3KW+oUUIHbLpFsMKmdc9oHWEDt+af4b4TANV2A9MM8pLJReP/U4DzzfR3GOaMvJ5ZU5
	 vQ87a/S74hmsPpX4ofL4zXgC22fP9vaTJg5aLdQUZW5wxkUY3eqODdjqedvSuQWAOxvd0
	 m/jXUbeIbYRHTFIY/DkekKVnvZA5Jvv2jtgw6I71Ny9hq1Soxv043bveuiM9zA3Z1ukNJ
	 rru3ijcN48TsEXl+Tw4VQwCh4u97gUvGN1XY4eFwkDDjCzETf71kju3KS3Q9+jpWdUSUJ
	 FqSUpTy0x9GkKibHi7d27WKjP1hcfTd4l1EQ5EG+Nltmg5DtPTeXhP/ViZfxYhGFXGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070805;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nElaHhMznIlfBeFquhH7de6mzRiNPl1JSs6o8aaUC8k=;
	b=VrHy2sNqpBL4WG2IQga+cp1eyYzdbFMveRybD9yG/sklz/EQ1kb/BdQ/GXKMqv6mITzc
	 zYNdAlei+uKshJKU4H6RaPVpDwMeH6KiIadjlvdLtXm+z/3bC+2+Eg4ARLi40HHtwu4SH
	 LaEnz5nqleHab7Z85B5ngiqzNWBlndy0rt4CLlkYojwBSFSel/Ct/XvkI/P7o7dcZ0vh6
	 hBlMvm/n9c8rYYeR6rT/jlvr4HsTP3GY/XTLUZei/xup9NGJTPlppOxs6+gBBBK9Mx8aa
	 6i7hROQ2IkURjfXj5UZBDewJlA0+TEUmzGR6T+1vaWNYLkiHVpZoqm/VhHACWKN8HwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="WwBRG/x4";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dl4xYU0v;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E22606A329
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 20:33:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8E22606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WwBRG/x4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dl4xYU0v
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQZr61193338
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 20:33:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nElaHhMznIlfBeFquhH7de6mzRiNPl1JSs6o8aaUC8k=; b=WwBRG/x46EmnwKTu
	9/RP/5AT5+H+2Th8Porafpi4BFBQ88UjPSYS2PJHrmys3phkoQzRw5XvA5u/F5IO
	F+vjbxtuNjBy+YP40+r+v+rdkwptIsLdxXSF/nDMeENn2YLuAd2IpOi/nfv3K9+H
	C6l7NRyuWrmB+uO5rtOdj2pzHQFtAAN7wJxi+t4s29gpGdVqKx1ER3ano7XwBg+x
	S8Irfu6iXSuIjiuo5ZdAlg/BmQ+vpzOd58QyA6kSVz6d6tJn7kNOQKDFnu2kLX3i
	gf9w3vdAdDMxLZ70JnwODeRuFhnCwNPrMwJHhOfbwgeTkkX8Yz60fa7p4w/nvvBJ
	vWahEg==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cphs0ba-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 20:33:23 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5b37993ecso2807259c88.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 12:33:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796070803; x=1796675603; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nElaHhMznIlfBeFquhH7de6mzRiNPl1JSs6o8aaUC8k=;
        b=dl4xYU0vplwZlzFwZcS6DjijHAEfYfAZKca2d8RngHn/C0vvpFwzpN3LjxinUEH60g
         EcUHfnBcBkGmJYUu2xp5HUScs7g3Ozfvow7Zlzx8NSmYyG3UttkCY9SLXb8dOe5NM1ch
         nCuj5S1sWx450GxswWeFh5J1vg0wll8f6jRwEGFT4t8gItE2OH3RJGrG/bV0CIT/2zIf
         ejtlRb0P8SX/gZhPMo344g7CIA2ssU/Tc5oHTWN2Ew8bP1QoOf+QsT3SPfeVT/PDIOG5
         xLpswpnLHjvuU28d6KyXutnIePmtoAFIme5IPW4SyLh8tRA++aeKYX9DjO8u1g2cxf2p
         TEBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796070803; x=1796675603;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nElaHhMznIlfBeFquhH7de6mzRiNPl1JSs6o8aaUC8k=;
        b=lIT+QAT5JafTO9u8tqUvIovFJRzB7icem48GN6ziUncHJBsvOfoZTmx28qXi0Vi5hc
         y1Yy7cFLPN7/DVGaG7CwkzBH4DDr6Ep+7QQ13RU2ZLTaxFey5KG4qwinuhnIZow+eEpn
         CbT7GFSrk1b2Ab5x8ML0tjCv9Q4Igfqy0UjuTnzqSpw7xDZ5f0Y1QyfYW6yaVmZKFzrb
         DQdN76m9WwOX9H7bfvwbpYwo5JdPyC8IbApIXCivHIhPYsmiqP/ATccn1ScL3QCm6bDb
         IqSJBBMLnudQ2cJ6V/FjsR2pcTPY2dzmF1vIJ2+KgsMvrQFqX3hR3R35la468PsXVQKW
         gu+w==
X-Forwarded-Encrypted: i=1; AL+hErFrPBAPEw9A7W7mJ/v1Ihoh6EMm/nYJGNc+jqPtwRpCd6T2P0CATgivNKlAaad8JnjQgAwc26s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xzw3T1Luy80qZDwpmhW+CcohHtLMeTqTQuooA/BGj+pJIMsmg
	2PK/cD2hCkdMl5GZVXh/exJcIEOpAuYCFiDNn/pPPU7k+lPp79ptSNYpKWuEW75A8bD3rc4JUad
	wFV29Y81rtMTCDcBgSGp1qA7CxLgW7dGgsblY3Xl7ISBq36kKdylypp6+QHE=
X-Gm-Gg: AZFdTZez5mCsoeGS5MA7XjY4jRR9StNMdoGmoUMK5ir3Oruv94w10hnCDoJWcutgela
	kKB4WMqcZ695VSFok06B+fIK1Dyc7YLeneTisxJiB7T+7jo+AmCOBbBfQZyZ0NvgkuOIebbEL6L
	jr8W0RJZgyJciNJ3nrQA2CYamTvWo7Yo1V7wGW2V2S7hVIzsqWO2fRVL5YTm6HHSgrHeM068Jmz
	7NBKIow/F6WLzEYRSrZg4sQdYa8MGWOLwDBl4MdxGcZwVGsmljJJ7dlL1CCdG1AqAA/9eQc+Rci
	fkw6s4QeH47xMFcKqu5EDZKaI1X1wKBngy5WWUshWZY08I+CZ/jnEUsWyaAzpjzKPZ6ZZdADxaX
	ugx/5NpH9DNQu4BZhgr+iWG/X9WefhX6wWLGTCPoghc3YnYI+CWfOOllm5Gg/y5Agjdvs9kT4MN
	ntCGpTeWVZl8H99oTol1mdTGMsphpcywaXSRdIDA==
X-Received: by 2002:a05:7022:3c07:b0:1b3:a22c:7f37 with SMTP id a92af1059eb24-1b556922d5emr28946745c88.39.1796070802267;
        Mon, 30 Nov 2026 12:33:22 -0800 (PST)
X-Received: by 2002:a05:7022:3c07:b0:1b3:a22c:7f37 with SMTP id a92af1059eb24-1b556922d5emr28946716c88.39.1796070801487;
        Mon, 30 Nov 2026 12:33:21 -0800 (PST)
Received: from [10.71.45.247] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm94034365c88.6.2026.11.30.12.33.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 12:33:21 -0800 (PST)
Message-ID: <918490e9-21cb-4ca1-88cc-f9e1507d920c@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:33:19 -0800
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
Subject: Re: [PATCH net] net: stmmac: xgmac: fix RX split header length on
 multi-descriptor frames
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
        Jose.Abreu@synopsys.com, netdev@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, lorenzo.bianconi@oss.qualcomm.com,
        hongmei.xu@oss.qualcomm.com, abhishek.chauhan@oss.qualcomm.com,
        sarosh.hasan@oss.qualcomm.com
References: <20261125192531.1940982-1-sagar.cheluvegowda@oss.qualcomm.com>
 <179572118090.3135.17761933543011019663@kernel.org>
Content-Language: en-US
From: Sagar Cheluvegowda <sagar.cheluvegowda@oss.qualcomm.com>
In-Reply-To: <179572118090.3135.17761933543011019663@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0ddd93 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=jICAXkmuo7qv66S7xwAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-GUID: 79jTFMcDaDc__dIySmkioNAiOtmXBETO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4MSBTYWx0ZWRfX2AU0FS7pz6wh
 E699pDo+M+y3G294USOBCYUVOHlM8OsTNbjL7FCc5UbuEgk5r3r/RpDQqZoloMVQUWgJVmmJWDF
 iLSFUF1OCDI8qpRY8vRKIi3mIfpkxPg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4MSBTYWx0ZWRfX0zg1CU0xRNSh
 Yjpd1nTWtryONNglYr6UC4WUVVNp3mTEMYkCBjqMwZAuV+5qMbRbjqdDvlHVc6sEE0zOCh1eq3M
 rT4x20p8AkwYIJ6sVWG53TJw3Weio5DU6NtzVzM+XmfBZ/CcOFzXFotxYM1vMTazDAKuwiolWZV
 +pyrU1bcSf38Zc9bR3k8mhZPl/PGf1Uaci+Zyw6K2+LhFKY/eFYDr6LXnF8tJGQPfq6xx94J180
 Y7HYF4b7yuvsH1MotMJGlHbzTDZc5146T0mO0lTroxEc8SN6DYeYcX+VCsn7CyWH2fGVB/twEGj
 5t4OMBc1qgjAJjI0dyHiwIaEyFFjGq3Pl68SmRX04hju4F/8WsF2H/X2RC0Wpkc2/BZCICYT5BD
 vHFHqZPZwdeZzGqwlrZULP7X7aVss/WxfCFKrWpaR36+syXfwQTmnURq+A1jjFTRBvs10dWnP7T
 JsZzeeQmBnp+HrKDE7g==
X-Proofpoint-ORIG-GUID: 79jTFMcDaDc__dIySmkioNAiOtmXBETO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300081


> [Severity: Medium]
>
> Can this trust HL for frames the MAC did not actually split?
>
> Commit 96147375d49f added the L34T gate on purpose. Its message says
> "Split Header length is only available when L34T ...". After this change,
> every FD=1/LD=0 descriptor uses RDES2.HL no matter what L34T says.
>
> Suppose the XGMAC writes a non-zero HL on the first descriptor of a
> multi-descriptor frame it did not split, and that HL is smaller than what
> buffer 1 really holds. Examples are a large non-IP frame, or a frame whose
> headers exceed HDSMS. GPSL=16368 accepts both. stmmac_rx_buf1_len() then
> returns hlen without any check:
>
>     if (priv->sph_active && hlen) {
>         priv->xstats.rx_split_hdr_pkt_n++;
>         return hlen;
>     }
>
> Later descriptors count buf1 as 0 and buf2 as dma_buf_sz, so the running
> len ends up too low. On the last descriptor, stmmac_rx_buf2_len() has a
> floor but no dma_buf_sz cap:
>
>     return plen > len ? plen - len : 0;
>
> stmmac_rx() then uses that value directly:
>
>     dma_sync_single_for_cpu(priv->device, buf->sec_addr,
>                             buf2_len, dma_dir);
>     skb_add_rx_frag(skb, skb_shinfo(skb)->nr_frags,
>                     buf->sec_page, 0, buf2_len,
>                     priv->dma_conf.dma_buf_sz);
>
> Could buf2_len then be larger than what the DMA wrote into sec_page? That
> would put stale page_pool bytes into the skb. When dma_buf_sz is close to
> the page size, it would read past the end of the page.
>
> Before this patch, the FD && !LD case was mostly gated off by L34T. It
> fell back to counting buffer 1 as a full dma_buf_sz, which under-counts
> but never over-reads.
>
> A stale read-format des2 is a page-aligned DMA address, so it gives HL=0.
> That leaves the question of what the hardware writes to HL for frames it
> does not split. Does the databook guarantee that HL is either zero or
> accurate in that case?
>
>>  		*len = le32_to_cpu(p->des2) & XGMAC_RDES2_HL;
>>  }

Yes. The databook description of the RDES2 HL field says: "This field
contains the length of the header of the packet split by the MAC [...]
If header length is zero, it implies that the MAC did not identify and
split the header and both Buffer 1 and Buffer 2 are used for storing
the packet". So HL is only non-zero for a packet the MAC actually split,
and then it is the length of the header written to buffer 1.
For the two examples:
- Non-IP packets are not split with the L3/L4 split mode used today
  (table "Header Payload Split Support Depending on the Packet Type":
  "The DMA does not split the header and payload").
- For headers larger than the buffer, the SPH bit description in
  DMA_CH(#i)_Control says: "If the header length exceeds the receive
  buffer size, the DMA does not split the header and payload".
In both cases HL is 0 and buffer 1 is counted as dma_buf_sz, as before.
Commit 96147375d49f added the L34T check because on a single-descriptor
non-IP frame RDES2[1:0] holds the AVTDP/AVTCP bits and not HL[1:0]. This
patch keeps that check for FD=1/LD=1. For FD=1/LD=0, the "Header Length
Availability in RDES2" table says HL is in RDES2[9:0], and L34T is not
valid on that descriptor, so it can't be used as the condition there.

> [Severity: High]
>
> This is a pre-existing issue, but is this des2 read ordered against the
> OWN check in stmmac_rx()?
>
> In stmmac_rx(), the only dma_rmb() after the OWN check is behind
> extend_desc:
>
>     status = stmmac_rx_status(priv, &priv->xstats, p);
>     /* check if managed by the DMA otherwise go ahead */
>     if (unlikely(status & dma_own))
>         break;
>     ...
>     if (priv->extend_desc) {
>         /* Read the extended status after the own bit */
>         dma_rmb();
>
> extend_desc is only set in stmmac_dwmac1_quirks(), for dwmac1 enhanced
> descriptors, so XGMAC and GMAC4 never get this barrier. stmmac_rx_zc()
> has the same gap.
>
> On weakly ordered CPUs such as arm64, the des2 load in
> stmmac_rx()->stmmac_rx_buf1_len()->dwxgmac2_get_rx_header_len() can be
> satisfied before the des3 load that saw OWN clear. In that case des2
> still holds the read-format value written by stmmac_rx_refill() through
> dwxgmac2_set_sec_addr(). That value is a page-aligned address, so HL
> reads as 0.
>
> On an FD && !LD descriptor, this gives the same buf1_len = dma_buf_sz
> misaccounting that this patch fixes. On a single-descriptor split frame,
> buf2_len becomes 0. The skb then carries the header plus stale buffer 1
> bytes instead of the payload in buffer 2, and the frame is still marked
> CHECKSUM_UNNECESSARY. The RSS hash (des1) and VLAN (des0) reads have the
> same exposure.
>
> Documentation/memory-barriers.txt calls for dma_rmb() after checking the
> descriptor ownership bit and before reading the other fields. Should
> there be an unconditional dma_rmb() after the OWN check for these cores?

This is pre-existing and independent of this patch, which does not
change the descriptor read ordering.

Regards,
Sagar

