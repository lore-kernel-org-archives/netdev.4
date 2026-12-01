Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155717;
	b=4IMkWUte5CWvSKPAob8SINvLj9mZgh4coWR6bvg77HvhTJ9m1X9wATOwXp3VDtynmwku
	 uqW5LM5zow1N1e8MioN4HCRAbMLNkkdKdoYAr1Kc+OQmWMVaPVmO7f7hGlXAp4XQWBOFq
	 4ARLV0HuCu33NZANVcRJGmUOhUAKBPdhnCCJ6WpVcxj7prljDY76hBKJxKLZGkaLolUMJ
	 j6dgFibvAwYurwk+Ce0t/Uc47B+B8tjEVRQsgDhG1RbMEcojeqKhisjhCTAmAzO+uPS5B
	 zNLq5QI9a4iOtX73WOOsDQEjae2d6BWhcoq/xn1R4uqNVxRYcFGyis+ENjAjl3I6UpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155717;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nk3nCvwCPyrVVwuFQprZVUjWcr9JqzFiBEUth8gA6Sc=;
	b=GtHvJHlJaxmqyQ89XmOqbQ5KgqnB+oqEah2kHdZxCnW+4RaEk5uBwb/zbSX+YZYtaxWn
	 zDdDF+/q6neY6T/9rdAMW0e8UkUpWJhBy6tn/JHiixfxMwoIplwcMJZe0Zdi9KsKi6+R4
	 /nUsWHGpycGgnr1nZUrH7ri7kZwNVG7gKcqDtF9TLyPvdsNydTaPGagfS6qIzGeL9KiJW
	 X+pg0ZrqJggQWddc1KGEhNdJ3E8hw5grLc05Jtr7nRaXBDzrE/Qso8sxNZNng6MT3ooU4
	 PEPYKN9Ihc3UWC3I+mYlTtNNdy5vrowCaVbAmHK1ComoZwIQNbNAzUfnQr9+Y+SCMdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pgjcyJnr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T3azGXxw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C3C606A322
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 20:08:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3C3C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pgjcyJnr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T3azGXxw
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1JfUeE2351795
	for <netdev@vger.kernel.org>; Tue, 1 Dec 2026 20:08:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nk3nCvwCPyrVVwuFQprZVUjWcr9JqzFiBEUth8gA6Sc=; b=pgjcyJnr6acQqt8l
	wCQFa9EWNVGgVm/Fvy4Koea0T44rEvZU/rC/0jS4caKhhLTC2SMo0Ct3ydJpQrfa
	0Pn33nII6stLXyCk7xYTZAWfWAgBUhXKfmi0FyvS+95os6oDDQ8ZpCpmRW018BvG
	dYrxp73eVx20NRWZQCjolYAwrAE+Ftl6Aw9OVykuewtewjksHRPIO4ECWuGMVlPJ
	Bwi7ftjkROOFH9R0oB/d45HzsuZZq4I6JerEgp66Xccu82hOv4gDZeAihhnTO9IA
	C44SNkg+uL3QrqE7AVgSlGWeraXoBz5MHsGP+mbpSXZQOEH6tyX3a/cIw1TBj18Y
	kXjDbA==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9g396-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 20:08:35 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-139b62317d0so16978152c88.0
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 12:08:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796155715; x=1796760515; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nk3nCvwCPyrVVwuFQprZVUjWcr9JqzFiBEUth8gA6Sc=;
        b=T3azGXxwJTYXARVlZHv8Jf2F30x1fgnpJxWGlTJbAI48h5Pv6oVtax1dsohfl7RlgD
         WsEP1qi3mSji4tCW+zY8E7aI44iE6vZJerk/BmnGiV/Z+n4ShDsf4n/7PvgxpgpHSOPB
         nam8WONOjnuM6/aXkOpc9W9hQY9UXBHNV+MSV9Lmgmh0cOX4sLZWoxOck54FgU9vIcQg
         EFQb1aHK+7WVl0n9mxnRQ9Ee0mc+Nrp7KbHvBU6RM7RJcUsujjEVLdRGhu1UTZzEWzkU
         omYG0a6KU1Mave+3Sm/xViDRzJKrE01vc44/zox4UANNormGSiLXdbkO+fknELEVwMR6
         fqEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155715; x=1796760515;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nk3nCvwCPyrVVwuFQprZVUjWcr9JqzFiBEUth8gA6Sc=;
        b=rz4pbEvYpcwVvupnd6Jua9cmVEHS3+dPzRgPZtGBJ1CdtwH/NyuqX4A0WRsAM9J1bZ
         xPg4mlAJyFKfx+7Z62thOdJ+MKFR4TnIN1NASo3uM7ROOAXM1M7O+HEj/K8eMRP/z29g
         IDI4SKvE4fZdoET/r8q9PnqASdYrdXex07NSd9quLwoEQFrC4+n0Da5NX8ANWRvLw1xP
         oIJmaXRPMC16QFWlMHBcM/FQFRPcD46Vep/ihcS/pxw7aEtxARdej3w0VF6sQ3Txc0ez
         OtYxNANEwOuxLga1ENwbfEInT7E5StOO0BhSJSbVowkO1UurqhE5eykPf50nYCHhAkub
         /Cdw==
