Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533736;
	b=Y76OtxLQhevVigFjHqb1t66jHXMbGnSXBYOOUMs08ug8pduN9D0aCqCboKTkHpblP57S
	 NOtLfT86JtcsldWiSSlTCQEXCCu5WOB1Wdu45BCzHRcxirzl1HC0GbBUjkXf6PRAna1gW
	 jFyc47lLKvQUvDIjeYux2wEXcY/m7SekdAMGT467O1aqqJYQUMcck7MOgCrjwvq8zRSVT
	 KZOxM1ImAsEuPhg413UH8IbFM0Wqy4IZqpmMxYHlqm4ds8d7HF7mRCw7ZWzK+VcfGiAty
	 WwWveHnTArjN7vyYnhx1NVG7u/UHSB3Wsrer4t639Zy4kAdLnmKgrtfzLGrovgJCIbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=th2Qe7tDSKyNX/D6Ai+sDYfVo0Y8D+hjmhfIMFj2BKY=;
	b=04aRK9qn8CPDRdaOEDwN9DcRCMVZiOskwDTH32VCbpX6GCQdxlL8asTnaS7sgZBx8xh5
	 lh/gHwLbvaAA08ccODaYIH47c533BqzXDb/4gfFVi5dgTmpi2wHzZg09bqpCkNpRlMPDd
	 WEWOJSXeOWOmaM+z6vl1v2V4/9z32PVrPYivWeBdHt/dgsljVlFq55FhQNMXdg/GVXLMj
	 aNZAzY8FFTr86bCUQddCliSdCBILaQGFixpVthTscbtxBUwP3FDv38cUNzWyJLAxZ7RJT
	 9ywPTHaD3XGHnspAdShtno+Mt+URNucarxKv16H68HBrsjNOARRU8lAKNiUTfSeUIBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k2Y+ZfvO;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F31C606A337
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F31C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k2Y+ZfvO
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a4e434818so1330260eec.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533734; x=1798138534; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=th2Qe7tDSKyNX/D6Ai+sDYfVo0Y8D+hjmhfIMFj2BKY=;
        b=k2Y+ZfvOIKaZ0sbRrRzh1I1RCFZnvefTAHF8IA7yK0DjJbzd8tyN8ZjSeCvYQkejVo
         0Kr2Hc+Oeds+BRXkyv/e9FLkexJG00gheZhIMpgzd61GZY4m3llvBoYzV1Kte7ltNr0P
         LxicHS7bV4JecQe6QFjWFi5DcreJWZrPlTDfI2hh6EKHZQ594/6Ug3DbemeRHqzJ6YYN
         xmHm/tp2pOeWWlei0q8zEwaV6BEyNw4QhXL7oWUqvN+TBBpZ+8DaMSDLkx8aMrjcwP1q
         ZAkrv6w7miMEelXw1n06cN0KTOBOHwXtp+8+HRXUM0/g2MDAX+vvxJv1clZTEGbQFaey
         Jmgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533734; x=1798138534;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=th2Qe7tDSKyNX/D6Ai+sDYfVo0Y8D+hjmhfIMFj2BKY=;
        b=kt/KZskbWk6gx0Txc8KEnt9XXm+yvgLc0CQtWY9m3Pxwe36uJOCHHS9o1nBi7OC0Lv
         Qmy3vBOjp6TzkRa46VnfjNBKS0U4QJdIW8QtBjPPPKfDbmbGNFMSdJs9OjFV1dmiSQQ9
         R3TL5/vYXPAHGBcX9FBesZqTZ1/2TkWKZoxpc2hflAAkK1jw8ewCl2cpO8QOoa/gak9b
         9ooMNZIbGvqd/SxZEvfGzAf3sdXg5gkG81WrKQ+4lkDkdvBrUb/c6jUQbUr0uSlkYVNz
         TT42a8kkx5OJPkv45yWU77kVYXZbTTTrLu74uHbFK/Cp0FCVM3OIhT6W0BRU7xCYY/yx
         L71Q==
X-Gm-Message-State: AB4q+uHyBl5YDLrsAWDjWj4scecYmFUSUh/4UplMBu8U/CvwHM6RPc7h
	jW92V1Ra5pGpGvWWFzAHW0as4r2aau6ErD3diMOexL8ec3tHlBxtgkMl
