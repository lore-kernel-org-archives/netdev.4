Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601020;
	b=EkJY6sQULyCVn6cDzdZVj95fm0PJCltf7WErvqNft1Si4MxDv42pY84Hd0YSRc2IR4Pl
	 i4+MZBLzDz/Mkw4goipzVolzgvQWdpc+vP4TrUQNVB2WxuogwUXQDt9N3E7k3+lWd51K2
	 iCF1QQpAeg5D3ZiPnj861oWUuY52xY1k5IG1ROevKSHMm7Bs17PeIn1u3Bl+/LeLQVwzn
	 xX4cIfnkyTP1BBiCO/dEmk34WqxDNzWeXHnraiN6qaQgFVUhiHDtN1GHAoNOnlRgMoDDm
	 r1nTscvPEwVXR3yGrSRVZaPr8TB6OKv+yht2xUbShj/ee3lw3a61Xfy1VE1ss+bKj+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=fccurOGR+FTBpCMGUYsJr5pwe2T51qhak0p8bnDQglw=;
	b=g54iuUh7uOvrC64t1pc8JS29cW5YShRc35rC8h9Qc6C4xCye2LjolD/zPvyDNDOoGlkj
	 hJHQYQolizuGQ3tiE7VvCULKGMuPPT2ol06ms7eACaYZu7ElVlAGelO3GICfz8MDiVrJs
	 OHNWeiPYJDFu/VbtUDJDQtgvPA8DIC9zOQw/gah703UfseGytfRlGMg6aJjoNg1/hBq4q
	 qVPb5g0WDa3bO96WLVY1Zi9WavIdfYUhxRgZj9eMQFqU5y6IWTu+f8OmyzUAPVoDgwtuj
	 qMehWeDcmpcvMkj/7JxFmarmdv/xvsoAJLtRn9eNh76dpk3Z7VWT2NO/XPF+s5TTB8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y79aKCdX;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7766C606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 23:50:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7766C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y79aKCdX
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-385c497bf94so1044120eec.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 15:50:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796601019; x=1797205819; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fccurOGR+FTBpCMGUYsJr5pwe2T51qhak0p8bnDQglw=;
        b=Y79aKCdX9yDm4rJG1d0fNlZDRL5FGbYHphPzb2jPSY7Fcd6yGaI4JiwLdde9Ktjk4C
         HLNtCs7ZD5AMCfLKGTzjYWcyrtBYQVFRiVCWEVMYY02TtoGYtpEqjvKEu+El4VGohZVZ
         kjeedYkSxB3OdzlKNWrGvcvjKzzt6gX9tjyJmE9mzkB6Ro7EPVgDfN2ALhQIJ9VVs5yc
         a80cIDbgkvXgYdbQntIIP2Mv0Bolcz+aQXaAXEbBiJzS0de6Viba2i6F58Ddpxk0b2z+
         OVxQIguM/3OJZh9v5Le4f3G4eWH5S0NAa/KLeDqHoAFqzhbaVXOZ23MXxYxCVMiUOyHC
         PiPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796601019; x=1797205819;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fccurOGR+FTBpCMGUYsJr5pwe2T51qhak0p8bnDQglw=;
        b=XHVi0FAUbhAJnfcJJbwfZ1Wpg4zeKGL3dHAcAmJHcArDZ4wA+xa+3VSvAm5EAVI7R4
         EWckrMe+jKDNBKk7jxkhcKz+lZNY1P4BxofGbuRrnXh8t//6zavaMmCqlYybUDM5qt+j
         VvJwHoJxKgmg70bg7t9wQSYJ05h1HdeDkLqcaU/VRsSg8KA0gX1h6HPhqyF33f7/JWWd
         5Fsj8c6b/FEJXIk5N2xS6MytUDOYPHzeC9UcYfghXwdF3MPVr2eOW6Gbs0Dpo/xynI0L
         rNi0xLEu6EeY7dPmdLdoQC+hqYj4cQHo9QDa0m4dWo/A+OCwoqU+5fKGO0C/ZAJwjJ3f
         VWxg==
X-Gm-Message-State: AB4q+uF/Wt4V9hCBPfKHjNrv0SH1QkCqdcqHeJLUxJhjzbwd3mZfPM2C
	bHa1mLcLlmWS25i28N29gbgcDeS8PXM8SSNVm9+ZPEQS5+50zxOQMiPP
