Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600968;
	b=2T0w9XZWVpMOjXTw7Rv4wfiDyxZweW7FlPrXuqlY+Qrn2LFcK3sYDUXbQeg0DV692nVO
	 am6oBJn5RI9ir5nnY7zkkFn6hYHT2QeMSSC/kDs8B+cvrnjVVhjpIljjA6rRCRvCwwz8S
	 xtGlD0iXazxzCZjE8RTAZE0NBeAZUrxRF6BWSBO+UYL/YF/PJLfkjMNg3JK7NLb3/MFol
	 hIb9uC0Uukbz4tsNo2hJdTxoO8N70EqnBOftdntXqEvO6Hc7qhCQUeqIhSGsENYI2gQJP
	 bkMiVvuWdrOtuHWwiZhTFfqP/g8TEykNNgpYWpRRku7F4G9b+9Htsq1c/RPJ9hBSBrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=uVIhoPv+ESrwt/SzPS79g+gtwFN0ktYgAJGzbTqUCDw=;
	b=QwWcTFUo7qGc4nH3FuwnE59NAYFhu6qbcJ0HsikrsrNJWdPt6jakGlqavDp89k2DgsTF
	 oXYE7eyRwM60JJzNKJRMXkC+8/rRZ1Ck4VvEOrqwuigHqi9V3xB41+H802jTX0QXRKQzo
	 Ce1gXXJECpTfCrGObdiwoympGsh9iXH8xslJSz8Qj+RXiX4yzP+5B/+yBMLxlLFBpWeGT
	 FUad7FkEOjmSFFAh6BwuHegm2oPhXN2Uktd5bJnFMmUCIx5l2awI4l1Y0xptYaCk/6ieP
	 /bdNqCRHumPXoSbabFVwjV4apBTX3kq8B45Y0fyBM/bmDFuInTEdbYsqxpnoFqzNegw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qNir+sUf;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49CD8606A321
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 23:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49CD8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qNir+sUf
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso4652969eec.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 15:49:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796600967; x=1797205767; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uVIhoPv+ESrwt/SzPS79g+gtwFN0ktYgAJGzbTqUCDw=;
        b=qNir+sUfepqsaRamgaDGrIoAQs791z18K3q6ZBCyIo7Un/AuhKVE1oV6TdsmYAY4Ax
         6D84TgjBKWdeW0J2QBcX4ezJX/V/PelOQr2jrPQ8SB+k/7fAx4bvsTvmTXJiFJNtNBeP
         IMmwoMMKzWTueBqK9J11t8+MqO6SICE9hS1hkZ1DYA/gWlEx2fWLpwrFuM1nWt4dK69U
         2RJZi4hqs1PYKCN1LnuCDj0V0ppbz9HDtwOQV9+JBWssoWt54y0BOsSZg1Vize+a+XOI
         cOzzI+euql63XYEQvYCU1bkXFQfOBE4u13KWM5eWWNfFqGGCARrqK1NUdyVRD10Ayjwf
         4gXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796600967; x=1797205767;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uVIhoPv+ESrwt/SzPS79g+gtwFN0ktYgAJGzbTqUCDw=;
        b=J4ttv/8gsZhpRAvF8DzQiA4F6z48Y/Lod+vVrSdX9amXT+graxQQ9eRG7G2rt7uJz6
         AQsw1GzACqPMl5bnTIS8/uss1xAR30bbzjT3LMkXCTwHLG6P6kkL1niFg63BfqoJ9PIt
         oypSVcxisBW9FyKyMh9ZIK4TQtiKy2lNrBklgujdBxYWRSc1IlAGMjxLM+iI8LnjGNuV
         PgER4tVP6yCpeQCTDIlzh0CWtLhN9bVqmvRu3dl+huX9J69wgscdFT2PiBrsJv3attW/
         hhVCVJLK03s/z0QvNOuFE1H1FkzlT3Qf8/8KMxomLf5NlO/NNlA1BVIAI9gRXapg9/Ai
         iYyg==
X-Gm-Message-State: AB4q+uF3zPHB7vF015xrofcHT612CJCS0gTIrCOILn3Uj27cFXe8wfy+
	AKKK8wxU07f3wPAc66JQ6GoLFe1zk2Vy1PBgnQppa4m6CLpquA1NTh2B