X-Forwarded-Encrypted: i=1; AL+hErHMDgUxQlZyxJfu8dWFoOzntiKo0l8D7POz/rVwNRFGqueKwv82fR65dkw/anj1ecrCUGtBfkY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+G4dnnJMBfo1kMAjtKs5exoO3ISY4eVjeEBnNAaOJv3AefNzVU
	W/k9F0fFtF5GDjs4jTYeY1RWsPmJ123KAf69bDszcjWylkqa9oQEqZzNqurR9L2lcBB+ACfaZT9
	qh3i4eWIuyFa788xXchTa/vfy9AgfkJUUJY8pXVuuSpdpNHmVvKKy7aFnya0=
X-Gm-Gg: AZFdTZd7T4y2ESpdd02WFn0XCGNuiF7gfMGAgkcDGTDScldhfuzLJ2Vinj9gzLVyQfP
	wyASsFAyYld8ZiQ73PBjIG3SB4j/p7J69b1LuakpmHCEb6flb+7fdV1ZflomyOIXynn72UhoPi4
	XeAECjRRJ7t7PI1DRN7mWeG5muU7DcOGPAfwDvFmnWYSPLMh42HHw5OyX/ct1BMUkqfhV4uwEb6
	8y5Ue5UJ99dgrIzJvkqcM+gwqQiKJoorcLS1vkBAQDhhpqSuZ1MmJ7DIDTVWxUJkMPA2hzbC0P1
	6khFEvBxK01+H/PLfWmkpOndJjybL5hQuxOWv0GwNRYoi6FANkdup1P7hn//KfYAPezSUDn19iR
	4R5mMdZNuDEAPWjxSKpXPyRX01qbgmC/DSsUlRd/viFLhbRt0dAEn4qWgahSxgLhML7ZOcDYaQS
	0MKH4HKnnU66J5jCq0Nl5qUZjhv8R6f4GBOxWN
X-Received: by 2002:a05:701b:2504:b0:1b5:b252:cd68 with SMTP id a92af1059eb24-1b5b252cfe1mr7522273c88.15.1796155714360;
        Tue, 01 Dec 2026 12:08:34 -0800 (PST)
X-Received: by 2002:a05:701b:2504:b0:1b5:b252:cd68 with SMTP id a92af1059eb24-1b5b252cfe1mr7522251c88.15.1796155713803;
        Tue, 01 Dec 2026 12:08:33 -0800 (PST)
Received: from [10.71.45.247] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55ff0e4e6sm79555087c88.11.2026.12.01.12.08.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 12:08:33 -0800 (PST)
Message-ID: <298724c9-749a-46b7-94ae-4896d1df4609@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 12:08:31 -0800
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
Subject: Re: [PATCH net-next v2 1/3] net: stmmac: separate the TC count from
 the queue count on XGMAC
To: netdev-bot+sashiko@kernel.org
Cc: j.raczynski@samsung.com, maxime.chevallier@bootlin.com,
        andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, mcoquelin.stm32@gmail.com,
        alexandre.torgue@foss.st.com, netdev@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, cs0617.lee@samsung.com,
        k.domagalski@samsung.com, k.tegowski@samsung.com,
        abhishek.chauhan@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        sarosh.hasan@oss.qualcomm.com, hongmei.xu@oss.qualcomm.com
References: <20261124000415.4067701-2-sagar.cheluvegowda@oss.qualcomm.com>
 <179556536060.3135.11757028491068273686@kernel.org>