X-Gm-Gg: AZFdTZeCnhEt8zcyjKAbekH7IaUegTjE6GdsIXdiEUlITK5Q97YDZmByNpfUwUBkupZ
	e95cA1lPu9eTJ9MkgQXKjmVTD9bNfYqISjD46/o7fUoRrayPLQ12scWlI6IXgaJb4o+/IJNPwFX
	ET8VYUFFwXJKw927qVYwCxU1CB7HPF2997AOjdqC1Nj7mPP3Vh/5TzniWl7TxVjoHpE69T8lu17
	Fj8XiJjIeunoKDM5BAJ8F36FLvQMcBpi3kTMHyQSTsD3A3HRJSLGo4U0rLAJ4hDmmAZ2qORAS77
	6BGmorWXOtQ17DnC5fyeZHWDWBx79BeM9d0z1qTRsXMUWllo2/5gGp5OdTJcJjJbQC/D5mOMUmB
	s/xYFSGYmYN1ti9FALH1QOS3eifAUNwYPjeY3rqGFq3za6SSz8/vnIXCG3h0a6+2MNFcHzHDEVf
	yvrhRik2D+1Ixp133oSp2TsEV2ZyNa+kGA0NM/k8FF8k6ZgJD945LqYc5DmpMX/M2KWhFQDPhis
	3SQ7iOqDTaoMnkvS1+3HuqmavnHRYXtk01M5rWIF8lxBoY1kXqWNTFT8hP+rwP0T4ByFG5c9YnU
	icVMCU6v6TMncD9WSsFqB4REuUJSkOLzJGowuET6eudGtnjTpEjvq3fPgH1utDSD+w==
X-Received: by 2002:a05:7301:d594:b0:387:55b4:75f8 with SMTP id 5a478bee46e88-38755b4776fmr8783201eec.39.1796601018488;
        Sun, 06 Dec 2026 15:50:18 -0800 (PST)