X-Gm-Gg: AZFdTZfHw9ZHctkhoujhEf0E+2PT/1Mz4GgxYEbuP0RCFmNuB0iG38gYI2o3HWhRKGP
	NA+e8O+d/BRU9TdEQiB1OE8AxHjbgbgmfgHiLpH6w2PozdTZqOf7coiNL0+3M/1ijyfFJmxTkmw
	gPstf2lF5+/iEnF4Er0HQ8oRCTzTT5IH0jxzMjhBwZE1jPylYCB9uootOUt6boUms8tBqTsP88W
	PdtA7m0SnXOtLor0kaBrtCxPsxY+a6kzOQlU6pF1TEJocbSYJCvsK8qP33LBgYszBzPVEwHCBZY
	1e/JEJNp9ODZq4VPi+RqK43jnmjp22m17y5RXv4e7CWgt3imkSihM3lTi+uszRDzynAu24vGp+q
	mRv6lVOq3fNMOqijB//xy658a4s7uZ/Go59RKAWbXT3W1du/LBS+iFAvek0TXqbTL1tOGYbTvgL
	2aF5dPAEAKgs6zEiMzaLal2RcOa47Sppbjqxm4JU+Kg3bIbrof3vzCTPZZZpDViiElZEDrbCRv4
	N0h2k3L+FTFpy057a2m9cA157C+IpXhvqTC6OjuSn4M25geOh+ze4Au5wDqC0HTDr4lQzVR6uMG
	8iG7WpKdQSDVHWBTPG/PL+PfECb/WzOvNr21J6A1UsIV0laktNM5zmebqDYjuIwFw5ccmlrzDk9
	LkG3IdT8JXsQ=
X-Received: by 2002:a05:7301:53c3:b0:387:7179:2219 with SMTP id 5a478bee46e88-387717922fbmr4420610eec.33.1796600967255;
        Sun, 06 Dec 2026 15:49:27 -0800 (PST)
