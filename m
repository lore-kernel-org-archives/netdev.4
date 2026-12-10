Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942574;
	b=mtCMyVRyGn6Cac3kalq1sr2BuFZGCogAjd5XgZhkNv/tPVNRQ2TH0nRyTWnbpN6a0CqH
	 ZnbFBTCXbOe7pyo4nBGhhMkp5vfoDDI2McLM7JJnkXIiAZNuKBUKvkstWvApDK4Tphdm5
	 cpH+BqxhzvQZaaN8VcCZxNXF29TEJiari4DiIomJurXQmNVyGZ+pWO8T7myEhPHI2Vk7M
	 JIQDrSQld8ihARquZxo2/a3e7Gh1LUmK2QYY4A2zWiqhrYzQKVM7kQ1Lhv7h0dkc6XBzi
	 KQ+RlCVsQaXD4Eo4y6yy5b4VjYgn749rHcMdAK7i1rw75+Wszuazc8liQ7mrO01wOzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942574;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j/+Rq4QyhhFCzAUB2BpPrZqNZYPNqShWzcMLIuZ2Wfs=;
	b=NrrTutpUi051eVNP1B+Mpb8wBnnGK4hOoMeWow7iPhCY/EHsdYiJuBADQDx0YvC/oUe1
	 9DwyVoFtEgRF/NoJd5ITDuncft4yfF4EJHl60HRlZ/JPv/FmsLFm6jb9YwA8GNiD1UEG1
	 63n5vuzPWgSnvSSWJfuvT9dFheD7g9XvVyuZEc0q+cp8hK67jy2m8PlUR0TaCQAAf3Uxk
	 6T9wvGAbchAOpRqPogFXRB0XaBST+c6uLloCbwt219L7jSEfC+JPKm2/zuNd/X044AU4Q
	 2R72aaO8RnAn0PLcQ2Jk3OwHPIkZEGHVuE5g2kSs0Q0Crq5Mb9vCj0spkK4bkVtjnAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=efTZxwdH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="kBr/aGIT";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5422D606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 22:42:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5422D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=efTZxwdH;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kBr/aGIT
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAIhhTB2509639
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 22:42:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	j/+Rq4QyhhFCzAUB2BpPrZqNZYPNqShWzcMLIuZ2Wfs=; b=efTZxwdHacuTTQEg
	PsgDr7HqIM5vtUPnAI+hnADNIl28ntO4dpPJSJEkagREUXDhM8JnVU6xyc8NtPEP
	jgkcbLKADrQe915V+pOOcRrmKGdO0ul2+CgOXUgqTqC/7YRYi/3OmU+u2IxKjfl8
	2jDbmDB/dIj4KFsBKKh3dW3cOpIj9ZueWXbva5RACru6Lx18l7rEKbPK3IhoHduA
	pnXh4V5K/dXkZRB1HU49fykNNJcTEc781p6lzz68PZkdK81xNw/61qvPi0uxtqwC
	At6tCN/BmU3RpwiYt8a3CFiP3FuxemuajLsTXBNxF1oL/vVJoEaDESPQjpdNzAdl
	32PHuw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw1ejm74-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 22:42:48 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so428345eec.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 14:42:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796942567; x=1797547367; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j/+Rq4QyhhFCzAUB2BpPrZqNZYPNqShWzcMLIuZ2Wfs=;
        b=kBr/aGITB1t++kSOHe/71Ztf/ItiaI/NhJ9J5frJHmoXbGAsXHwCgtaoefnNBqhpLs
         TUDOXT2Pwm5/++rK1YVU2/YeImL6wah/FQz5BP36s37zME7qmi8JgXT9aMYlkbtNlBh3
         Oi0GaE6GjL+4E53JFR9OBKufE7FI+3zu86NQjxRFQuO5yJzDYlyxjHHsu6TS04S3PJpk
         i8fof8//OSD1gD90S0PmkiRrMLswwEMAj0ZOIsp78ZDcEkZHXFs9If7cSCtM1eCXdvs0
         EhfZEV4Wz4LB+yXBk4SeDx5X8IBwYm08+eyZVHy86od8XJtt/aD6BNEjcRWm1EABIasp
         xrGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796942567; x=1797547367;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j/+Rq4QyhhFCzAUB2BpPrZqNZYPNqShWzcMLIuZ2Wfs=;
        b=BzkMBd8t8OJFJDDi7xwjSG6IntTIGhMUn8f0l2+FEV/+22ZqxBnon5bV/Jan2MAcBZ
         HEfU5nXy+U15S/YLedmepnNxvYJA6Duw6CSNeJtRC/dmmqe9v4AHVVe9iSew6KEfGHor
         TpL1nbbW58lQuJxfJPTBIZlY+1Zt/HEbn6MCdeS/erEYRH2I2rrQ9GgQEaeGLT2jNGqt
         XYfABaB/PM6ukd8k9PCJmThpot7oJenPZ82Fy2kSQ1uUaG2X2Y0F468/lTVsHmqk0GDg
         OMG8EHCzb7zViCYlsUPHAFJDtKPSsojwIurULF7RjWac5ToaEnOIgQLd7CMZyWxYUN9e
         qNQA==