X-Gm-Gg: AZFdTZc/gXE9pQ3mzRjLSgJAp3hglctRpSfvLyJj1JczMwrV7THF27ORrFaA1zbQn7p
	NzPG/Y7wmTeDvynM7Sqq5ZnsL+m8Ng+587WV1q5BvWEUtwEWzyE75/zxv0oEPH7Hg7ASmWlyapt
	5e/Hb+CAWEwcOeioLVsGGHAZVY9CesisclQ2vqTBRhGzt8I7Gj9HTiNe1QNxQEX9HBVdVkDBmyR
	uzH88WiKE2oMCQIrSvQbT+3IUFrgL7itFYEh9eBf0NyEWFA8MevPMnGYSz7bUFIXS+nxvBHxLae
	G6BhK1eYl3AKHt0cM6DyKjDFb/cWq8+a2st0o1hed2zb8U6uEQNAZ04Hy90AK5Nba+YatumALW2
	FpznElaGlwcJ1yX9419qyAnM+6pk1dl6W1KIYq+PRrA8bU4i3nlCy0yX+CGJ69bJzTf4bUeKky6
	qRWYY+WchFs4QUGeFFbs3LweJSBtEV2JnRSeuQZIcg4KCbcGI7HcZ/iOhncF/RHHq/TGkeu4DuU
	r5gIjI0vRHRP7rGDZ1bnaFPvHuBvPLa2zTOcNHZvtzbaA4sxfH08bcLXEXjVRouAMXE9LTqvQQU
	rzFbMR2OnSk/74eDYuTdPuyLgeTLKg7xvRzgP8vkDnZTSPjmffePWR99jL0Ys5Sk2D7RXDOvdwQ
	tZHuiOuwpbuSrqhgIUmelzbF85U9qq8pgu6lxmSw3IfA+hGkCapQL3JZDVE39kdmB
X-Received: by 2002:a05:7300:1485:b0:38a:2582:f241 with SMTP id 5a478bee46e88-38a658dff0emr6097996eec.8.1797533734040;
        Thu, 17 Dec 2026 10:55:34 -0800 (PST)