Received: from ?IPV6:2620:10d:c085:21e1::1133? ([2620:10d:c090:400::5:1b1b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm59007046eec.18.2026.12.06.15.49.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 15:49:26 -0800 (PST)
Message-ID: <accf6890-b826-4d82-862f-d6740efae1ff@gmail.com>
Date: Sun, 6 Dec 2026 15:49:26 -0800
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
Subject: Re: [PATCH net-next 06/11] selftests: drv-net: tc_flower_police: Test
 police parameters
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261204000521.3396802-7-mohsin.bashr@gmail.com>
 <179642973128.3146.7181971439969789325@kernel.org>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <179642973128.3146.7181971439969789325@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/4/26 4:15 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] selftests: drv-net: police_params() uses _add_filter() which
>    skips on error
> - [Low] The authorship and Signed-off-by chain in the commit "selftests:
>    drv-net: tc_flower_police: Test police parameters" contradict each…
> 
> --
> 
> selftests: drv-net: tc_flower_police: Test police parameters
> 
> This commit adds a police_params test case to tc_flower_police.py. It
> checks the pipe exceed action, peak rate, overhead and packet rate
> options of act_police. If the device rejects an option, the test checks
> that a plain police rule still limits traffic and then skips.
> 
>> Signed-off-by: Jakub Kicinski <kuba@kernel.org>
>> Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
> 
> [Severity: Low]
> This isn't a bug, but the Signed-off-by chain and the authorship don't
> seem to agree.
> 
> The Author is Mohsin Bashir. Jakub Kicinski's Signed-off-by comes before
> the author's, and there is no Co-developed-by tag.
> 
> Documentation/process/submitting-patches.rst allows two readings of a
> Signed-off-by that comes before the author's:
> 
>    - Jakub wrote the patch and passed it on. In that case the From: line
>      should name Jakub.
> 
>    - Jakub co-wrote the patch. In that case a
>      "Co-developed-by: Jakub Kicinski <kuba@kernel.org>" line should come
>      right before his Signed-off-by.
> 
> Should the From: line be changed, or should a Co-developed-by tag be
> added? The same pattern may also be on other patches in the series, but
> only this commit's trailer was checked.
> 
> [ ... ]
> 
>> diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
>> --- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
>> +++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
>> @@ -330,6 +337,46 @@ def police_dst_prefix(cfg):
>>           ksft_pr("LOCAL_PREFIX_V6 is a /120, shorter masks not checked")
>>   
>>   
>> +@ksft_variants([
>> +    KsftNamedVariant("exceed_pipe",
>> +                     f"{_police(RATE_MBIT, exceed='pipe')} "
>> +                     f"{_police(RATE_MBIT // 2)}",
>> +                     RATE_MBIT + RATE_MBIT // 2),
>> +    KsftNamedVariant("peakrate",
>> +                     _police(OFFERED_MBIT * 2,
>> +                             extra=f"peakrate {RATE_MBIT}mbit mtu 65535"),
>> +                     RATE_MBIT),
>> +    KsftNamedVariant("overhead",
>> +                     _police(RATE_MBIT, extra=f"overhead {UDP_PAYLOAD}"),
>> +                     RATE_MBIT * IP6_PKT_LEN / (IP6_PKT_LEN + UDP_PAYLOAD)),
>> +    KsftNamedVariant("pkts_rate",
>> +                     "action police pkts_rate 1000 pkts_burst 100 "
>> +                     "conform-exceed drop/ok", 1000 * IP6_PKT_LEN * 8 / 1e6),
>> +])
>> +def police_params(cfg, action, expect):
>> +    """
>> +    Check police parameters beyond the rate and burst. A device that
>> +    offloads the rule must limit the traffic as configured. A device may
>> +    reject it, and a plain police rule must then still limit the traffic,
>> +    after which the case is skipped.
>> +    """
>> +    _setup_clsact(cfg)
>> +    rule, dst = _dst_ip_rule(cfg)
>> +
>> +    _check_baseline_rate(cfg)
>> +    added, err = _try_filter(cfg, rule, action, pref=10)
>> +    if added:
>> +        got = _iperf3(cfg, dst, OFFERED_MBIT)
>> +        _check_rate(got, expect, "policed flow")
>> +        return
>> +
>> +    if _filter_info(cfg, 10) is not None:
>> +        raise KsftFailEx(f"Rejected filter left behind: {err}")
>> +    _add_filter(cfg, rule, _police(RATE_MBIT), pref=10, dst=dst)
>> +    reason = err.partition("\n")[0]
>> +    raise KsftSkipEx(f"Not offloaded: {reason}")
>> +
>> +
>>   def main() -> None:
>>       """Ksft boilerplate main."""
>>       with NetDrvEpEnv(__file__, nsim_test=False) as cfg:
> 
> [Severity: Medium]
> Does this fallback check actually fail when the plain rule can't be
> reinstalled?
> 

Actually, thinking more about this, we don't need this baseline check 
since we are already testing it in police_rate. We only need to check 
that a rejectd rule is not left behind. Will update this in v2.

> The commit message and the docstring say that after a rejection the
> test checks that a plain police rule still works. This goes through
> _add_filter(), though, and _add_filter() raises
> KsftSkipEx("Rule not offloaded: ...") whenever _try_filter() fails.
> 
> Consider a driver that rejects, say, peakrate but does not unwind its
> own state on that error path, for example by leaking a flow entry or a
> policer slot for the same dst_ip. The plain _police(RATE_MBIT) rule at
> pref 10 would then fail to install.
> 
> The _filter_info(cfg, 10) check won't catch this, because tc core has
> already dropped its software copy of the rejected filter. The failure
> is reported as a SKIP from _add_filter(), and ksft_run() counts it the
> same as a clean rejection.
> 
> So the regression this path seems meant to catch is reported as a
> skip. Only the case where the plain rule installs but does not limit
> the rate becomes a KsftFailEx.
> 
> Would it work to check plain police offload first? For example,
> install and remove _police(RATE_MBIT) before trying the parameterized
> action, or cache that result on cfg the way the baseline rate is
> cached. Then a failure to add the plain rule after the rejection could
> raise KsftFailEx, while devices that don't offload act_police at all
> would still skip.
> 