X-Forwarded-Encrypted: i=1; AL+hErF+o4KDrFoEY36tDnThHgh61vkkkWg2agXZErJSengbciSWMU4mD5+lCq2RyZ4NBeMrZVIR7cg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxWOsAOJTpbbGRKQy1fOzdPYGftai1CK3/lKnkLYPeVUuOZSLu
	D7FXna3O0ZwZ3npFEskv+W5PV9QYnJZwEYlQLbebeR2/47uTg+GpVJNm8zOAhgM4NUeksegkS6G
	UXS6q4FYyGitMu8Kxfow1/SRHhYvgIghuoBixIc313OYvi4vznqdNJBH4Iww=
X-Gm-Gg: AZFdTZeoacnGxq0hSPJaJ08mFfKnGQUb0C2tHeYMyEduaQIkMLMUS06JUagWaHGByao
	NNwkrgCRDXlFiQHC8q5cA89mL7KStKIh3QeR/q+FAL1SJTDG4S9bNOBCK/xQztL1GNdxAF9WxC+
	W5Y+W0s7fiqS5clpCO6wU5R0pbHSC43QMb2sxr/BAaHVWbHTaIoynWdDV4MTFX9RLJVvcp3PFML
	g7VPwMrW8p3LXuNjHL33lyD7DQR3LU6YEHH/m0g+EnJiXwlvXU9Lh3j9YXmT9+wrZ9JvGvxn4ks
	BFnfCQvqZLqJ+45mymr2F+fEGio2lDKu5ejC+GVM+Wi4BGZkUsKMDgr3BaFZf0oXxo+1y7+nDjU
	2spVs5jJbPpuBW0Q4b+7TGWo20JPSTdSEFLFRA0t9pFpik5nQI3UqpmNoCUHT51bcSD5h+dO78y
	jutVw+C08D9cTOK1/DSqoypmO8/ATMZPV6v3TbLw==
X-Received: by 2002:a05:7300:8191:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-389e35db7damr632828eec.6.1796942566853;
        Thu, 10 Dec 2026 14:42:46 -0800 (PST)
X-Received: by 2002:a05:7300:8191:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-389e35db7damr632788eec.6.1796942566227;
        Thu, 10 Dec 2026 14:42:46 -0800 (PST)
Received: from [10.71.45.247] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e46e6cd6sm1019291eec.25.2026.12.10.14.42.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:42:45 -0800 (PST)
Message-ID: <cbf026c1-899a-497a-8861-e0cdb9493c41@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:42:44 -0800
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
Subject: Re: [PATCH net-next 0/8] net: stmmac: Add support for the dcbnl
 interface
To: Daniel Thompson <daniel@riscstar.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        James Hilliard <james.hilliard1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Jakub Raczynski <j.raczynski@samsung.com>, netdev@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Alex Elder <elder@kernel.org>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        mohd.anwar@oss.qualcomm.com
References: <20261209-stmmac-xgmac3-dcbnl-v1-0-f3b1ba984b65@riscstar.com>
 <1eab8ca2-d010-4312-bcf3-b5b674e669bf@bootlin.com>
 <axmEHndFqdMIrDTk@aspen.lan>
Content-Language: en-US
From: Sagar Cheluvegowda <sagar.cheluvegowda@oss.qualcomm.com>
In-Reply-To: <axmEHndFqdMIrDTk@aspen.lan>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DLQacCNb c=1 sm=1 tr=0 ts=6b1b2ae8 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=MrQRnQ5VlPFXM1QLsK4A:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA5MCBTYWx0ZWRfX5ojV+VGNywzD
 X8N8wJSnvQ/HRKAisDB9ynuVer8b0eaJdnFlJPYfSnUnUyU6GphExlLkI9TTGtrXVqu4RxJa9TR
 wz1zhZfJRwV8dm4oM0J7P0hdMRPvGvE=