Received: from ?IPV6:2601:646:a101:439d:1083:41d5:7d94:8824? ([2601:646:a101:439d:1083:41d5:7d94:8824])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm9555226eec.23.2026.12.17.10.55.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 10:55:33 -0800 (PST)
Message-ID: <386f6ddd-a386-4359-86be-c4783c6dbc69@gmail.com>
Date: Thu, 17 Dec 2026 10:55:32 -0800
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
Subject: Re: [PATCH net-next v3 06/11] selftests: drv-net: tc_flower_police:
 Test police parameters
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 juanlu@fastmail.com, bobbyeshleman@meta.com, dw@davidwei.uk,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215234136.574254-7-mohsin.bashr@gmail.com>
 <179751860997.3147.5151441985546446790@kernel.org>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <179751860997.3147.5151441985546446790@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/17/26 6:43 AM, netdev-bot+sashiko@kernel.org wrote:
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
> - [Medium] The `peakrate` variant of `police_params()` in
>    tools/testing/selftests/drivers/net/hw/tc_flower_police.py sets the…
> - [Low] selftests: drv-net: multi-line stderr breaks KTAP output in
>    police_params()
> 
> --
> 
> selftests: drv-net: tc_flower_police: Test police parameters
> 
> This commit adds a police_params test to tc_flower_police.py. It has
> variants for the pipe exceed action, peakrate, overhead and pkts_rate.
> Offloaded rules are expected to limit traffic as configured. If the
> device rejects the rule, the test reports an expected failure.
> 
>> diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
>> index 00175747c4663..95f99bf0e1991 100755
>> --- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
>> +++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> 
> [ ... ]
> 
>> @@ -67,9 +68,9 @@ def _add_secondary_addr(cfg, want=None):
>>       return addr
>>   
>>   
>> -def _police(rate_mbit):
>> +def _police(rate_mbit, extra="", exceed="drop"):
>>       return (f"action police rate {rate_mbit}mbit burst 1m "
>> -            "conform-exceed drop/ok")
>> +            f"conform-exceed {exceed}/ok {extra}")
> 
> [ ... ]
> 
>> +@ksft_variants([
>> +    KsftNamedVariant("exceed_pipe",
>> +                     f"{_police(RATE_MBIT, exceed='pipe')} "
>> +                     f"{_police(RATE_MBIT // 2)}",
>> +                     RATE_MBIT + RATE_MBIT // 2),
>> +    KsftNamedVariant("peakrate",
>> +                     _police(OFFERED_MBIT * 2,
>> +                             extra=f"peakrate {RATE_MBIT}mbit mtu 65535"),
>> +                     RATE_MBIT),
> 
> [Severity: Medium]
> Does this variant actually test how peakrate is handled?
> 
> The committed rate here is OFFERED_MBIT * 2 (400mbit) with a 1m burst.
> The peakrate is RATE_MBIT (100mbit), and the offered load is 200 Mbit/s.
> At that load the committed bucket never limits the flow. A measured
> 100 Mbit/s therefore only shows that the device applies some 100 Mbit/s
> limit.
> 
> tcf_police_offload_act_setup() passes the two buckets to drivers as
> separate fields:
> 

This is deliberate. With rate below peakrate, a steady-rate measurement 
only sees the rate. A driver that accepts peakrate and ignores it would 
then pass. Setting peakrate below rate makes it the limiting bucket as 
opposed to the rate, so that case is caught.

> net/sched/act_police.c:tcf_police_offload_act_setup() {
>      ...
> 		entry->police.burst = tcf_police_burst(act);
> 		entry->police.rate_bytes_ps =
> 			tcf_police_rate_bytes_ps(act);
> 		entry->police.peakrate_bytes_ps = tcf_police_peakrate_bytes_ps(act);
>      ...
> 		entry->police.mtu = tcf_police_tcfp_mtu(act);
>      ...
> }
> 
> With rate set above peakrate, these broken drivers would all pass:
> 
> - A driver that swaps the fields, using peakrate_bytes_ps as the CIR with
>    the 1m burst and rate_bytes_ps as the PIR.
> - A driver that ignores rate and burst and polices only at peakrate.
> - A driver that sizes the peak bucket from burst instead of mtu.
> 
> In each case the extra 1m burst drains in about 0.08 s at a 100 Mbit/s
> surplus. That falls inside the omitted first interval, which _rx_ivals()
> discards:
> 
>                  for i in res["intervals"]
>                  if not i["sum"].get("omitted")]
> 
> Even if that interval were counted, the burst would add only about
> 1.6 Mbit/s over MEASURE_SEC. That is well within TOLERANCE.
> 
> The only peakrate bug this variant can catch is a driver that ignores
> peakrate entirely, which would show about 200 Mbit/s. That does not match
> the docstring, which says "A device that offloads the rule must limit the
> traffic as configured".
> 
> There is a second problem. Hardware with trTCM-style policers usually
> requires PIR >= CIR. A driver that correctly rejects this inverted setup
> gets reported as XFAIL, so its peakrate support is never tested.
> tcf_police_init() has no peakrate >= rate check, and neither does the
> test.
> 
> Would it be better to set rate below peakrate, as in the usual
> configuration?
> 
> This variant is unchanged at the end of the series ("selftests: drv-net:
> tc_flower_police: Test policing with RSS contexts").
> 
>> +    KsftNamedVariant("overhead",
>> +                     _police(RATE_MBIT, extra=f"overhead {UDP_PAYLOAD}"),
>> +                     RATE_MBIT * IP6_PKT_LEN / (IP6_PKT_LEN + UDP_PAYLOAD)),
> 
> [ ... ]
> 
>> @@ -333,6 +334,53 @@ def police_dst_prefix(cfg):
>>           ksft_pr("LOCAL_PREFIX_V6 is a /120, shorter masks not checked")
>>   
>>   
>> +def _xfail_rejected(cfg, err, pref, what):
>> +    reason = err.partition("\n")[0]
>> +    if _filter_info(cfg, pref) is not None:
>> +        raise KsftFailEx(f"Rejected {what} left behind: {reason}")
>> +    raise KsftXfailEx(f"{what} not offloaded: {reason}")
>> +
>> +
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
>> +    reject it, which is an expected failure. The test skips if tc
>> +    cannot add the action in software.
>> +    """
>> +    _setup_clsact(cfg)
>> +    rule, dst = _dst_ip_rule(cfg)
>> +
>> +    _check_baseline_rate(cfg)
>> +    res = cmd(f"tc filter add dev {cfg.ifname} ingress pref 9 {rule} skip_hw "
>> +              f"{action}", fail=False)
>> +    if res.ret:
>> +        raise KsftSkipEx(f"tc cannot add the action: {res.stderr.strip()}")
>> +    tc(f"filter del dev {cfg.ifname} ingress pref 9")
>> +
>> +    added, err = _try_filter(cfg, rule, action, pref=10)
>> +    if not added:
>> +        _xfail_rejected(cfg, err, 10, "Police parameter")
>> +    got = _iperf3(cfg, dst, OFFERED_MBIT)
>> +    _check_rate(got, expect, "policed flow")
>> +
>> +
>>   def main() -> None:
>>       """Ksft boilerplate main."""
>>       with NetDrvEpEnv(__file__, sw_test=False) as cfg:
> 
> [Severity: Low]
> When the skip_hw probe fails, police_params() puts the whole of
> res.stderr.strip() into the KsftSkipEx message. Can that break the KTAP
> output?
> 

This can be a problem with other tests as well so maybe we can handle 
this in ktap_result() as a separate fix?