Content-Language: en-US
From: Sagar Cheluvegowda <sagar.cheluvegowda@oss.qualcomm.com>
In-Reply-To: <179556536060.3135.11757028491068273686@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: uaXBteDePEPRZGKhn839000CVZVT_ghH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4MCBTYWx0ZWRfX9LZ4HJkL9xpV
 CYN//plg83Z42kh/qGlfz1gMIw66/JvWTj5RjUoGSLt1G+ZrWdYkCtyKfEn1/meT4str4DOHx4u
 Me8YnyLnaOknU8bwYc3WJhtV2+kL2m0=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0f2943 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=Q-fNiiVtAAAA:8 a=4RCeGqM3aLfek5yyp6AA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-ORIG-GUID: uaXBteDePEPRZGKhn839000CVZVT_ghH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4MCBTYWx0ZWRfX+nkYN253rNMZ
 60Z7Vm8cB055ijjKwcz0s/UdhXIWdDwqCFaRhH1JdMtmXCdqq9x4245mr+lbIXjJFBGZG0VmgET
 S/XHj4ShB5ovElfRRI4sx05bzNJpVp9ELzVEURRpGrnlbtNgkP4sHBZjtyp/BJM84lP1AP7V6xo
 3dFD1K08iF2ADKv51D2jGVpfwwegeILbvz38j9yfKKMZvxkoNxGc91AUm0GznjbqpwjY9D0kocs
 CdkiLUm0teZ6TK8asjNEvlCVYhzW3XYfTD+SCk9BfLZSGs3sXKa3TR0ZGhPfaIcfUVD12WraEuQ
 3ZwV2sy+XIVQor3BWZcJwQjb+HkOO1AvelyAG5M80otYWNVzV/RwDXIsHGslrl93sUYa3ozAPZN
 M4jcZGOhdqypTrJLa+M4q0bVLoC5d+LbYlfGoF8Qbf4is2ROn2TKp52GbUWqAFiaLCMmUQOf8T0
 kR3pnNX++HRJyQocteQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010080


On 11/24/2026 4:09 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 · High: 2 · Medium: 1 · Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>
> - [High] The patch limits the CBS replay in stmmac_configure_cbs()
>   (stmmac_main.c:3560) to stmmac_num_tc().
> - [High] The patch limits stmmac_mac_config_tx_queues_prio()
>   (stmmac_main.c:3622) to stmmac_num_tc() because TC_PRTY (PSTC) is per…
> - [Medium] The patch is meant to stop the driver assuming one TC per
>   queue on XGMAC, but the register that actually assigns a queue to a TC…
>
Hi,

Thanks for the reviews of all three patches. I went through the Medium
and High findings against the code and agree with them. This one reply
covers the reviews of 1/3, 2/3 and 3/3.
They share a single root cause: on this hardware there can be more
queues than traffic classes (for example 12 queues and 8 TCs), while the
driver assumes that queue N is TC N. Raising the queue macros in 3/3
exposes that assumption in the CBS, mqprio, TC priority and queue to TC
map code.

CBS shows it most clearly. The shaper parameters (send and idle slope,
high and low credit) are written to per-TC registers, while the queue
mode (AVB or DCB) is a per-queue setting. With more queues than TCs,
several queues can end up on the same TC. The user names a queue in the
cbs qdisc, so the driver has to work out from that which TC owns the
shaper registers to program, and which of the queues that share the TC
have to be switched to AVB mode. Today the driver only has the
identity mapping (queue N is TC N), so it can program a queue's TC
correctly only when the queue number is below the TC count. Beyond that
it would write TC registers that do not exist.

Fixing this properly needs a defined mapping from queues to TCs. On
Hyper-DMA (DW25GMAC) parts, virtual DMA channels, physical DMA channels
and traffic classes are separate objects that are mapped by the
platform, and several channels can share one TC. The Hyper-DMA support
in the BCM8958x series from Broadcom (v9) uses a 1:1 mapping, so it does
not cover that case:

  https://lore.kernel.org/netdev/20260402213629.1996133-1-jitendra.vegiraju@broadcom.com/

Rejecting only what does not fit would add checks that get replaced once
a mapping exists, and the series would stay half done. So I am not
going to respin it as it stands. I will rework the series with the
queue to TC mapping designed in, fold in the smaller items from the
reviews and repost.

pw-bot: cr

Regards,
Sagar