X-Proofpoint-ORIG-GUID: KXKM0GKalkyLEqb2S_2FX1Cpeozwxw_c
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA5MCBTYWx0ZWRfX6OEzorrEw1wN
 sK5K/Se6xgshFD8JjiucY2Ybt7SBRmYyxQyNwpKpEKmN/6qPYFk1EUMhaVh8VCvaiFmM5xZ2CmZ
 y0EHDTl4g1IQihkkV9+swRzLs2nX/dL0pJKiwW5s50vzf41leuSTH6iJYb/X5SFDgPgKiiWiUPf
 oKbj38rpsDKt80aD01ieC8EEkNpPn6xHxf6z3EHRS+fPsu5z5REO9zAPPNBVWoABsAUqnwy4JwY
 LEywsSLysrVK7QtgI854Og8ZCnfObykZAMhaiygz9DzleqJRcj20urzCJ7j1W5jr8oq9UCf4QOy
 ODY8IH2k962A9E0CORDb1WKta/59gMeWA92vXLnyIZOZ8bj6zXkVQzkKn0XWaWg4+K1CHSOrOGy
 av4J4RiJ6IczfxWG3bGB/S3f+obJL4m6X4DQHoYJ6SqWifQ6YFcILxQRNXk9wKfUB/QAS2X3Ey+
 avHDJluZqGNlypJ0mjQ==
X-Proofpoint-GUID: KXKM0GKalkyLEqb2S_2FX1Cpeozwxw_c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 suspectscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100090


On 12/9/2026 8:38 AM, Daniel Thompson wrote:
> On Wed, Dec 09, 2026 at 02:20:48PM +0100, Maxime Chevallier wrote:
>> Hi Daniel,
>>
>> + Sagar and Jakub R.
>>
>> On 12/9/26 13:18, Daniel Thompson wrote:
>>> This series provides support for the dcbnl interface. It is motivated
>>> by PFC. However since the PFC interfaces are not standalone a lot of
>>> additional infrastructure had to be added.
>>>
>>> As a result this patchset is larger than I'd like but I've arrange
>>> it to introduce things gradually. In fact I think it could be partially
>>> applied anywhere in the patchset and still offer some improvements
>>> (especially patch #1 which is bug fix for something queued for the next
>>> kernel).
>>>
>>> The first three patches are foundational fixes, although admitedly
>>> these fixes also make it easier to add dcbnl support on top. For
>>> these patches I hope the individual commit messages are sufficient
>>> to justify each change even if it was not laying foundations for
>>> the dcbnl code.
>> Thanks for this work :)
>>
>> It seems some of it conflicts a bit with Sagar's ongoing work on
>> multi-queue support :
>>
>> https://lore.kernel.org/r/20261124000415.4067701-1-sagar.cheluvegowda@oss.qualcomm.com
>>
>> Mainly it seems your series has assumptions on the 1:1 mapping between
>> the queues and TCs, but it also will likely conflict a lot.
>>
>> Sagar, do you plan to send a new iteration soon so that Daniel can base
>> his work on ? Or maybe Daniel you can pick these up ?
> Thanks for the heads up. I'll take a look at this work and see if I can
> see how best to align with it.
>
> Is that Sagar's patchset likely to move this kernel cycle or the next?

|Hi Daniel, Maxime, My multi-queue work is on hold while I sort out the queue-to-TC mapping on 25GMAC, so it won't make this cycle. Please don't wait for it. Whichever series lands first, the other can rebase. On the 1:1 queue/TC assumption Maxime mentioned: in patch 4 it is netdev_set_tc_queue(ndev, i, 1, i), the prio_tc[p] == queue comparisons and ets_cap = min(tx, rx queues). That is correct for everything upstream today. It stops holding once HDMA support for 25GMAC is added, where the netdev TX queue is a VDMA channel, the VDMA to TC map is a platform property, and several VDMAs can share a TC. On our board, for example, TC0 covers queues 0-3 and TC1 is queue 4. HDMA is not in the driver yet, so I don't think Daniel needs to solve this now. Maxime, would you prefer to: a) take the series as is, and I add the TC to queue mapping when the HDMA support goes in, or b) have Daniel keep that lookup behind a small helper now (identity for now), to make the later change smaller?
I'm fine with either. My preference is (a), unless (b) is nearly free. Regards, Sagar|