Received: from ?IPV6:2620:10d:c085:21e1::1133? ([2620:10d:c090:400::5:1b1b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm35407052eec.20.2026.12.06.15.50.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 15:50:18 -0800 (PST)
Message-ID: <e5728676-5daa-4a88-a234-54d94dfae120@gmail.com>
Date: Sun, 6 Dec 2026 15:50:17 -0800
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
Subject: Re: [PATCH net-next 03/11] selftests: drv-net: tc_flower_police: Test
 that rules do not leak
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261204000521.3396802-4-mohsin.bashr@gmail.com>
 <179642972779.3146.4146352416139305976@kernel.org>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <179642972779.3146.4146352416139305976@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/4/26 4:15 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 2 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] police_no_leak() is not built to catch the leak the commit
>    message gives as its motivation.
> - [Medium] _scale_fill() runs up to 1025 synchronous skip_sw hardware
>    offloads in one `tc -batch` through cmd(), and police_no_leak()…
> - [Low] The commit is authored by Mohsin Bashir (From:), but the tag
>    block lists `Signed-off-by: Jakub Kicinski <kuba@kernel.org>` before…
> 
> --
> 
> selftests: drv-net: tc_flower_police: Test that rules do not leak
> 
> This adds a police_no_leak test to tc_flower_police.py. The test adds
> skip_sw flower rules with a police action until the device refuses one.
> It then flushes the rules and checks that the device takes the same
> number of rules again.
> 
>> Signed-off-by: Jakub Kicinski <kuba@kernel.org>
>> Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
> 
> [Severity: Low]
> This isn't a bug, but is a Co-developed-by: tag missing here?
> 
> Mohsin Bashir is the author of the patch, but Jakub has the first
> Signed-off-by:. Documentation/process/submitting-patches.rst says the
> first SoB signals primary authorship. It also says a co-author is
> recorded with Co-developed-by:, immediately followed by that person's
> Signed-off-by:.
> 
> Should there be a "Co-developed-by: Jakub Kicinski <kuba@kernel.org>"
> line above his SoB, or is the From: author wrong? The other patches in
> the series seem to have the same pattern.
> 
>> diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
>> index 86d26314decf7..b03a00ad0c0ba 100755
>> --- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
>> +++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> 
> [ ... ]
> 
>> +def _scale_fill(cfg, count, force=False):
>> +    with tempfile.NamedTemporaryFile("w") as tmp:
>> +        for i in range(count):
>> +            tmp.write(f"filter add dev {cfg.ifname} ingress pref 100 "
>> +                      f"handle {i + 1} {_ctrl_rule(cfg, i)} skip_sw "
>> +                      f"{_police(100)}\n")
>> +        tmp.flush()
>> +        res = cmd(f"tc {'-force ' if force else ''}-batch {tmp.name}",
>> +                  fail=False)
> 
> [Severity: Medium]
> Can this run past the default cmd() timeout on slower devices?
> 

May or may not. Any timeout we pick now would be arbitrary. I would 
rather keep the default and bump it if a device actually hits it.

> This single tc process does up to 1025 synchronous skip_sw offloads, and
> cmd() keeps its default timeout=20. cmd._process_terminate() in
> tools/testing/selftests/net/lib/py/utils.py does this:
> 
>      stdout, stderr = self.proc.communicate(timeout=timeout)
> 
> When the timeout expires, this raises subprocess.TimeoutExpired. cmd
> doesn't catch it, and the tc child is not killed. If a device averages
> more than about 19ms per offload (slow firmware mailbox, debug kernel),
> ksft_run() reports a failure with a raw traceback instead of a clear
> result.
> 
> The NamedTemporaryFile is then unlinked, but tc still has it open. So tc
> keeps adding rules while the deferred "tc filter del" and the clsact
> teardown run.
> 
> The flush in police_no_leak() has the same problem:
> 
>      cmd(f"tc filter del dev {cfg.ifname} ingress")
> 
> fl_destroy()->fl_hw_destroy_filter() calls into the driver synchronously
> for each of the roughly 1000 filters. The refill of full + 1 rules has
> the same cost.
> 
> A later patch in the series handles subprocess.TimeoutExpired in
> _iperf3_flows(), but _scale_fill() and the flush are still the same at
> the end of the series. Would it make sense to scale the timeout with the
> rule count here?
> 
>> +    if res.ret and "Command failed" not in res.stderr:
>> +        raise KsftFailEx(f"tc -batch failed: {res.stderr.strip()}")
>> +    return _count_filters(cfg)
> 
> [ ... ]
> 
>> +def police_no_leak(cfg):
> 
> [ ... ]
> 
>> +    full = _scale_fill(cfg, limit)
>> +    if not full:
>> +        raise KsftSkipEx("Rule not offloaded")
>> +    if full == limit:
>> +        raise KsftSkipEx(f"Device accepted all {limit} rules, cannot fill it")
>> +    ksft_pr(f"Device full after {full} rules")
>> +
>> +    cmd(f"tc filter del dev {cfg.ifname} ingress")
>> +    left = _count_filters(cfg)
>> +    if left:
>> +        raise KsftFailEx(f"{left} rules left after the flush")
>> +    if not _wait_police_freed():
>> +        raise KsftFailEx("Police actions still present after 5 s")
>> +    refill = _scale_fill(cfg, full + 1, force=True)
>> +    ksft_eq(refill, full, "Rules taken after the flush")
> 
> [Severity: Medium]
> Will this check catch a leak on a failed install, as the commit message
> says it should?
> 
> The commit message says:
> 
>    Drivers often reserve a policer or a classifier entry before they know
>    whether a rule can be installed. Missing the release on rule removal or
>    on a failed install leaks the entry
> 
> A failed install can only leak a resource X that it managed to reserve.
> That means X still had room after full rules, so cap_X >= full + 1.
> 
> After the flush, at least cap_X - n units of X are free, where n is the
> number of failed installs in the first fill. The refill only drops below
> full if n > cap_X - full.
> 
> The test does not control n. The first fill runs without -force, so tc
> -batch stops at the first error it reports. tc groups the filter add
> lines into netlink batches of up to 128 messages per sendmsg.
> netlink_rcv_skb() keeps processing every message in the batch after an
> error:
> 
>      err = cb(skb, nlh, &extack);
>      ...
>      if (nlh->nlmsg_flags & NLM_F_ACK || err)
>          netlink_ack(skb, nlh, err, &extack);
> 
> So n is the rest of the batch that holds rule full + 1, anywhere from 1
> to 127. For full = 1023 or 1024 there is exactly one failed install.
> 
> With only one failure, a leaked policer or ID that is not the limiting
> resource never changes the refill count, so a leaking driver would pass.
> The refill also ends with one failed install, but nothing checks the
> device after it.
> 
> Could the test repeat the refused install on purpose so the leaked units
> add up until they become the limit? For example, it could retry the
> rejected rule many times, or run the first fill with -force over all
> 1025 attempts. If not, should the commit message be limited to leaks on
> rule removal?
> 

 From the test, we can't tell which resource ran out. If the leak is in 
the bottleneck resource that limits the number of rules, the refill 
installs fewer rules and the test fails. Exhausting some other resource 
while the fill keeps stopping on the bottleneck would be chasing our 
tail. Perhaps, I can update the commit message in v2 to overcome this 
ambiguity.
